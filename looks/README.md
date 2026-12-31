# Making a presentation package

A presentation package changes how the game looks and sounds: pictures, animations, sounds, music, lines, places, colours, fonts and
words. It never changes the rules, and it cannot: it holds only pictures, sounds, fonts, words and JSON, and nothing in it runs. Two
players at the same table can use different packages.

You bring only what you want to change. Everything else stays as the game has it.

## The quick way: in the game

1. **Settings, Packages, Make your own.** Give it a name. It is a folder that changes nothing yet.
2. **Workshop.** Choose an event, an animation, a sound, a line, a place, a picture or a colour, and play it. You see which package it
   comes from.
3. **Change it.** Choose what an event plays and when your answer counts (always, for one character, with one card). Write lines.
   Pick a colour. Bring your own pictures and sounds, or drop the files on the window.
4. **All about it, Write it as one file.** That zip is what you give to others. They add it under **Packages, Add a package**.

For what the workshop has no button for (animations, bullet patterns, particles, fonts, panels) write JSON in the package's folder:
**All about it, Open its folder**. While the workshop is open it reads your files again whenever you save one, and shows what is wrong with them.
The workshop writes plain JSON, so comments in a document it changes are lost.

`scarlet-night` is a small complete package to copy from. `gathering` is the game's own look, in the same format,
and `../expansions/Base/look` is what the base game brings.

## Files

```
my-package/
  manifest.json      who made it and what it needs (the only file that must exist)
  preview.png        the picture in the list of packages
  characters/  cards/  animations/  effects/  backgrounds/
  audio/music/  audio/sfx/  audio/voices/
  dialogue/  lessons/  ui/  fonts/  configuration/
  localization/en.json, es.json, ...
```

The folders are for your own order. Any `.json` file may hold any of the sections below, and all of them are read. Only `manifest.json`
and `localization/` have a fixed place. Allowed: `.json .png .jpg .jpeg .webp .ogg .mp3 .wav .ttf .otf .woff .woff2 .txt .md`.
A package with any other kind of file is refused. JSON may have `// comments` and trailing commas.

### manifest.json

```jsonc
{
  "id": "ana.red-moon",             // letters, digits, dots, dashes; never change it
  "name": "Red Moon",
  "author": "Ana",
  "version": "1.0",
  "description": "What a player reads before turning it on.",
  "preview": "preview.png",
  "presentationApi": "1.8",         // the version of this guide
  "game": ">=1.0",                  // game versions it fits; leave it out for any
  "priority": 10,                   // the higher one is seen first, until the player orders them otherwise
  "dependencies": [ "ana.sounds", { "id": "ana.fonts", "optional": true } ]
}
```

A package is left out, and says why, when a dependency is missing or off, when it needs another version of the game or a newer
Presentation API, or when two need each other in a circle. The others go on.

## Who is seen

For everything that is shown, the game asks its packages in order: the one at the top of the player's list first, the game's own look
last. The first that has an answer is seen. Inside one package the closest answer wins: one for a card before one for a character,
before one for an effect, before the others, before one that is always true. Each part of an event is asked for on its own, so a package
with only a sound keeps the animation of the others.

`when` says what an answer is for. All its facts must hold.

```jsonc
{ "when": { "character": "base.remilia", "source": "spellcard" } }   // both
{ "when": { "card": ["base.melee", "base.shoot"] } }                  // any of them
{ "when": { "amount": ">=2" } }                                       // a number, also <=
{ "when": { "season": "!Winter" } }                                   // anything else
{ "when": { "group": "mansion" } }                                    // ids you grouped yourself
```

The ids are the game's own. The workshop shows them under Pictures and Places. An id the game does not know is a warning, not an error:
it may belong to an expansion the player does not have.

| Fact | Is |
|---|---|
| `character`, `other` | who acts, and who it happens to |
| `owner` | whose card, ability or Spell Card it is, whoever uses it: an attack with a Spell Card says it. Ask for this one, and a copy of the Spell Card looks like the Spell Card it copies |
| `mine`, `othermine` | `true` when that is the player of this screen |
| `card`, `cardtype`, `season` | the card, its types and its season |
| `source` | what does it: `card`, `spellcard`, `ability`, `item`... |
| `ability`, `effect` | the ability and the effects behind it |
| `amount`, `attack`, `matched`, `role`, `step`, `window` | what the event tells (see its description) |
| `incident` | the incident of the event, or in play for a place |
| `place`, `players`, `turn` | for backgrounds and music: `menu`, `learn`, `tables`, `room`, `saves`, `music`, `credits`, `packages`, `workshop` or `table`; how many play; whose turn it is |
| `seated` | for backgrounds and music: every character at the table, as far as this player knows them |
| `choosing` | for backgrounds and music: `true` while somebody still chooses a character, then `false` |
| `starter` | for backgrounds and music: the character of whoever takes the first turn, once everyone has chosen |

