<p align="center">
  <a href="assets/Ember_Horizon.mp4"><img src="assets/horizon-trailer.webp" width="100%" alt="Ember Horizon — flying over a black hole’s accretion disk"></a>
</p>

<p align="center">
  <a href="assets/Ember_Horizon.mp4"><b>▶ Ember Horizon trailer · 0:32</b></a> &nbsp; · &nbsp;
  <a href="#ember-horizon">Shot guide</a> &nbsp; · &nbsp;
  <a href="README.md">Русский</a>
</p>

# Ember Fusion

Four procedural tools for the Fusion page in **DaVinci Resolve**. Fly over a black hole, light a planet at sunset or add an animated callout. All 43 presets work without external footage or texture maps.

[**Install**](#install-and-preview) · [Preset gallery](docs/gallery.md) · [Inspector reference](docs/controls.md)

## Install and preview

1. Close Resolve. Back up older copies outside the Fusion search paths. Copy all four files from [Fuses](Fuses) to the appropriate folder below.
2. Restart Resolve. Create a Fusion Composition and open the Fusion page. Drag [StartHere.setting](Presets/StartHere.setting) into the node graph. Alternatively, copy the file contents and paste into the graph.
3. Connect **FinalImage → MediaOut1**. Select FinalImage and press **2**. Edit **Caption → Text**. Use **Shift + Space** and search for Ember to add a tool to another composition.

| Platform | User folder |
| --- | --- |
| Windows | `%APPDATA%\Blackmagic Design\DaVinci Resolve\Support\Fusion\Fuses` |
| macOS | `~/Library/Application Support/Blackmagic Design/DaVinci Resolve/Fusion/Fuses/` |

## Choose a shot

| Tool | First preset | Try this |
| --- | --- | --- |
| [Ember Horizon](Fuses/EmberHorizon.fuse) | [Mirror](Presets/Scenes/05_Mirror.setting) | Sweep Elevation from 5° to 30°. Use Orbit 360 for an automatic pass. |
| [Ember Star](Fuses/EmberStar.fuse) | [Chromosphere](Presets/Stars/02_Chromosphere.setting) | Raise Flame height for longer plumes. Adjust Loop intensity separately from Corona density. |
| [Ember Planet](Fuses/EmberPlanet.fuse) | [Aurora](Presets/Planets/09_Aurora.setting) | Increase Light phase for a narrower crescent. Change Aurora latitude to move the polar curtain. |
| [Ember Leader](Fuses/EmberLeader.fuse) | [Text check](Presets/TextCheck.setting) | Drag Target and Label position. Animate Draw from 0 to 1 over 16 frames. |

Use **Plane and sky → Environment → Transparent** on the upper layer. Connect it to the green Merge input and your footage to the yellow input. For a mirror, choose **Below disk** or **Perspective**, move the center up and reduce the radius. Each mirror reflects only its own generator.

For a ten-second loop at 24 fps set **Cycle** to 240 frames and use whole-number speeds for every active motion, including plasma, clouds and aurora. Export frames 0–239. Fractional speeds in some presets are intended for continuous shots.

## Ember Horizon

Use these presets as starting points for shots like the ones in the [trailer](assets/Ember_Horizon.mp4). Open a preset in Fusion and select the Ember Horizon node.

| Time | Shot | Try this in the Inspector |
| --- | --- | --- |
| 00:03 | Reflected disk | In [Mirror](Presets/Scenes/05_Mirror.setting), raise **Reflection** and adjust **Plane depth** to move the reflection. |
| 00:14 | Plasma close-up | In [Accretion](Presets/Scenes/03_Accretion.setting), increase **Zoom** and tilt the disk with **Roll**. |
| 00:20 | Thin ring against the stars | In [Profile](Presets/Scenes/02_Profile.setting), choose **Environment → Stars**, set **Frame X** and **Frame Y** to 0.5 and animate **Elevation** from 3° to 15°. |

## Stars and planets

<p align="center">
  <a href="assets/Ember_v5_Demo.mp4"><img src="assets/showcase.webp" width="640" alt="Stellar corona, orbital sunrise, aurora and rings"></a>
  <br>
  <a href="assets/Ember_v5_Demo.mp4"><b>▶ Ember Fusion demo · 0:16</b></a> · 1280 × 720 · 25 fps
</p>

## Requirements and limits

Horizon, Star and Planet use Fusion DVIP. Start with Preview 1x and Surface roughness 0. Leader includes regular and bold glyphs for Latin and Cyrillic. If a system font fails, switch Typeface to Ember Sans. The tools output 2D images. The visual models are artistic approximations.

The 16-second demo uses CPU renders of the effect kernels. The tests exercise Lua with a simulated host. GPU and font behavior in your installation still need a test render. The detailed Russian guide retains the English Inspector names.

[All 43 settings](docs/gallery.md) · [Local checks](docs/development.md) · [Embedded font terms](FONT_LICENSE.txt)
