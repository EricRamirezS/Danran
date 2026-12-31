# How an expansion is made

The game has no cards of its own. It reads them from expansions, and the base game is one of them: [`Base`](Base), in this folder, is what it is made of.
Nearly everything in it is data. Seven short scripts do what no other card does.

```
Base/
  expansion.json     what it is
  Content/           cards, characters, roles, incidents, decks and the steps of a turn, as JSON
  Scripts/           effects of its own, in Lua
  locales/           its words, one file for each language
  look/              its pictures, bullets, lines, music and lessons: see how a look is made, ../looks
```

An expansion is played together with others. One that only adds cards needs nothing but its cards and their words, because all other rules stay those of Base.

## A card

[Focus](Base/Content/MainCard/Focus.json) is an Item: it stays in front of you, and while it does you have +2 Distance, so fewer players can reach you.

```json
{
  "id": "base.focus",
  "name": "card.base.focus.name",
  "cardTypes": ["Item", "Defense"],
  "effects": [{ "effectType": "core.equipitem" }],
  "pointValue": 3,
  "deckId": "MainDeck",
  "description": "card.base.focus.description",
  "inPlayEffects": [{ "effectType": "core.modifier", "params": { "Distance": 2 } }],
  "copiesBySeason": { "Autumn": 1, "Summer": 1 }
}
```

| | |
|---|---|
| `id` | begins with a word of your own, here `base`, so that two expansions never use the same one |
| `name`, `description` | not the words but their keys: the words are in [`locales/en.json`](Base/locales/en.json) and [`es.json`](Base/locales/es.json) |
| `cardTypes` | say when it can be played and how many of them. Base says it for each type in [`card_types.json`](Base/Content/card_types.json) |
| `effects` | what happens when it resolves |
| `inPlayEffects` | what is true while it lies on the table |
| `copiesBySeason` | how many of it are in the deck, and their seasons |

Effects that begin with `core.` come with the game: `core.attack`, `core.drawcards`, `core.gainlife`, `core.cancelcard` and many more. Look for a card that does something like
yours and see what it uses.

## A character

[Cirno](Base/Content/Character/Cirno.json) has an ability that is always there, and a Spell Card. This is her "Perfect Freeze":

```json
"spellCard": {
  "name": "spell.base.cirno.name",
  "spellCardType": "Action",
  "canBeCanceled": true,
  "description": "spell.base.cirno.description",
  "groups": [
    {
      "effects": [
        { "effectType": "core.attack" },
        { "effectType": "core.skipnextturn", "params": { "target": "shared" } }
      ]
    }
  ]
}
```

A group is a paragraph of the card. `"target": "shared"` means whoever the attack before it was aimed at, so the player is asked only once.

## An incident

While [Spring Snow](Base/Content/Incident/SpringSnow.json) is there, nobody can activate a Spell Card. It ends when six Spring cards have been collected.

```json
"inPlayEffects": [
  { "effectType": "Ban", "params": { "category": "ActivateSpellCard" } }
],
"resolutionConditions": [
  { "type": "core.collectseason", "params": { "season": "Spring", "count": 6 } }
]
```

## Something new

When no effect of the game does it, write your own in Lua. The name of the file is its name: [`sword_of_swagger.lua`](Base/Scripts/Effects/sword_of_swagger.lua) is
`base.sword_of_swagger`, the duel of [Tenshi](Base/Content/Character/HinanawiTenshi.json)'s Spell Card. In a script, `ctx` tells how the table is, `params` what the card says,
and `mut` changes something:

```lua
mut:add_active_effect('base.fixed_distance', { distance = declaration.counts.distance }, 'UntilControllerTurn')
```

That is all of Suika's ["Gathering and Dissipating"](Base/Scripts/Effects/gathering_and_dissipating.lua). What it puts in play is
[three lines more](Base/Scripts/ActiveEffects/fixed_distance.lua). [Crisis of Faith](Base/Scripts/Effects/crisis_of_faith_manifest.lua) is a longer one: everybody flips cards until
somebody finds an Autumn one and changes roles with the Heroine. Scripts cannot reach the player's device.

## How it looks

Everything that is seen and heard is in [`look`](Base/look), in the same form as any other look, so [that guide](../looks/README.md) explains it. Some to begin with: the
[spear of Remilia](Base/look/characters/remilia.json), what [the characters say](Base/look/dialogue/characters.json), and the [first lessons](Base/look/lessons/1-first-steps.json).
The files name pictures and recordings that are not in this repository.

## Making the file

Players get an expansion as one signed file, `<name>-<version>.dpk`, and add it under *Settings*, *Packages*. The program that makes that file is not public yet, so for now you can
read and prepare an expansion, but not pack it. A look needs no such program: a zip is enough.
