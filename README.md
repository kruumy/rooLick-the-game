# rooLick, the game!

A panda, a stick, and no plan: an open-world 3D platformer in [Blood](https://github.com/anomalyco/blood), on the
[Bloody Voxel Engine](https://github.com/kruumy/bloody-voxel-engine), which it is developed together with.

## Play

```sh
git clone --recursive https://github.com/kruumy/panda-3d-platformer-demo
cd panda-3d-platformer-demo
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
| Tuck: roll, dive | B or LT | Shift |
| Surf on the bamboo | Y or RB | E or right click |
| Look ahead, start over, pause | LB, Back, Start | Q, R, Esc |

`data/bindings.json` has them all, and can be changed while the game runs, as can everything else in `data/`.

## The bamboo is a spring

Speed that goes into the bamboo comes out in another direction, so every move can lead to any other.

- **On the ground** it plants a vault. Let go early to fly far, late to fly high, and while it glows for both. Press again just
  before landing for a stride, each faster than the last.
- **In the air near a stalk or a dumpling** it hooks on, and the panda whirls until you let go. **At a wall** it sticks: spring
  off, or lean in to climb.
- **Tucked**, the panda is a ball that turns falls and slopes into speed. **On the bamboo** it surfs slopes, water and poles.
- Chaining moves builds flow, which is speed. Dumplings burn slow pandas and feed fast ones.

There are twelve shards, which make the bamboo better, and four races against the clock and your own ghost. Beyond the home
islands there are more, without an end. They get worse.

## Work on it

| | |
|---|---|
| `data/island.sculpt` | the home islands, and all that is on them |
| `data/models/*.vox` | the panda, the bamboo and all small things, for [MagicaVoxel](https://ephtracy.github.io): each part is a named group |
| `data/tuning.json` | every number of how the panda moves |
| `game/panda.blood` | what the panda can do |
| `game/pose.blood` | how it looks while doing it: springs, no recordings |
| `game/far.blood` | the endless part, and how it goes wrong |

```sh
./play.sh moves tour       # plays data/scripts/NAME.track without a window, into out/NAME/
./races.sh                 # a bot plays all races, to see that the land can still be played
```

In the window F8 stops the game to write down what is wrong with it: click on it, type, and press Enter. The report goes to
`reports/`, with a picture, the state, and a script that plays up to that moment again. F5 stops, F6 steps, F7 slows, and F9
shows the numbers.

## Give it to players

```sh
./rooLickthegame pack out/pack             # a folder with the program and the files it reads
./rooLickthegame pack out/single --single  # the same with the files inside the program
```
