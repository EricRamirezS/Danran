<p align="center">
  <a href="https://github.com/EricRamirezS/Danran/releases/latest"><img src="images/menu.jpg" alt="The main menu of Danran: its logo before a summer night on the lake, with bullets flying across" width="100%"></a>
</p>

<h1 align="center">Danran 団欒</h1>

<p align="center">
  Danmaku, hidden roles and friends you should not trust.<br>
  An unofficial fan client for the card game <b><a href="https://danmaku.party">Danmaku!!</a></b>, for Windows and Android. Free, in English and Spanish.
</p>

<p align="center">
  <a href="https://github.com/EricRamirezS/Danran/releases/latest"><img src="https://img.shields.io/github/v/release/EricRamirezS/Danran?style=for-the-badge&label=Download&color=c4481d&labelColor=26301f" alt="Download the newest version"></a>
  <img src="https://img.shields.io/badge/Windows_10_or_newer-3f5d3a?style=for-the-badge" alt="Windows 10 or newer">
  <img src="https://img.shields.io/badge/Android-3f5d3a?style=for-the-badge" alt="Android">
</p>

## The game

Four to eight characters of Touhou Project sit down at one table, each with a secret role. Everybody knows who the **Heroine** is. Her **Partners** want to keep her
alive, the **Stage Bosses** want her gone, and the **EX Boss** wants to be the last one she meets. Attack whoever is in range, graze what comes back, activate your
Spell Card at the worst moment for everyone else, and work out who is lying.

<table>
  <tr>
    <td width="50%"><img src="images/spell-card.jpg" alt="Hong Meiling activates her Spell Card, Extreme Color Typhoon"><br><b>Spell Cards</b> with bullets, sounds and lines of their own.</td>
    <td width="50%"><img src="images/chain.jpg" alt="Okuu plays Last Word: four attacks wait on the table, with an arrow to each player they aim at"><br><b>Chains you can read.</b> Who aims at whom, and what resolves next.</td>
  </tr>
  <tr>
    <td><img src="images/lessons.jpg" alt="How to play: six chapters of lessons"><br><b>24 lessons</b> at a real table, from the first Shoot to long chains.</td>
    <td><img src="images/phone.jpg" alt="The same table on a phone, choosing whom to attack with Shoot"><br><b>On your phone</b> too, at the same tables as everybody on Windows.</td>
  </tr>
</table>

- **Play alone** against bots that learned the game by playing it against each other, with undo and saved games.
- **Play with others**, online or on your own network. Open a table, share its five letters, and bots take the seats nobody wants. You can also just watch.
- **The whole base game**: 24 characters, 80 cards in the main deck, 16 incidents, and every role.
- **A band at an inn** plays the themes of the characters at your table, arranged for this game.
- **Discord** shows your friends what you are playing and lets you invite them (Windows). It never shows your role or your hand.
- **AI agents** such as Claude can take a seat like any other player (Windows; see *How to play* in the game).

## Get it

**[Download the newest version](https://github.com/EricRamirezS/Danran/releases/latest)**

| | File | |
|---|---|---|
| **Windows** | `Danran-<version>-setup.exe` | Open it and follow the installer; it needs no administrator rights. Windows may say that it does not know the publisher: *More info*, *Run anyway*. |
| **Android** | `Danran-<version>.apk` | Open it on the phone and allow the installation. |

New to the game? Open *How to play* in the main menu.

<details>
<summary><b>Updates, and when something does not work</b></summary>

- The game updates itself. On Windows it gets a new version in the background and puts it in place the next time it starts; on Android it asks you first. You can turn
  it off in the settings. The `.zip`, the `.patch` files and `update.json` are for that, and there is no need to download them.
- If Android answers *App not installed*, the phone is short of space: for a moment an update needs about 1.5 GB free.
- Something else? Open an [issue](https://github.com/EricRamirezS/Danran/issues) and say what you did, what happened, and your version.

</details>

## Make it yours

<img src="images/scarlet-night.jpg" alt="The main menu with the look Scarlet Night: a red moon over a mansion by a lake" width="100%">

The game has no cards of its own: every expansion is a package, and so is every look. This repository holds the sources of the ones it comes with.

| | What it is |
|---|---|
| [`expansions/Base`](expansions/Base) | The base game: every card, character, role and incident as JSON, and a few scripts in Lua for what no other card does. |
| [`looks/gathering`](looks/gathering) | *A Gathering in Gensokyou*, the look and sound you see when no package changes it. |
| [`looks/scarlet-night`](looks/scarlet-night) | A small, complete example to copy from. The picture above is the game with it. |

- **[How an expansion is made](expansions/README.md)**: a card, a character and an incident, explained with the real ones.
- **[How a look is made](looks/README.md)**: pictures, bullets, sounds, lines, colours. You can start in the game, without writing anything: *Settings*, *Packages*, *Make your own*.

Read them, take them apart, and use them as examples for your own. The pictures and recordings of the base game and of the game's own look are not here, because not
all of them are ours to hand out as files. The engine and the program are not public.

## Credits

Danran is a project of [EricRamirezS](https://github.com/EricRamirezS). Touhou Project belongs to ZUN (Team Shanghai Alice). Danmaku!!, its rules and its cards belong to
[Mystery Parfait](https://danmaku.party). This is a fan work: neither of them made it or endorses it. Everybody who drew the cards, and all others, are in the game's
*Credits*.

## Privacy and terms

No accounts, no ads, no tracking. The [privacy policy](PRIVACY.md) says what the game sends and when, and the [terms of use](TERMS.md) what you may do with it.
