# Свои моды и античит

[← Вики](README.md)

На сервере стоит античит **PointZero**. При входе он проверяет моды в твоей игре: пускает, только если каждый мод есть в списке разрешённых. Проверяется сам файл мода, поэтому подходит только **та же версия**, что в списке.

## Что можно

- **Выключать** любые необязательные моды сборки: миникарту, шейдеры, зум, оптимизацию. Пустит и без них.
- **Добавлять** моды из таблицы ниже. Скачивай **именно указанную версию**: ссылка ведёт прямо на неё. Файл клади в папку `mods` своей сборки (в Prism: ПКМ по сборке → **Folder** → `mods`).
- **Ресурспаки и шейдеры** ставь любые, их античит не проверяет.

## Разрешённые моды не из сборки

| Мод | Зачем | Версия (скачать именно её) |
|---|---|---|
| Better Clouds | объёмные облака (с шейдерами лучше выключить) | [1.13.6+26.1.2-neoforge-release](https://modrinth.com/mod/better-clouds/version/nNnnD5Om) |
| BetterF3 | удобный экран F3 | [18.0.2](https://modrinth.com/mod/betterf3/version/qX8kcwKf) |
| Blur+ | размытие фона в меню | [6.3.0+26.1-neoforge](https://modrinth.com/mod/blur-plus/version/4zKc5SVa) |
| BuildPrint - Schematics & Printer (Litematica Alternative) | схематики, вместо Forgematica | [0.1.42+26.1](https://modrinth.com/mod/buildprint/version/cRUmdfPK) |
| Continuity: NeoForged | соединённые текстуры стекла и блоков, нужен ресурспак с CTM | [3.0.15+26.1.2](https://modrinth.com/mod/continuity-neoforged/version/PKVWBMLd) |
| Cull Leaves | оптимизация листвы | [4.1.2+26.1-neoforge](https://modrinth.com/mod/cull-leaves/version/LCAZCdCv) |
| Distant Horizons | дальняя прорисовка | [3.3.3-26.1.2](https://modrinth.com/mod/distanthorizons/version/QHxoccsN) |
| Dynamic FPS | меньше нагрузки, когда игра свёрнута | [3.11.7](https://modrinth.com/mod/dynamic-fps/version/V6JHyPSD) |
| Essential | косметика, скриншоты, друзья | [1.5.3](https://modrinth.com/mod/essential/version/uymzrGQS) |
| Euphoria Patches | дополнение к шейдерам Complementary r5.10.1 | [1.11.7-r5.10.1-neoforge](https://modrinth.com/mod/euphoria-patches/version/f3XBhmT4) |
| Fair Freecam | ещё один честный freecam. Ставить вместо Freecam (Fair Play) из сборки: вместе игра не запустится | [26.7.0](https://modrinth.com/mod/fairfreecam/version/ADwzncRC) |
| Falling Leaves | падающие листья | [26.1.2-3.1.0](https://modrinth.com/mod/fallingleavesforge/version/WKteUI1m) |
| JourneyMap | карта, вместо Xaero's | [26.1.2-6.0.10+neoforge](https://modrinth.com/mod/journeymap/version/9CsaQLo2) |
| Just Zoom | зум через подзорную трубу | [3.1.0-26.1.2-neoforge](https://modrinth.com/mod/just-zoom/version/sOwgbHUs) |
| Ok Zoomer - It's Zoom! | зум, вместо Zoomify | [17.0.0-beta.7](https://modrinth.com/mod/ok-zoomer/version/2LEV4zNa) |
| Particle Rain | дождь и снег частицами | [v4.0.5+26.1-neoforge](https://modrinth.com/mod/particle-rain/version/DsLZ99RS) |
| Particular Reforged | брызги у водопадов, пыль, светлячки | [1.6.3](https://modrinth.com/mod/particular-reforged/version/wwRJYecM) |
| Roughly Enough Items (REI) | рецепты, вместо JEI | [26.1.819+neoforge](https://modrinth.com/mod/rei/version/isd1MxO2) |
| Shulker Box Tooltip | содержимое шалкеров в подсказке | [5.4.3+26.1.1-neoforge](https://modrinth.com/mod/shulkerboxtooltip/version/Eq2lNUcF) |
| Sound Physics Remastered | реалистичное эхо и приглушение звука | [neoforge-1.5.2+26.1.2](https://modrinth.com/mod/sound-physics-remastered/version/bi1FjWU6) |
| Squall | рябь на воде в дождь | [1.1.0+neoforge-mc26.1-26.1.2](https://modrinth.com/mod/squall/version/1WtSxcNK) |
| Subtle Effects | много мелких частиц, звуков и анимаций | [1.15.3](https://modrinth.com/mod/subtle-effects/version/epwZuEkx) |
| Visuality: Reforged | частицы вокруг мобов | [3.0.0](https://modrinth.com/mod/visuality-forge/version/WX1OIBr6) |
| WTHIT | подсказки, вместо Jade | [neo-19.0.1](https://modrinth.com/mod/wthit/version/86roxNra) |
| Xaero Zoomout | сильнее отдалять карту Xaero's | [2.0.0+26.1.2](https://modrinth.com/mod/xaero-zoomout/version/q2a7uANY) |

Нужные этим модам библиотеки, их тоже нужно поставить:

| Библиотека | Для чего | Версия |
|---|---|---|
| bad packets | WTHIT | [neo-0.12.2](https://modrinth.com/mod/badpackets/version/8PgyQyuN) |
| BaguetteLib | Particular Reforged | [2.0.9](https://modrinth.com/mod/baguettelib/version/DfbmH7SR) |
| Fzzy Config | Subtle Effects | [0.7.7+26.1+neoforge](https://modrinth.com/mod/fzzy-config/version/HXARGQ9W) |
| Konkrete | Just Zoom | [1.10.1-26.1.1-neoforge](https://modrinth.com/mod/konkrete/version/S3KyS0Na) |
| Kotlin for Forge | Fzzy Config | [6.6.0](https://modrinth.com/mod/kotlin-for-forge/version/XGrr806v) |
| MidnightLib | Blur+, Cull Leaves | [1.10.0+26.1-neoforge](https://modrinth.com/mod/midnightlib/version/WQfVY6eb) |
Под NeoForge 26.1.2 нет OptiFine, Embeddium и Oculus, поэтому в сборке Sodium и Iris без альтернатив. **Voxy** выходит только для Fabric и на NeoForge не запустится; для дальней прорисовки используй **Distant Horizons** из таблицы. Оригинальный Freecam (с полётом сквозь блоки) и моды на fullbright запрещены.

Хочешь мод, которого нет в списке? Напиши администрации. Если это клиентский мод без преимущества в игре, его добавят в разрешённые.

## Ошибки при входе

Если античит не пустил, на экране будет код ошибки:

| Код | Что значит | Что делать |
|---|---|---|
| PZ-101 | Не установлен PointZero | Поставь сборку заново из `.mrpack` |
| PZ-102 | Игра не ответила на проверку | Перезайди; если повторяется — переустанови сборку |
| PZ-103 | Другая версия PointZero | Скачай свежую сборку из релиза |
| PZ-201 | Стоит мод не из разрешённых | Убери мод, названный в окне ошибки |
| PZ-202 | Мод разрешён, но другой версии | Скачай версию из таблицы выше или из сборки |
| PZ-203 | Файлы модов не совпадают с отчётом | Переустанови сборку |
| PZ-401 | Подключён java-агент | Запусти игру без сторонних агентов и инжекторов |