```json
{ "groups": { "mansion": ["base.remilia", "base.sakuya", "base.patchouli", "base.meiling"] } }
```

## Events

An event plays up to six things at once: an `animation`, a `sound`, `particles`, a `motion` (how its card moves), a `line` (a kind of line
from the dialogue) and a `notice` (a text that rises). `"none"` keeps a part quiet. `"add": true` plays beside the answer of the
others instead of taking its place.

```json
{
  "events": [
    { "on": "attack.begins", "when": { "owner": "base.remilia", "source": "spellcard" }, "play": { "animation": "gungnir", "line": "attack" } },
    { "on": "life.lost", "when": { "amount": ">=2" }, "play": { "animation": "impact.heavy" } },
    { "on": "card.drawn", "play": { "sound": "none" } },
    { "on": "game.won", "add": true, "play": { "animation": "festival" } }
  ]
}
```

| Event | When |
|---|---|
| `ability.activated` | An ability is activated. |
| `attack.avoided` | A player avoids an attack. |
| `attack.begins` | A player attacks another (other: who is attacked). |
| `attack.lands` | An attack reaches a player who has no life left to lose (other: who attacks). |
| `button.pointed` | You point at a button. |
| `button.pressed` | You press a button. |
| `card.chosen` | You choose a card. |
| `card.collected` | The incident collects a card. |
| `card.discarded` | A card is discarded. |
| `card.dragged` | You begin to drag a card. |
| `card.drawn` | A player draws (amount). |
| `card.flipped` | A card is flipped (character: who flips it; season; matched). |
| `card.given` | A player gives cards to another (other, amount). |
| `card.played` | A player plays a card. |
| `card.pointed` | You point at a card. |
| `card.taken` | A player takes a card from another (other). |
| `cards.looked` | A player looks at cards. |
| `cards.revealed` | Cards are revealed to everyone. |
| `character.appears` | A character is chosen and takes its seat. |
| `character.defeated` | A player is defeated. |
| `chat.said` | Somebody says something in the chat. |
| `choice.refused` | What you touched cannot be chosen now. |
| `deck.shuffled` | A deck is shuffled. |
| `discard.asked` | A player must discard (amount). |
| `game.begins` | The table is ready to play. |
| `game.lost` | The game ends and you do not win. |
| `game.won` | The game ends and you win. |
| `hand.looked` | A player looks at another's hand (other). |
| `hands.swapped` | Two players exchange hands (other). |
| `incident.begins` | An incident begins. |
| `incident.ends` | An incident is resolved. |
| `item.discarded` | An Item is discarded. |
| `item.equipped` | An Item comes into play. |
| `item.returned` | An Item goes back to its owner's hand. |
| `item.transferred` | An Item goes to another player (other). |
| `life.gained` | A player gains life (amount). |
| `life.lost` | A player loses life (amount; attack = true when an attack did it). |
| `life.zero` | A player is at 0 life. |
| `link.added` | Something is put on the stack. |
| `link.canceled` | Something on the stack is canceled. |
| `link.resolves` | The top of the stack resolves. |
| `menu.back` | You go back to another screen. |
| `player.joined` | Somebody sits down at your table. |
| `player.left` | Somebody leaves your table. |
| `player.ready` | Somebody is ready. |
| `question.asked` | The game asks you something. |
| `role.revealed` | A role is revealed (role). |
| `spellcard.activated` | A Spell Card is activated (character: whose it is). |
| `step.begins` | A step of the turn begins (step). |
| `turn.begins` | A player's turn begins. |
| `turn.forfeited` | It becomes known that a player skips their next turn. |
| `turn.skipped` | A player's turn is skipped. |
| `window.closes` | A sheet of paper closes. |
| `window.opens` | A sheet of paper opens (window). |

## Pictures

```json
{
  "pictures": [
    { "slot": "card.face", "when": { "card": "base.melee" }, "file": "cards/melee.png" },
    { "slot": "card.face", "when": { "card": "base.shoot" }, "variants": [ { "file": "cards/shoot-1.png" }, { "file": "cards/shoot-2.png" } ] },
    { "slot": "card.back", "when": { "kind": "incident" }, "file": "cards/sheet.png", "cell": [8, 5, 7, 4] },
    { "slot": "ui.paper", "file": "ui/paper.png", "slice": 24 }
  ]
}
```

`cell` takes one picture of a sheet: columns, rows, column, row, counted from 0. `variants` is for a card printed with several pictures:
each copy keeps the one it has. `slice` is how much of each edge keeps its size when the picture is stretched.

