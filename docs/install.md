# Установка и первый запуск

[Главная](../README.md) · [Все сцены](gallery.md) · [Если что-то не работает](troubleshooting.md)

## 1. Скопируйте четыре ноды

Если вы открыли проект на GitHub, скачайте **Code → Download ZIP** и распакуйте его. Если архив уже распакован, начните с папки [Fuses](../Fuses). Для установки не нужны Git, Python или компилятор.

Закройте Resolve. Создайте папку `Fuses`, если её нет. Перенесите в неё все четыре файла с расширением `.fuse`. В Windows путь можно вставить в окно **Win + R**, на macOS — в **Finder → Перейти → Переход к папке**.

**Windows**

```text
%APPDATA%\Blackmagic Design\DaVinci Resolve\Support\Fusion\Fuses
```

**macOS**

```text
~/Library/Application Support/Blackmagic Design/DaVinci Resolve/Fusion/Fuses/
```

Папку [Presets](../Presets) держите рядом с проектом. В ней лежат готовые графы. Изображения и видео из `assets` нужны только для просмотра.

## 2. Проверьте установку

Откройте **Fusion Composition** на таймлайне 16:9 и перейдите на страницу **Fusion**. Нажмите **Shift + Space** и введите `Ember`. В поиске должны появиться Horizon, Star, Planet и Leader.

Перетащите [StartHere.setting](../Presets/StartHere.setting) на пустое место в области нод. Если перетаскивание недоступно, откройте файл в текстовом редакторе, скопируйте текст целиком и вставьте в область нод.

```mermaid
flowchart TD
    S["Sun · Ember Star"] -->|Background| M["FinalImage · Merge"]
    C["Caption · Ember Leader"] -->|Foreground| M
    M --> O["MediaOut1"]
```

Соединение **FinalImage → MediaOut1** добавьте вручную. Выделите FinalImage и нажмите **2**. Если правый Viewer показывает только надпись на клетчатом фоне, переключите его с Caption на FinalImage.

## 3. Измените сцену

- В **Caption → Text** введите «ФОТОСФЕРА». Переместите точку **Target** на край звезды, а **Label position** в свободную область кадра.
- В **Sun → Flames and prominences** увеличьте **Flame height** с 0.225 до 0.35. За движение поверхности отвечает **Plasma speed**.
- Для проверки планет откройте [PlanetStart.setting](../Presets/PlanetStart.setting) в отдельной композиции. В нём выход также называется FinalImage.

У одиночных пресетов подключайте к MediaOut1 сам генератор. У [TextCheck.setting](../Presets/TextCheck.setting) единственная нода называется Caption.

## Обновление и откат

Перед заменой сохраните старые файлы вне всех папок Fuses. В v5 обновились Star, Planet и Leader. Horizon сохранил реализацию v4. Не оставляйте две версии с одинаковым идентификатором в путях поиска.

Проверьте один старый проект на копии таймлайна. У Star прежний Mirror floor соответствует Below disk. Освещение и отражения могут выглядеть иначе. В старых графах с отдельной Text+ очистите поле Text в Leader, если надпись задваивается.

Для отката закройте Resolve, верните сохранённые файлы и перезапустите программу. Для удаления уберите только четыре файла Ember. В проектах, которые их используют, ноды станут недоступны до повторной установки.
