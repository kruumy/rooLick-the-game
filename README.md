# rooLick, the game!

A panda, a stick, and no plan: an open-world 3D platformer in [Blood](https://github.com/anomalyco/blood), on the
[Bloody Voxel Engine](https://github.com/kruumy/bloody-voxel-engine), which it is developed together with.

## Play

```sh
git clone --recursive https://github.com/kruumy/rooLick-the-game
cd rooLick-the-game
blood build rooLickthegame.main
./rooLickthegame
```

The program reads `data/` beside itself. The game is saved in a folder of your own: `%APPDATA%/rooLick the game` on Windows,
`~/.config/rooLick the game` elsewhere.

| | Pad | Keys and mouse |
|---|---|---|
| Run, look | sticks | WASD, mouse |
| Jump; again in the air, and hold: copter | A | Space |
| Bamboo | X or RT | left click |
| Tuck: roll, dive; in the air without a direction: pound | B or LT | Shift |
| Surf on the bamboo | Y or RB | E or right click |
| Look ahead, start over, pause | LB, Back, Start | Q, R, Esc |

The pause menu has the volume of the music and of the sounds, how fast the camera looks around, fullscreen and other things about the
picture, and all the buttons, which can be changed there. What is set is kept beside the saved game.

`data/bindings.json` has the buttons that the game comes with, and can be changed while it runs, as can everything else in `data/`.

## The bamboo is a spring

Speed that goes into the bamboo comes out in another direction, so every move can lead to any other.

- **On the ground** it plants a vault. Let go early to fly far, late to fly high, and while it glows for both. Press again just
  before landing for a stride, each faster than the last.
- **In the air near a stalk or a dumpling** it hooks on, and the panda whirls until you let go. **At a wall** it sticks: spring
  off, or lean in to climb.
- **A pound** is a tuck in the air without a direction: straight down, and the ground jumps up in a ring. It throws dumplings into
  the air, where the bamboo can catch them, parts red waves, gets more out of drums, and gets leaves out of the ground where their
  tips show. Jump right after it to go high.
- **Tucked** on the run, the panda is a ball that turns falls and slopes into speed. **On the bamboo** it surfs slopes, water and poles.
- Chaining moves builds flow, which is speed. Dumplings burn slow pandas and feed fast ones.

A panda has three hearts. Hot dumplings and long falls take one, and each dumpling that is eaten fast gives one back. Lanterns
light up as the panda comes by: they heal it, and the last one is where it comes to when no heart is left.

## One hill is a little too round

It can be seen from the start, over the bridge behind the meadow. Three shards, whichever they are, wake what is under it:
**Emperor Bao**, who has not eaten yet, and whose face is never quite where it was. From then on an eye shows the way there.

- It has manners: where a plate is laid, something is about to come down. Where the ground heaves and turns red, jump.
- Each stage needs something else that the panda can do. Be fast when it is dizzy. Run up its tongue when it breathes in. And
  when it has folded itself around the whole field, whirl around the chopsticks that hold it shut, until the dough
  is wrung so tight that it lets go of them.
- A small dumpling that is burst during the fight gives a heart back. Without hearts, the panda comes to at the lantern outside.
- The best time is kept. What comes after it is not told here.

## The rest

There are twelve shards, which make the bamboo better, and four races against the clock and your own ghost. Beyond the home
islands there are more, without an end. They get worse.

## Work on it

| | |
|---|---|
| `data/island.sculpt` | the home islands, and all that is on them |
| `data/models/*.vox` | the panda, the bamboo, the Emperor and all small things, for [MagicaVoxel](https://ephtracy.github.io): each part is a named group |
| `data/tuning.json` | every number of how the panda moves |
| `data/looks.json` | light, sky and air: by day, far out, near the Emperor and inside of it |
| `data/look.wgsl` | how the world comes apart far out |
| `game/panda.blood` | what the panda can do |
| `game/quake.blood` | what a pound does to all around it |
| `game/emperor.blood` | Emperor Bao, and how it fights |
| `game/face.blood` | its face, whose parts wander when nobody looks |
| `game/danger.blood` | how it hurts, and how that is seen coming: plates, heaving ground, and teeth |
| `game/wrapper.blood` | its last stage, from the inside |
| `game/hill.blood` | what it sleeps under, and the field that turns to dough |
| `game/feast.blood` | what is told around the fight: the films and the light |
| `game/bossbar.blood` | how much of it is left: a dumpling, bite by bite |
| `game/hearts.blood` | hearts, lanterns, and coming to again |
| `game/beacon.blood` | the eye that shows the way to the hill |
| `game/bits.blood`, `game/pops.blood`, `game/life.blood` | dust, sparks and crumbs; words that pop up; grass, petals, butterflies and birds |
| `game/pose.blood` | how it looks while doing it: springs, no recordings |
| `game/menu.blood` | the pause menu |
| `game/far.blood` | the endless part, and how it goes wrong |

```sh
blood build rooLickthegame.dev.main
./dev                      # the game, with the inspector on F9: see the README of the engine
./dev help                 # what else it can do, such as playing scripts that check the game
```

The program for players has none of this in it.

## Give it to players

```sh
blood build rooLickthegame.main
./dev pack rooLickthegame.exe out/pack             # a folder with the program and the files it reads
./dev pack rooLickthegame.exe out/single --single  # the same with the files inside the program
```