| Slot | Is |
|---|---|
| `card.back` | The back of a card (kind). |
| `card.face` | The face of a card (card, character, incident or role: its id; kind, season, cardtype). |
| `seat.skips` | What lies over the character of whoever skips their next turn, a little larger than the card (character, mine). |
| `ui.band` | The strip along the bottom of the table. |
| `ui.brush` | The main button (kind: go does what is held, pass leaves a Reaction, end goes on when nothing is on the stack, need, wait, off). |
| `ui.edge` | The side of the sheet the menus stand on. |
| `ui.logo` | The game's name on the main menu. |
| `ui.source` | The name of the card game that is played here, in a corner of the main menu. |
| `ui.paper` | The paper of sheets. |
| `ui.turn` | The stroke that says whose turn it is (on: table when the turn passes, place at whoever has it; mine). |

The game's own look holds no picture of a card and names no character. An expansion brings all that is its own: the face of each of its cards, the
backs of its decks, and what its characters say, throw and stand in. A card without a face is written out; one without a back is plain paper.

### Where the parts of a card are

A lesson can hold up a card and point at its parts ([Lessons](#lessons)). Whoever brings the pictures says where they are:

```json
{
  "cardParts": [
    { "when": { "kind": "main" }, "parts": { "name": [21, 3.5, 65, 9], "text": [14.5, 61.5, 72, 30] } },
    { "when": { "card": "base.grimoire" }, "parts": { "text": [14.5, 72, 34, 8.5] } }
  ]
}
```

The numbers are x, y, width and height in hundredths of the card. Say only what differs: the closest answer that has the part is used. The game's own cards have
`name`, `season`, `points`, `illustration`, `types`, `text`, `expansion` and `artist`; character cards have `name`, `season`, `illustration`, `ability`, `spellcard`
(its name), `effect`, `types`, `expansion` and `artist`. You can add names of your own.

## Animations

An animation is a list of layers. `from` and `to` say when a layer is seen, as shares of the animation (0 to 1), and `hit` when the strike lands:
the game shows the lost life then. `at` is where it is drawn: `source` (who acts), `target` (who it happens to), `between` or `table`.

```json
{
  "animations": {
    "comet": {
      "seconds": 1.4,
      "hit": 0.8,
      "layers": [
        { "kind": "bullets", "size": 1 },
        { "kind": "trail", "from": 0.4, "to": 0.85, "along": "t*t", "width": 24, "length": 0.5, "colors": ["#7ad0ff", "#ffffff"] },
        { "kind": "glow", "at": "target", "from": 0.75, "to": 1, "radius": [[0, 20], [1, 220]], "alpha": [[0, 0.9], [1, 0]], "color": "#7ad0ff" },
        { "kind": "shake", "from": 0.8, "to": 1, "amount": [[0, 10], [1, 0]] }
      ]
    }
  }
}
```

A value is a number, a list of `[when, value]` (`when` from 0 to 1 in the layer's own time), or a formula of `t`.

| Layer | Values | Names |
|---|---|---|
| `bullets` | `size`, `count`, `alpha`, `flight` | `shape`, `pattern`, `at` |
| `shape` | `along`, `side`, `ahead`, `turn`, `scale`, `alpha`, `stretch` | `shape`, `at` |
| `picture` | `along`, `side`, `ahead`, `turn`, `scale`, `alpha`, `stretch` | `at` |
| `trail` | `along`, `side`, `width`, `length`, `alpha` | - |
| `ring` | `radius`, `width`, `alpha`, `along`, `side`, `ahead` | `at` |
| `glow` | `radius`, `alpha`, `along`, `side`, `ahead` | `at` |
| `particles` | `along`, `side`, `ahead` | `particles`, `at` |
| `flash` | `alpha` | - |
| `shake` | `amount` | - |
| `beam` | `width`, `length`, `along`, `side`, `mouth`, `alpha` | - |
| `strip` | `level`, `height`, `run`, `turn`, `alpha` | `words`, `shape` |
| `drain` | `amount` | - |
| `ripple` | `amount`, `radius`, `length`, `run`, `along`, `side`, `ahead` | `at` |
| `mist` | `amount`, `run` | - |
| `hush` | `amount` | - |
| `sound` | - | `sound` |

A `beam` is a line of light from who acts towards who it happens to: `width` in pixels, `length` in shares of the way between them (1.8 goes on past
the target), its edge in the first of its `colors` and its core in the second. Its ends are round. With a `mouth` it swells out of one point and has
opened after that many pixels; its `side` opens with it, so several beams beside each other come out of the same point (see `spark` in
`../expansions/Base/look/characters/marisa.json`).

What is drawn at a place can stand anywhere around it: `side` is how many pixels to the side, `ahead` how many onwards, towards whoever it happens to.
When both are the same place, as for a Spell Card shown large, `ahead` goes up and `side` to the right, so that things can circle the card.

`flight` says how far the `bullets` are at each moment: 0 as they leave, 1 as they arrive, more as they go on. Without it they fly evenly. Hold it at
the same value and they stop in mid-air. With `at` they do not fly between the players: their pattern opens around that place.

A `strip` is a band across the whole window: `level` is its height on it (0 the top edge, 1 the bottom one), `height` its thickness and `run` how far
it has moved along, both in pixels, `turn` its slope in radians. Its `words` are a key of your `localization` files, or the words themselves, and are
repeated along it with the `shape` between them; a `shape` alone fills it from end to end. The first of its `colors` is the band, the second what is on
it. When a Spell Card is shown large, strips and everything else are drawn behind it.

A `ripple` shows the table as through moving water: waves go out from its place, `length` pixels apart, and move what is seen by up to `amount` pixels,
less and less until `radius`; `run` is how far they have travelled. Keep `amount` under 30 or so, or nothing can be read. `mist` rolls over the whole
table from the left: `amount` 1 hides most of it, `run` is how far it has drifted in pixels, and its `color` may be partly transparent.

`drain` takes the colour out of the table (`amount` 1 leaves none, only the tint of its `color`), and `hush` does the same to the music. Bring all of
these back to 0 before the layer ends.

A `sound` layer is heard once, when it begins. Without a name of its own it is the sound of what is thrown (see Bullets).

An attack waits while the others may react: it stands almost still at 54 % of the way to its `hit`, so whatever hangs in the air should be there by then. Layers that begin at the `hit` or later belong to the strike: they are neither seen
nor heard when the attack is avoided. So a laser is a thin line that ends at the `hit`, and a wide one that begins there.

Give an animation the name of one the game has (`volley`, `gungnir`, `impact`...) and yours is seen wherever that one was. `danmaku.gathering:volley`
style names, `package:name`, always mean exactly that package's.

Players can turn flashes and shaking off (Settings), and then `flash` and `shake` are left out: never let them be the only sign of something. For
everyone else, keep flashes soft and below three in a second; quick strong ones can cause seizures.

A warning that crosses the table, and a moment in which time stops and the bullets hang around whoever is attacked:

```json
{
  "events": [
    { "on": "spellcard.activated", "when": { "character": "base.nitori" }, "play": { "animation": "flood.warning" } },
    { "on": "attack.begins", "when": { "owner": "base.nitori", "source": "spellcard" }, "play": { "animation": "still.water" } }
  ],
  "animations": {
    "flood.warning": {
      "seconds": 2.4,
      "hit": 0,
      "layers": [
        { "kind": "strip", "words": "HIGH WATER", "shape": "drop", "level": 0.1, "height": [[0, 0], [0.1, 80], [0.9, 80], [1, 0]], "run": "t * -400", "colors": ["#0d2a3ae8", "#8fe3ff"] },
        { "kind": "strip", "shape": "drop", "level": 0.9, "height": [[0, 0], [0.1, 30], [0.9, 30], [1, 0]], "run": "t * 400", "colors": ["#8fe3ff", "#0d2a3a"] }
      ]
    },
    "still.water": {
      "seconds": 2.4,
      "hit": 0.8,
      "layers": [
        { "kind": "drain", "to": 0.9, "amount": [[0, 0], [0.1, 1], [0.9, 1], [1, 0]], "color": "#dff4ff" },
        { "kind": "hush", "amount": [[0, 0], [0.1, 1], [0.8, 1], [1, 0]] },
        { "kind": "bullets", "at": "target", "shape": "drop", "pattern": "ring.in", "to": 0.82, "count": [[0, 1], [0.4, 16]], "flight": [[0, 0.1], [0.5, 0.3], [0.7, 0.3], [1, 0.667]] }
      ]
    }
  },
  "patterns": { "ring.in": { "perRow": 16, "side": "sin((u + 1) * 2.945) * 5 * (1 - t)", "ahead": "cos((u + 1) * 2.945) * 5 * (1 - t)", "delay": "0" } },
  "shapes": { "drop": { "parts": [ { "points": [[1, 0], [0, 0.5], [-0.7, 0.35], [-0.9, 0], [-0.7, -0.35], [0, -0.5]] } ] } }
}
```

A formula may use `+ - * / %`, brackets, `pi` and `sin cos abs sqrt floor sign min max pow clamp mix wave`.

### What happens to a card on its way

`card.taken`, `card.given`, `item.transferred` and `hands.swapped` play their animation while the card moves, from whoever loses it (`source`) to
whoever gets it (`target`); its `motion` says how it moves, so the two can be made together. `cards.revealed`, `card.flipped` and `hand.looked` play
theirs where the cards are shown, and `link.canceled` on the card that is canceled. Here a card sinks into a pool and comes out of another:

```json
{
  "events": [ { "on": "card.taken", "when": { "owner": "base.nitori", "source": "spellcard" }, "play": { "animation": "two.pools", "motion": "through.water" } } ],
  "animations": {
    "two.pools": {
      "seconds": 1.4,
      "hit": 0,
      "layers": [
        { "kind": "ripple", "at": "source", "to": 0.5, "amount": [[0, 0], [0.5, 18], [1, 0]], "radius": 220, "length": 50, "run": "t * 200" },
        { "kind": "ring", "at": "source", "to": 0.5, "radius": [[0, 10], [0.5, 90], [1, 10]], "width": 6, "color": "#8fe3ff" },
        { "kind": "ring", "at": "target", "from": 0.5, "radius": [[0, 10], [0.5, 90], [1, 10]], "width": 6, "color": "#8fe3ff" }
      ]
    }
  },
  "motions": { "through.water": { "seconds": 1.4, "along": [[0, 0], [0.5, 0], [0.5, 1], [1, 1]], "scale": [[0, 1], [0.35, 0], [0.65, 0], [1, 1]] } }
}
```

### Bullets

What a character throws, the pattern it flies in, and the shape of a bullet:

```json
{
  "shots": [ { "when": { "character": "base.cirno" }, "shape": "icicle", "pattern": "double.fan", "colors": ["#8fe3ff", "#ffffff"], "count": 36, "size": 1, "sound": "shot.shard" } ],
  "patterns": { "double.fan": { "perRow": 6, "side": "u * 5 * sin(pi * t) * (1 + row % 2 * 0.4)", "delay": "row * 0.1" } },
  "shapes": { "icicle": { "parts": [ { "points": [[1, 0], [-0.6, 0.35], [-0.9, 0], [-0.6, -0.35]] }, { "circle": [0, 0, 0.2], "color": "#ffffff" } ] } }
}
```

`side` and `ahead` say how far a bullet is from the straight line between the two players, in bullet widths. They may read `t` (its flight, 0 to 1),
`u` (its place in its row, -1 to 1), `row`, `i` (its number) and `n` (how many there are). A shape is drawn in a square from -1 to 1, past
which its points may go, and points right. It is as sharp as it is large; a part without a colour takes the colour of whoever uses it, and `width` draws
a line instead of filling.

`sound` is what is heard when they are thrown; without it, the sound named `shot`.

### Particles

Small things in the air, for a place (`air`) or an animation:

```json
{ "particles": { "ash": { "shape": "dot", "colors": ["#3a3030"], "count": 40, "size": 5, "sizeSpread": 0.5, "speed": 30, "speedSpread": 0.4, "direction": 100, "sway": 20, "spin": 0.5, "alpha": 0.7, "depth": 0.6, "twinkle": 0.2 } } }
```

`seconds`, `spread` and `gravity` are for a burst inside an animation. With `seconds` it is a burst and never the air of a place, even by the same name.
`file` uses a picture instead of a shape.

### Card movements

```json
{ "motions": { "deal": { "seconds": 0.5, "along": "1 - pow(1 - t, 3)", "lift": [[0, 0], [0.5, 60], [1, 0]], "turn": [[0, 20], [1, 0]], "scale": [[0, 0.6], [1, 1]], "alpha": 1 } } }
```

`along` goes from where the card was (0) to where it goes (1), `lift` is how high it is carried, `turn` is in degrees.

## Sounds and music

```json
{
  "sounds": { "draw": { "files": ["audio/sfx/draw-1.ogg", "audio/sfx/draw-2.ogg"], "volume": 0.8, "pitch": [0.95, 1.05] } },
  "music": [
    { "file": "audio/music/hall.ogg", "loopFrom": 12.5, "fade": 2 },
    { "when": { "incident": "base.crisis_of_faith" }, "files": ["audio/music/faith-1.ogg", "audio/music/faith-2.ogg"], "volume": 0.9 },
    { "when": { "place": "menu" }, "file": "audio/music/menu.ogg", "loop": false }
  ]
}
```

With several files one is chosen each time, never the same twice in a row. Music goes back to `loopFrom` (seconds) at its end, so an introduction is
heard once. Music that stays the same between two places plays on; another one fades in.

### A sound for one card or one effect

This is how an expansion gives its own cards and effects a voice. Name the sound, then say for what it is heard; every other card keeps the one it had:

```json
{
  "events": [
    { "on": "card.played", "when": { "card": "base.melee" }, "play": { "sound": "gong" } },
    { "on": "link.resolves", "when": { "effect": "core.drawcards" }, "play": { "sound": "pages" } },
    { "on": "spellcard.activated", "when": { "character": "base.reimu" }, "add": true, "play": { "sound": "gong" } }
  ],
  "shots": [ { "when": { "card": "base.shoot" }, "shape": "blade", "sound": "knives" } ],
  "sounds": {
    "gong": { "files": ["audio/sfx/gong.ogg"] },
    "pages": { "files": ["audio/sfx/pages-1.ogg", "audio/sfx/pages-2.ogg"], "pitch": [0.95, 1.05] },
    "knives": { "files": ["audio/sfx/knives.ogg"], "volume": 0.7 }
  }
}
```

`"add": true` plays yours beside the usual sound; without it, yours takes its place. An expansion keeps these files in its `presentation` folder, as the
base game does for Laser Shot (`../expansions/Base/look/cards/laser-shot.json`): its beam, its light and its two sounds are all there.

### Themes of characters, and the medley of a game

A game sounds like those who play it. The game's own look answers the table with a medley instead of a file:

```json
{
  "music": [
    { "when": { "place": "table" }, "medley": "seated", "first": "starter", "volume": 0.8, "fade": 2 },
    { "when": { "place": "table", "choosing": "true" }, "medley": "nobody", "volume": 0.8, "fade": 2 }
  ]
}
```

`medley` names a fact of the place whose values are characters. Each of them is asked for its theme, and the themes follow one another,
every one once before any comes back, in another order each time. With one theme it follows itself. `first` names the fact that says
whose theme begins; without it any may. When the themes change, the one that plays ends first.

**Music must not tell who somebody is.** While characters are chosen, a player's own is already in `seated` and `character`, and whoever
sits beside them would hear it. That is what the second entry is for: a medley of a fact that names nobody has only the theme for every
character. A package with its own music for the table keeps an entry like it.

**An expansion brings the themes of its own characters.** They go in its presentation package:

```json
{
  "themes": [
    { "when": { "character": "base.remilia" }, "file": "audio/themes/remilia.ogg", "from": 0.5, "length": 51.428571, "volume": 1 },
    { "file": "audio/themes/anybody.ogg", "from": 0.5, "length": 51.428571 }
  ]
}
```

A theme without `when` is for every character that has none. The game's own look has one, so a character without a theme is never silent.

| Key | Is |
|---|---|
| `from` | the seconds before the first beat. Leave half a second of quiet there: the game starts the file early and lands on the beat |
| `length` | the seconds from the first beat to the first beat of whatever follows. Without it the theme ends with its file |

What the file holds after `length` rings on over the next theme, so nothing is cut. A theme has the speed, the beats to a bar and the length
that suit its character; those of the game last about two minutes and hold the whole melody of their song, not a part of it twice. For one that goes with all the others, only its ends have to be like those of
the game: it begins with two bars and ends with two, in three, at 118 beats a minute, played softly by a guitar over a double bass: D minor and
A minor before, B flat and C7 after. In between it leaves that speed and comes back to it over several bars, its players come in one after another
and go the same way, and no tune begins at full strength. Keep near D minor or F major and as loud as -19 LUFS, and leave two or three seconds of
ringing at the end.

### What the music room tells about a piece

The music room of the menu lists every piece the packages have, by number. Any entry of `music` with files and any of `themes` may say three things:

```json
{
  "themes": [
    { "when": { "character": "base.remilia" }, "file": "audio/themes/remilia.ogg", "title": "The Mistress Pours the Tea", "origin": "my own", "comment": "remilia.tea" }
  ]
}
```

| Key | Is |
|---|---|
| `title` | its name. Without one it goes by the name of its file |
| `origin` | whose melody it is and what it is from |
| `comment` | a few words about it: about three lines fit |

Each is a text or the key of one, so a comment can be read in every language: here `remilia.tea` is a line of the package's `localization/en.json`. A piece the player never heard in the game shows no name and says
nothing about itself until they choose it twice.

## Lines

```json
{
  "dialogue": [
    { "when": { "character": "base.remilia" }, "lines": { "attack": ["red.remilia.attack", "Kneel."], "turn": [ { "text": "red.remilia.turn", "voice": "remilia.turn" } ] } },
    { "when": { "character": "base.remilia", "other": "base.reimu" }, "lines": { "attack": ["The shrine again?"] } }
  ],
  "sounds": { "remilia.turn": { "files": ["audio/voices/remilia-turn.ogg"] } }
}
```

A text is a key of `localization/`, or the words themselves. Several lines are said in turn. The kinds the game uses are `turn`, `attack`, `hit`, `dodge`,
`spell`, `out` and `win`; an event can name any other kind you write.

## Words and languages

`localization/es.json` holds `"key": "words"`. The game asks for the player's language, then its general form (`es` for `es-CL`), then English. You can
translate or reword the whole interface: the keys are those of `gathering/localization/en.json`. `{name}` in a text is filled in by the game.
A question of the game can have other words for what can be done just then: `ask.key.discard` when it only lets you discard, `ask.key.discard+equip` when
it lets you do both (the names of the actions in alphabetical order, joined with `+`).
A sentence about one player and another (`{other}`) has a second form for when that other is the person who plays: `key.toyou`.
To bring a language the game does not have yet, write its file and put its own name in `language.name` ("Français"): it can then be chosen in the settings.
What your own package is can be told in each language too: `package.<its id>.description`, instead of the `description` of the manifest.
Names of cards, Spell Cards, characters and roles, and card types, stay as they are printed in every language.
On a phone the words of `key.touch` come before those of `key`, for whoever has no keyboard and no mouse.

## Places

```json
{
  "backgrounds": [
    { "when": { "place": "menu" }, "file": "backgrounds/gate.jpg", "air": "petals", "fade": 1.6 },
    { "when": { "incident": "base.crisis_of_faith" }, "file": "backgrounds/shrine.jpg", "dim": 0.1, "drift": 0.5 },
    { "when": { "season": "Winter" }, "color": "#20283a", "air": "snow" }
  ]
}
```

Make backgrounds 1920 x 1080 or wider, with nothing important at the sides: they are cut to fit the window. `air` names particles, `dim` darkens (0 to 1),
`drift` lets the picture move slowly.

## Interface

```json
{
  "theme": {
    "colors": { "ink": "#2a1a1a", "lamp": "#ffb7a0" },
    "numbers": { "hold.attack.begins": 0.5 },
    "boxes": { "sheet": { "file": "ui/paper.png", "slice": 24, "padding": 48, "shadow": "#00000080", "shadowSize": 30 }, "bubble": { "fill": "#fff6f0", "border": "#7a1020", "borderWidth": 2, "corner": 18, "padding": 14, "ink": "ink" } },
    "fonts": { "strong": { "file": "fonts/title.ttf", "scale": 1.05 }, "text": { "system": ["Yu Mincho", "Noto Serif"], "weight": 500 } }
  }
}
```

The names are those of `gathering/ui/theme.json`: change the ones you want. A colour is `#rrggbb`, or `#rrggbbaa` with how solid it is.
What an effect does to a player is seen on its arrow: the colour, the shape and the words named `aim.` and the effect's id, as `aim.core.attack` or `aim.core.gainlife`,
are its colour, its sign and what it is called. Without them the arrow has the colour `aim` and no sign.
Of the fonts, `text` is for most words, `strong` for names, `bold` and `italic` for the words cards print so (without them, `strong` is made thicker and `text` leans) and `symbols` for the signs of types and seasons.

## Lessons

**How to Play** in the main menu holds games that teach. The chapters and lessons there come from the packages: an expansion brings its own
for what it adds to the game, in the package that lies in its folder `presentation/`, as the base game does in `../expansions/Base/look/lessons/`.
A lesson is a real game at a table you set up. It says something, asks for one move and allows only that one, and plays the moves you wrote for the others.

```json
{
  "chapters": { "my_expansion": { "order": 100 } },
  "lessons": {
    "first_shot": {
      "chapter": "my_expansion", "order": 10,
      "table": {
        "expansions": ["Base"], "seed": 7, "turn": "P1", "step": "base.main", "incident": "base.spring_snow",
        "decks": { "MainDeck": ["base.graze:Spring", "base.power"], "IncidentDeck": ["base.endless_party"] },
        "seats": [
          { "character": "base.marisa", "role": "base.stage_boss", "hand": ["base.shoot:Summer", "base.graze"], "items": ["base.power"] },
          { "character": "base.reimu", "role": "base.heroine", "shown": true, "life": 2, "hand": ["base.shoot"] },
          { "character": "base.cirno", "role": "base.stage_boss" },
          { "character": "base.youmu", "role": "base.ex_boss", "defeated": true }
        ]
      },
      "steps": [
        { "say": "hello", "point": ["players"] },
        { "say": "shoot", "do": ["base.shoot", "P2"] },
        { "say": "hit", "point": ["P2"], "when": ["settled"] },
        { "say": "end", "do": ["pass"] },
        { "say": "careful", "when": ["P2", "settled"], "by": "P2", "do": ["base.shoot", "P1"] },
        { "say": "avoid", "do": ["base.graze"] }
      ]
    }
  }
}
```

A chapter is a menu of its own; `order` says where it and its lessons stand, the lowest first (the chapters of the base game are 10 to 60). A lesson may also
join a chapter of another package: name it in `chapter`.

**The table.** The first seat is the player's. The seats are `P1`, `P2` and so on, clockwise. Name a card by its id, or by its id and season (`base.graze:Winter`):
only as many as the deck really has. What you leave out is as in any game: full life, a hand from the deck, no incident, `P1`'s turn, and the first step in which a
player acts. `decks` puts cards on top of a deck or a discard pile, the first one uppermost. `expansions` are the ones the lesson is played with; without it, all
that are installed. A lesson of an expansion that is not installed is not listed.

**The steps.** Each says something (`say`), has something done (`do`), or both.

| Part | Meaning |
|---|---|
| `say` | a name for the words, which are in `localization/` as `lesson.<lesson>.<say>`. Text between `**` is bold |
| `point` | what gets a ring around it, below |
| `do` | what is chosen, one after the other: a card, a player, an ability or a role by its id, a deck, or an answer such as `pass`, `activate`, `discard`, `revealrole`. `*` leaves that choice free |
| `card` | a card, a character or a role that is held up large while the words are read, by its id or its id and season. `point` can then name its parts: `part:season` |
| `by` | who does it. Without it, the player: the words stay until the move is made, with a ring around the next thing to touch. For somebody else, the words are read first and then it happens |
| `when` | what the step waits for: `settled` (all cards have resolved and somebody may play again), a player whose turn it is, a step of the turn by its id |

What the game asks and no step answers is answered with as little as can be: pass, decline, the first card. So the others only defend themselves when you write it.
The game never does what its rules forbid: a lesson that cannot go on says at which step.

`point` takes a part of the card held up (`part:name`), a player (`P2`), a deck (`deck:MainDeck`), a card, character or incident by its id, or a part of the table: `hand`, `items`, `life`, `role`, `range`,
`players`, `chain` (the cards that wait to resolve), `incident`, `decks`, `steps` (of the turn), `limits` (Danmaku and Spell Cards per round), `button` and `log`.

**The words**, in every language you have:

```jsonc
{
  "chapter.my_expansion": "My expansion",             "chapter.my_expansion.about": "What it adds",
  "lesson.first_shot": "The first shot",              "lesson.first_shot.about": "What this lesson teaches",
  "lesson.first_shot.hello": "Welcome to the table.", "lesson.first_shot.shoot": "Play **Shoot** at Reimu."
}
```

One thing per step, in one to three short sentences: they have to be read on a phone, next to the table they are about.

## Credits

Say who made what is in your package. It joins the credits of the game, below those of the game's own look:

```json
{
  "credits": [
    { "part": "Music", "who": "A Friend", "what": "The piano", "licence": "CC BY 4.0", "link": "https://example.org/piano" },
    { "part": "Music", "who": "Me" }
  ]
}
```

`part` is the heading it stands under; entries of several packages with the same one stand together, and one that two packages repeat stands there
once. `part` and `who` are needed; `part`, `who` and `what` are texts or keys of texts. A link is shown, never opened. A package without credits is
named with its author.

**An expansion thanks whoever drew its cards**, by the names its cards print at their bottom. It does so in its presentation package, as the base game does in
`../expansions/Base/look/credits.json`:

```json
{
  "credits": [
    { "part": "credits.illustrations", "after": "credits.game", "who": "An Artist" },
    { "part": "credits.illustrations", "who": "Another Artist" },
    { "part": "Rules of the expansion", "after": "credits.illustrations", "who": "Me" }
  ]
}
```

`after` is the heading below which a new one goes; without it, or when nobody has that one, it goes at the end. A heading that is already there stays
where it is. When a heading has nothing but names, they stand in two columns.

The headings of the game are `credits.touhou`, `credits.card` (those who made the card game), `credits.game` (those who made this version of it), `credits.illustrations`, `credits.recordings`, `credits.sounds` and `credits.software`.

## When something is wrong

The list of packages says how many problems a package has, and **All about it** names each one: the file, the entry and what to do. A wrong entry
is left out and the rest is used. A picture or a sound that cannot be read is passed over, and the next package answers. Nothing a package does can stop a game.

**Also changed by other packages** lists what two packages of the player both answer, and which one is seen. Moving a package up or down changes that.

## What you may share

Only what is yours or what its author lets you share. Do not put the game's own sounds or other people's pictures in your package.
