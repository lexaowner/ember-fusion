# Справочник Inspector

[Главная](../README.md) · [Руководство](guide.md) · [Галерея](gallery.md)

Параметры новых нод в порядке Inspector. В сценах значения могут отличаться. Указаны разрешённые пределы ввода, которые иногда шире шкалы ползунка. У цвета каналы идут в порядке RGB. В списках первый вариант имеет индекс 0.

[Horizon](#emberhorizon) · [Star](#emberstar) · [Planet](#emberplanet) · [Leader](#emberleader)

## EmberHorizon

[Исходник](../Fuses/EmberHorizon.fuse)

| Раздел | Параметр | ID | По умолчанию | Диапазон или варианты |
|---|---|---|---|---|
| Основные | Drag to orbit | `OrbitPad` | 0.5, 0.5 | X, Y |
| Основные | Orbit (deg) | `Orbit` | 12 | -7200 … 7200 |
| Основные | Elevation (deg) | `Elevation` | 5 | -90 … 90 |
| Основные | Roll (deg) | `Roll` | -7 | -7200 … 7200 |
| Основные | Distance | `Distance` | 10.5 | 2.5 … 120 |
| Основные | Zoom | `CamZoom` | 1 | 0.05 … 24 |
| Основные | Frame X | `FrameX` | 0.5 | -3 … 4 |
| Основные | Frame Y | `FrameY` | 0.5 | -3 … 4 |
| Camera motion | Move | `CamMove` | Manual | Manual / Low flyby / Orbit 360 / Horizon dive |
| Camera motion | Cycle (frames) | `CycleFrames` | 360 | 1 … 36000 |
| Camera motion | Camera speed | `CamRate` | 1 | -20 … 20 |
| Camera motion | Camera phase | `CamPhase` | 0 | 0 … 1 |
| Camera motion | Motion amount | `CamAmount` | 1 | 0 … 2 |
| Accretion disk | Plasma · Red | `DiskR` | 1.0 | 0 … 1 |
| Accretion disk | Plasma · Green | `DiskG` | 0.288 | 0 … 1 |
| Accretion disk | Plasma · Blue | `DiskB` | 0.042 | 0 … 1 |
| Accretion disk | Gas density | `Density` | 1 | 0 … 12 |
| Accretion disk | Brightness | `DiskPower` | 1.0 | 0 … 10 |
| Accretion disk | Glow | `HaloPower` | 1 | 0 … 10 |
| Accretion disk | Photon ring | `RingPower` | 1 | 0 … 3 |
| Accretion disk | Lower arc | `LowerArc` | 0.58 | 0 … 1.6 |
| Accretion disk | Lens flare | `Flare` | 1 | 0 … 3 |
| Accretion disk | Haze | `Haze` | 0.66 | 0 … 3 |
| Accretion disk | Disk width | `DiskWidth` | 1.0 | 0.15 … 2.5 |
| Accretion disk | Edge thickness | `EdgeThick` | 1 | 0.2 … 3 |
| Accretion disk | Turbulence | `Turbulence` | 1 | 0 … 2 |
| Accretion disk | Plasma speed | `FlowSpeed` | 0.16 | -20 … 20 |
| Accretion disk | Plasma phase | `FlowPhase` | 0 | 0 … 1 |
| Plane and sky | Environment | `Environment` | Black | Disk plane / Below disk / Perspective / Black / Stars / Transparent |
| Plane and sky | Grid / stars · Red | `SkyR` | 1.0 | 0 … 1 |
| Plane and sky | Grid / stars · Green | `SkyG` | 0.88 | 0 … 1 |
| Plane and sky | Grid / stars · Blue | `SkyB` | 0.77 | 0 … 1 |
| Plane and sky | Grid / star light | `SkyPower` | 0.12 | 0 … 6 |
| Plane and sky | Grid density | `GridDensity` | 0.56 | 0.08 … 3 |
| Plane and sky | Line width | `GridLine` | 1 | 0.1 … 5 |
| Plane and sky | Grid angle | `GridAngle` | 30 | -3600 … 3600 |
| Plane and sky | Grid / star warp | `Deflection` | 0.0 | 0 … 1 |
| Plane and sky | Plane depth | `PlaneDepth` | 1.42 | 1.01 … 25 |
| Plane and sky | Perspective tilt | `FloorAngle` | 18 | 1 … 89 |
| Plane and sky | Reflection | `Reflection` | 0 | 0 … 1 |
| Plane and sky | Surface roughness | `Roughness` | 0 | 0 … 2 |
| Plane and sky | Mirror mode | `MirrorMode` | Reflected camera | Reflected camera / Inverted image |
| Основные | Sampling | `Sampling` | Preview 1x | Preview 1x / Fine 4x |
| Основные | Vertical axis | `FlipImage` | Fusion | Fusion / Flip Y |

## EmberStar

[Исходник](../Fuses/EmberStar.fuse)

| Раздел | Параметр | ID | По умолчанию | Диапазон или варианты |
|---|---|---|---|---|
| Основные | Star type | `Type` | Sun | Sun / Red dwarf / Red giant / Blue giant / White dwarf / Custom |
| Основные | Center | `Center` | 0.5, 0.5 | X, Y |
| Основные | Radius | `Radius` | 0.284 | 0.003 … 3 |
| Основные | Brightness | `Power` | 1 | 0 … 5 |
| Основные | Surface seed | `Seed` | 7 | 0 … 9999 |
| Rotation and animation | Longitude | `Orbit` | 12 | -720 … 720 |
| Rotation and animation | Latitude | `Tilt` | 8 | -90 … 90 |
| Rotation and animation | Axis roll | `Roll` | 0 | -360 … 360 |
| Rotation and animation | Cycle (frames) | `Cycle` | 480 | 1 … 36000 |
| Rotation and animation | Rotation speed | `Spin` | 0.24 | -4 … 4 |
| Rotation and animation | Plasma speed | `Rate` | 1 | -5 … 5 |
| Rotation and animation | Animation phase | `Phase` | 0 | 0 … 1 |
| Photosphere | Tint / custom · Red | `TintR` | 1 | 0 … 1 |
| Photosphere | Tint / custom · Green | `TintG` | 1 | 0 … 1 |
| Photosphere | Tint / custom · Blue | `TintB` | 1 | 0 … 1 |
| Photosphere | White highlights | `Heat` | 1 | 0 … 3 |
| Photosphere | Surface scale | `Pattern` | 4.3 | 1 … 20 |
| Photosphere | Contrast | `Contrast` | 1 | 0 … 2 |
| Photosphere | Turbulence | `Warp` | 1 | 0 … 2.5 |
| Photosphere | Granulation | `Grain` | 1 | 0 … 2.5 |
| Photosphere | Sunspots | `Spots` | 0.68 | 0 … 2 |
| Flames and prominences | Flame intensity | `Flames` | 0.81 | 0 … 4 |
| Flames and prominences | Flame height | `FlameHeight` | 0.225 | 0.01 … 1.5 |
| Flames and prominences | Flame thickness | `Thickness` | 1 | 0.15 … 2.5 |
| Flames and prominences | Flame density | `Density` | 71 | 5 … 240 |
| Flames and prominences | Loop intensity | `Arcs` | 0.86 | 0 … 4 |
| Flames and prominences | Loop sectors | `Count` | 17 | 3 … 64 |
| Corona and light | Corona density | `Corona` | 1 | 0 … 5 |
| Corona and light | Corona radius | `Extent` | 0.72 | 0.01 … 4 |
| Corona and light | Coronal rays | `Rays` | 1 | 0 … 2.5 |
| Corona and light | Glow density | `Glow` | 0.83 | 0 … 4 |
| Corona and light | Glow radius | `GlowSize` | 0.79 | 0.01 … 4 |
| Corona and light | Lens flare | `Flare` | 0.22 | 0 … 4 |
| Plane and sky | Environment | `Environment` | Black | Transparent / Black / Stars / Below disk / Disk plane / Perspective |
| Plane and sky | Grid / stars · Red | `SkyR` | 1 | 0 … 1 |
| Plane and sky | Grid / stars · Green | `SkyG` | 0.88 | 0 … 1 |
| Plane and sky | Grid / stars · Blue | `SkyB` | 0.77 | 0 … 1 |
| Plane and sky | Grid / star light | `SkyPower` | 0.12 | 0 … 6 |
| Plane and sky | Grid density | `GridDensity` | 0.56 | 0.08 … 3 |
| Plane and sky | Line width | `GridLine` | 1 | 0.1 … 5 |
| Plane and sky | Grid angle | `GridAngle` | 30 | -360 … 360 |
| Plane and sky | Grid / star warp | `Deflection` | 0 | 0 … 1 |
| Plane and sky | Plane depth | `PlaneDepth` | 1.22 | 1.01 … 25 |
| Plane and sky | Perspective tilt | `FloorAngle` | 18 | 1 … 89 |
| Plane and sky | Reflection | `Mirror` | 0.58 | 0 … 1 |
| Plane and sky | Surface roughness | `Roughness` | 0.08 | 0 … 2 |
| Plane and sky | Mirror mode | `MirrorMode` | Reflected camera | Reflected camera / Inverted image |
| Plane and sky | Camera distance | `Distance` | 12 | 2.5 … 120 |
| Plane and sky | Haze | `Haze` | 0 | 0 … 3 |
| Plane and sky | Reflection offset (v4) | `Gap` | 2.04 | 1 … 6 |
| Plane and sky | Reflection scale (v4) | `Ratio` | 0.9 | 0.15 … 1.5 |
| Основные | Sampling | `Sampling` | Preview 1x | Preview 1x / Fine 4x |
| Основные | Vertical axis | `Flip` | Fusion | Fusion / Flip Y |

## EmberPlanet

[Исходник](../Fuses/EmberPlanet.fuse)

| Раздел | Параметр | ID | По умолчанию | Диапазон или варианты |
|---|---|---|---|---|
| Основные | Planet type | `Type` | Ocean world | Ocean world / Rocky desert / Ice world / Gas giant / Lava world / Moon |
| Основные | Center | `Center` | 0.5, 0.5 | X, Y |
| Основные | Radius | `Radius` | 0.335 | 0.003 … 3 |
| Основные | Brightness | `Power` | 1 | 0 … 5 |
| Основные | Surface seed | `Seed` | 7 | 0 … 9999 |
| Rotation and animation | Longitude | `Orbit` | 12 | -720 … 720 |
| Rotation and animation | Latitude | `Tilt` | 8 | -90 … 90 |
| Rotation and animation | Axis roll | `Roll` | -14 | -360 … 360 |
| Rotation and animation | Cycle (frames) | `Cycle` | 480 | 1 … 36000 |
| Rotation and animation | Rotation speed | `Spin` | 0.24 | -4 … 4 |
| Rotation and animation | Cloud speed | `Rate` | 1 | -5 … 5 |
| Rotation and animation | Animation phase | `Phase` | 0 | 0 … 1 |
| Surface and clouds | Surface tint · Red | `TintR` | 1 | 0 … 1 |
| Surface and clouds | Surface tint · Green | `TintG` | 1 | 0 … 1 |
| Surface and clouds | Surface tint · Blue | `TintB` | 1 | 0 … 1 |
| Surface and clouds | Terrain scale | `Pattern` | 2.85 | 0.4 … 12 |
| Surface and clouds | Relief | `Terrain` | 1 | 0 … 2.5 |
| Surface and clouds | Sea / layer level | `Ocean` | 0.49 | 0 … 1 |
| Surface and clouds | Cloud density | `Clouds` | 0.71 | 0 … 2.5 |
| Surface and clouds | Band frequency | `Belt` | 1 | 0.1 … 4 |
| Surface and clouds | Night lights / lava | `Night` | 0.6 | 0 … 3 |
| Lighting and atmosphere | Light angle | `SunAngle` | 150 | -360 … 360 |
| Lighting and atmosphere | Light phase | `SunPhase` | 72 | 0 … 180 |
| Lighting and atmosphere | Shadow fill | `Ambient` | 0.027 | 0 … 0.6 |
| Lighting and atmosphere | Terminator softness | `Softness` | 0.055 | 0.005 … 0.45 |
| Lighting and atmosphere | Specular | `Shine` | 0.73 | 0 … 3 |
| Lighting and atmosphere | Atmosphere density | `Atmo` | 1 | 0 … 4 |
| Lighting and atmosphere | Atmosphere depth | `WidthAtmo` | 0.048 | 0.002 … 0.25 |
| Lighting and atmosphere | Atmosphere tint · Red | `AirR` | 1 | 0 … 1 |
| Lighting and atmosphere | Atmosphere tint · Green | `AirG` | 1 | 0 … 1 |
| Lighting and atmosphere | Atmosphere tint · Blue | `AirB` | 1 | 0 … 1 |
| Rings and shadows | Ring opacity | `Rings` | 0 | 0 … 1 |
| Rings and shadows | Inner radius | `Inner` | 1.31 | 1.02 … 3 |
| Rings and shadows | Ring width | `Span` | 0.89 | 0.04 … 2 |
| Rings and shadows | Shadow strength | `RingShadow` | 0.82 | 0 … 1 |
| Rings and shadows | Ring color · Red | `DustR` | 1 | 0 … 1 |
| Rings and shadows | Ring color · Green | `DustG` | 0.826 | 0 … 1 |
| Rings and shadows | Ring color · Blue | `DustB` | 0.61 | 0 … 1 |
| Cinematic lighting | Rim light | `Rim` | 0.54 | 0 … 3 |
| Cinematic lighting | Halo radius | `Halo` | 0.21 | 0.02 … 1.2 |
| Cinematic lighting | Sunrise glow | `Sunrise` | 0.23 | 0 … 4 |
| Cinematic lighting | Sun offset | `SunOffset` | 0.018 | -0.35 … 0.35 |
| Cinematic lighting | Lens streak | `Flare` | 0.12 | 0 … 2 |
| Cinematic lighting | Sunrise color · Red | `SunTintR` | 1 | 0 … 1 |
| Cinematic lighting | Sunrise color · Green | `SunTintG` | 0.585 | 0 … 1 |
| Cinematic lighting | Sunrise color · Blue | `SunTintB` | 0.235 | 0 … 1 |
| Cinematic lighting | Twilight band | `Twilight` | 0.49 | 0 … 3 |
| Cinematic lighting | Night rim | `DarkRim` | 0.15 | 0 … 1 |
| Aurora and night sky | Aurora intensity | `Aurora` | 0.42 | 0 … 4 |
| Aurora and night sky | Aurora latitude | `AuroraLat` | 64 | 20 … 85 |
| Aurora and night sky | Curtain height | `Curtain` | 0.086 | 0.01 … 0.32 |
| Aurora and night sky | Aurora speed | `AuroraRate` | 1 | -5 … 5 |
| Aurora and night sky | Aurora color · Red | `AuroraTintR` | 0.046 | 0 … 1 |
| Aurora and night sky | Aurora color · Green | `AuroraTintG` | 1 | 0 … 1 |
| Aurora and night sky | Aurora color · Blue | `AuroraTintB` | 0.633 | 0 … 1 |
| Aurora and night sky | City bloom | `CityGlow` | 0.56 | 0 … 3 |
| Aurora and night sky | City coverage | `GridLights` | 0.57 | 0 … 1 |
| Weather and geology | Cloud shadows | `CloudDepth` | 0.67 | 0 … 1 |
| Weather and geology | Storm strength | `Cyclone` | 0.65 | 0 … 2.5 |
| Weather and geology | Storm radius | `StormSize` | 0.24 | 0.04 … 0.65 |
| Weather and geology | Storm latitude | `StormLat` | -19 | -70 … 70 |
| Weather and geology | Storm longitude | `StormLon` | -28 | -180 … 180 |
| Weather and geology | Lightning | `Bolts` | 0 | 0 … 3 |
| Weather and geology | Ocean glint | `OceanGlint` | 0.72 | 0 … 3 |
| Weather and geology | Lava bloom | `LavaGlow` | 0.68 | 0 … 3 |
| Weather and geology | Terrain shadows | `Mountains` | 0.62 | 0 … 2.5 |
| Weather and geology | Ring highlights | `RingGlint` | 0.5 | 0 … 3 |
| Plane and sky | Environment | `Environment` | Transparent | Transparent / Black / Stars / Below disk / Disk plane / Perspective |
| Plane and sky | Grid / stars · Red | `SkyR` | 1 | 0 … 1 |
| Plane and sky | Grid / stars · Green | `SkyG` | 0.88 | 0 … 1 |
| Plane and sky | Grid / stars · Blue | `SkyB` | 0.77 | 0 … 1 |
| Plane and sky | Grid / star light | `SkyPower` | 0.43 | 0 … 6 |
| Plane and sky | Grid density | `GridDensity` | 0.56 | 0.08 … 3 |
| Plane and sky | Line width | `GridLine` | 1 | 0.1 … 5 |
| Plane and sky | Grid angle | `GridAngle` | 30 | -360 … 360 |
| Plane and sky | Grid / star warp | `Deflection` | 0 | 0 … 1 |
| Plane and sky | Plane depth | `PlaneDepth` | 1.22 | 1.01 … 25 |
| Plane and sky | Perspective tilt | `FloorAngle` | 18 | 1 … 89 |
| Plane and sky | Reflection | `Reflection` | 0.44 | 0 … 1 |
| Plane and sky | Surface roughness | `Roughness` | 0.08 | 0 … 2 |
| Plane and sky | Mirror mode | `MirrorMode` | Reflected camera | Reflected camera / Inverted image |
| Plane and sky | Camera distance | `Distance` | 12 | 2.5 … 120 |
| Plane and sky | Haze | `Haze` | 0 | 0 … 3 |
| Основные | Sampling | `Sampling` | Preview 1x | Preview 1x / Fine 4x |
| Основные | Vertical axis | `Flip` | Fusion | Fusion / Flip Y |

## EmberLeader

[Исходник](../Fuses/EmberLeader.fuse)

| Раздел | Параметр | ID | По умолчанию | Диапазон или варианты |
|---|---|---|---|---|
| Основные | Text | `StyledText` | СОЛНЦЕ | Текст |
| Основные | Typeface | `Typeface` | Ember Sans | Ember Sans / Ember Sans Bold / System font |
| System font only | Font | `Font` | Arial | Текст |
| System font only | Style | `Style` | Regular | Текст |
| Основные | Text size | `TextSize` | 0.018 | 0.0001 … 0.5 |
| Основные | Tracking | `Tracking` | 0.045 | -0.1 … 1 |
| Основные | Line spacing | `Leading` | 1.25 | 0.7 … 2.5 |
| Основные | Text opacity | `TextAlpha` | 1 | 0 … 1 |
| Основные | Text color · Red | `InkR` | 1 | 0 … 1 |
| Основные | Text color · Green | `InkG` | 0.973 | 0 … 1 |
| Основные | Text color · Blue | `InkB` | 0.9 | 0 … 1 |
| Основные | Fit underline to text | `AutoLength` | 1 | 0 / 1 |
| Основные | Target | `Target` | 0.434, 0.521 | X, Y |
| Основные | Label position | `LabelPos` | 0.643, 0.652 | X, Y |
| Основные | Underline length | `LineLength` | 0.174 | 0.015 … 0.75 |
| Основные | Gap | `LineGap` | 0.02 | 0 … 0.15 |
| Основные | Stroke | `StrokeWidth` | 1.25 | 0.1 … 8 |
| Основные | Dot radius | `DotRadius` | 2.25 | 0 … 10 |
| Основные | Draw | `DrawAmount` | 1 | 0 … 1 |
| Основные | Opacity | `Opacity` | 0.9 | 0 … 1 |
| Основные | Line color · Red | `LineR` | 1 | 0 … 1 |
| Основные | Line color · Green | `LineG` | 0.954 | 0 … 1 |
| Основные | Line color · Blue | `LineB` | 0.86 | 0 … 1 |
