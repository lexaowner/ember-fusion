![Ember Fusion v5 — инструменты для космических сцен в DaVinci Resolve](assets/cover.jpg)

<p align="center">
  <a href="docs/install.md"><b>Установка</b></a> ·
  <a href="docs/gallery.md">Галерея</a> ·
  <a href="docs/guide.md">Руководство</a> ·
  <a href="docs/controls.md">Inspector</a> ·
  <a href="docs/troubleshooting.md">Решение проблем</a> ·
  <a href="README.en.md">English</a>
</p>

# Ember Fusion

Соберите пролёт над аккреционным диском, закат на орбите или схему с подписями прямо на странице **Fusion** в DaVinci Resolve. Четыре ноды генерируют изображение по параметрам. Для работы сцен не нужны исходные видео и карты текстур.

<p align="center">
  <a href="assets/Ember_v5_Demo.mp4"><img src="assets/showcase.webp" width="640" alt="Солнце, орбитальный рассвет, полярное сияние, шторм и кольца в движении"></a>
  <br>
  <a href="assets/Ember_v5_Demo.mp4"><b>Скачать демо</b></a> · 16 секунд · 1280 × 720 · 25 кадров/с
</p>

## Первый кадр

1. Распакуйте проект и закройте Resolve. Скопируйте четыре файла из [Fuses](Fuses) в пользовательскую папку Fusion. [Пути для Windows и macOS](docs/install.md).
2. Откройте Fusion Composition и перетащите [StartHere.setting](Presets/StartHere.setting) в область нод.
3. Соедините **FinalImage → MediaOut1**. Выберите **Caption** и замените «СОЛНЦЕ» в поле **Text**. Нажмите **2** на FinalImage для просмотра.

## Выберите инструмент

| [Ember Horizon](docs/guide.md#ember-horizon) | [Ember Star](docs/guide.md#ember-star) |
| --- | --- |
| [![Зеркало под аккреционным диском](assets/horizon.jpg)](Presets/Scenes/05_Mirror.setting) | [![Солнечная поверхность и плазма](assets/chromosphere.png)](Presets/Stars/02_Chromosphere.setting) |
| **Чёрная дыра** · Орбитальная камера, потоки газа, фотонное кольцо и отражение. [9 сцен](docs/gallery.md#horizon) | **Звёзды** · Солнце, карлики и гиганты. Управляйте грануляцией, короной и протуберанцами. [12 сцен](docs/gallery.md#star) |
| [**Ember Planet**](docs/guide.md#ember-planet) | [**Ember Leader**](docs/guide.md#ember-leader) |
| [![Полярное сияние на ночной стороне](assets/aurora.jpg)](Presets/Planets/09_Aurora.setting) | [![Подпись атмосферы с выноской](assets/callout.jpg)](Presets/PlanetStart.setting) |
| **Планеты** · Меняйте фазу, погоду и рельеф. Добавляйте кольца, молнии или ночное освещение. [14 сцен](docs/gallery.md#planet) | **Выноски** · Привяжите линию к точке, введите текст на русском или английском и анимируйте появление. [4 титра](docs/gallery.md#titles) |

Ещё [4 стартовые композиции](docs/gallery.md#start) объединяют ноды и помогают проверить установку. Всего в комплекте **43 файла** `.setting`.

## Что попробовать дальше

- [Поместить планету рядом с Солнцем](Presets/Sun_and_Planet.setting) и изменить размер спутника отдельно от звезды.
- [Настроить сетку и зеркало](docs/guide.md#plane-and-sky) или наложить объект на собственное видео.
- [Сделать десятисекундную петлю](docs/guide.md#animation) без повторения последнего кадра.
- [Посмотреть допустимые значения параметров](docs/controls.md) и их идентификаторы для выражений.

## Совместимость

Выход каждой ноды — двумерное изображение. Для Horizon, Star и Planet требуется работающий GPU-рендер Fusion DVIP. Для подписей есть два встроенных начертания с кириллицей. Сцены рассчитаны на 16:9. Масштабы и цвета художественные.

Кадры демо рассчитаны на CPU из кода эффектов. Локальные тесты проверяют графы и параметры. Проверка конкретной версии Resolve и видеокарты описана в [руководстве по тестированию](docs/development.md).

[Изменения v5](CHANGELOG.md) · [Исходники и тесты](docs/development.md) · [Условия использования шрифта](FONT_LICENSE.txt)
