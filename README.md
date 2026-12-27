# Pelican by bicycle

A pelican riding a bicycle. Take it as far as it goes.

![The pelican riding past a sandcastle on an iPhone, with a gull ahead](docs/play.png)

An endless side-scroller along a coast road: Dunes, Town, Groves, Pier, then out over the sea when the road ends. Each place is harder than the last, and the road loops into harder laps.

The whole game is one file, [index.html](index.html): plain JavaScript on a canvas, with no libraries or build step. The artwork is drawn in code and the music is generated as you ride.

## Play

**[Play it in your browser](https://lakshya110704.github.io/Pelican/)**, on a computer or a phone. Or download `index.html` and open it.

You ride until you run out of puff. Fish refill it. Hitting something costs puff and cuts your speed by 35%. The furthest ride wins, and the faster time breaks a tie.

| | Touch | Keyboard |
|---|---|---|
| Jump, or flap over the sea | Swipe up, or tap | Space, Up or W |
| Duck | Hold the bottom of the screen | Hold Down or S |
| Sprint | Swipe forward | Hold Right or D |
| Ring the bell to scare gulls | Bell button | B |
| Pause | Pause button | P |
| Sound | Sound button | M |

**Just ride** is a calm mode with nothing to avoid.

## iPhone app

[ios](ios) is a small Swift app that shows the same `index.html`, bundled inside it. It needs iOS 17 or later.

1. Open `ios/Pelican.xcodeproj` in Xcode.
2. Under Signing & Capabilities, choose your own team and change the bundle identifier.
3. Pick your iPhone and press Run.

With a free Apple account, the app stops opening after 7 days until you install it again.

The project file is generated from `ios/project.yml`. After changing that file, run `xcodegen generate` in `ios`.

## Good to know

- The shared leaderboard and the desktop Install button only work when the page is hosted as a Claude artifact. Anywhere else they are hidden, and the game keeps your own best on your device.
- The Overpass typeface loads from Google Fonts. Without a connection, the game uses a system font.
- There are no automated tests in this repository.

## Licence

[MIT](LICENSE)
