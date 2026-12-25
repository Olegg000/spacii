# spacii

English · [Русский](README.ru.md)

Deep space for your terminal, inspired by `asciiquarium`: parallax stars, nebulae, galaxies, rotating planets with shadows, rings and moons, ships, UFOs, satellites, comets and shooting stars. Every universe is generated from scratch.

Something happens every 15–30 seconds. A battle station shows up and blows up a planet (or a ship, if there is no planet around), fighters chase and shoot at each other, ships jump to hyperspace, a space whale and jellyfish drift by, an asteroid belt passes, a supernova goes off, a black hole wanders through, a UFO abducts a cow. Events are dealt like a deck of cards: none repeats until all of them have played, and no more than two run at once.

Since version 1.2 things interact:

- A black hole pulls in ships and rocks, spins them around and swallows them.
- An asteroid can wreck a ship, and a tug comes to collect the debris.
- A patrol with flashing lights chases a speeder, who either escapes to hyperspace or gets towed away by a beam.
- A rocket docks with an orbital station and leaves.
- A UFO beams up an astronaut and sometimes drops them back.
- Two squadrons meet and open fire.
- A comet hits a planet, and the crater glows as it turns and cools down.
- A ship flies into a portal, and out of another one comes the same ship, the same ship backwards, or a cow.
- Fighters run the trench of a battle station and fire a torpedo.
- A car speeds up and vanishes in a flash, leaving two trails of fire.
- A hitchhiker with a towel gets picked up by a truck.
- A bicycle crosses the moon in silhouette.
- A whale and a pot of petunias fall from above.
- A black monolith passes over a planet, and a line flares up at the moment of alignment.
- The whale swallows probes, jellyfish scatter away from ships, and the astronaut waves at passers-by.

Regular traffic includes a tumbling blue box, a saucer with gondolas, a flying saucer on a string, a cat in a box (sometimes the box is empty), a probe droid, a solar sail, a radio dish, a container freight train, a patrol boat and a cow. Once in a while you will spot a teapot or a red car.

One file, Python 3.8+, no dependencies.

## Install (macOS, Linux)

```sh
curl -fsSL https://raw.githubusercontent.com/Olegg000/spacii/main/install.sh | sh
```

Then:

```sh
spacii
```

The script puts `spacii` into `~/.local/bin`. If that folder is not in your `PATH`, it adds it to `~/.zshrc` (zsh) or `~/.bash_profile` (bash); in other shells you need to add it yourself. On macOS you need `python3`: install it with `xcode-select --install`, or use the one from Homebrew.

The installer messages and `spacii --help` are in Russian for now. The keys and options are listed below.

Run without installing:

```sh
python3 <(curl -fsSL https://raw.githubusercontent.com/Olegg000/spacii/main/spacii)
```

Uninstall:

```sh
curl -fsSL https://raw.githubusercontent.com/Olegg000/spacii/main/install.sh | sh -s -- --uninstall
```

## Keys

| Key | Action |
| --- | --- |
| `q` | quit |
| `p` or space | pause |
| `r` | new universe |
| `c` | ships and events on/off |
| `e` | trigger the next event now |

## Options

| Option | What it does |
| --- | --- |
| `-c`, `--calm` | no ships, just space |
| `-t`, `--transparent` | do not paint the background black |
| `-f N`, `--fps N` | frames per second, 20 by default |
| `-s N`, `--seed N` | the same universe every time |
| `--snapshot N` | print a single frame after N steps and exit |

Looks best in a large window and a 256-color terminal.

## License

MIT

## More

My other mini-games and odd little sites (mostly in Russian): [fun.alspio.com](https://fun.alspio.com/).
