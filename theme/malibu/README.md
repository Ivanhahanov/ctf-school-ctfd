# Malibu CTF

Тема `malibu` для CTFd 3.8.5. Главная оформлена как афиша соревнования. Шапка и главная используют Event Name из настроек CTFd. Задания, формы, профиль и таблица результатов используют общую палитру. Кнопки заданий, модальные окна, workspace и навигация турниров используют существующие шаблоны и скрипты CTFd.

Dockerfile устанавливает `malibu` рядом с `alfa`. Malibu переиспользует шаблоны и собранные ресурсы Alfa. Свои стили, шрифты и иллюстрация лежат в `theme/malibu/static`. Главная сохраняет пользовательский текст из страницы `index`.

## Публикация в Selectel

Из `ctf-cloud-infra` в Nix shell и с действующими `TLS_CERT` и `TLS_KEY`:

```bash
export CLOUD=selectel
export STATE_DIR="$PWD/../.ctf-selectel-state"
export CTFD_IMAGE_TAG=v1.0.2-malibu

make registry-login
make image-ctfd
make platform TAG=v1.0.4 IMAGE_TAG=v1.0.0
```

`CTFD_IMAGE_TAG` — тег нового образа CTFd. `IMAGE_TAG` здесь сохраняет текущие версии контроллера и guard. `TAG` задаёт новый OCI-релиз Flux. После обновления реплик выбери `malibu` в **Admin → Config → Theme** и нажми **Update**. [Смена темы в CTFd](https://docs.ctfd.io/tutorials/themes/switching-themes/)

## Визуальные референсы

- Сумеречная палитра и силуэты пальм. [Официальная галерея Rockstar Games](https://www.rockstargames.com/VI/media)
- Закруглённые фасады, горизонтальные линии и неон. [Miami Design Preservation League](https://mdpl.org/design-style/art-deco-design-style/)
- Берег Тихого океана и калифорнийские холмы. [California State Parks](https://www.parks.ca.gov/?page_id=24409)
- Узкие заголовки на латинице и кириллице. Используется локальный Oswald по лицензии [SIL OFL](static/fonts/OFL-Oswald.txt).

Иллюстрация побережья создана встроенным ImageGen и сохранена в [coast.webp](static/img/coast.webp). Промпт генерации:

> Use case: stylized-concept. Asset type: full-width landscape background for the custom Malibu capture-the-flag event website, 16:9 horizontal. Original cinematic editorial illustration of a fictional California coastal boulevard at dusk: tall palms, curving three-story art deco hotel with restrained warm coral neon on the right, dark ocean and far coastal hills on the left, faint warm reflections on the promenade. A thin orange-rose sunset under a deep purple and violet blue sky; cool mint-blue glass highlights. Place the architecture and strongest detail in the right half and near the bottom, leave the left half visually quiet and relatively dark for white UI text. Refined graphic color grading, believable architecture, subtly grainy print finish, elegant nightlife, strong silhouettes. Image fills its canvas, no frame. No people, no readable words, no logos, no watermarks, no game characters or recreation of existing artwork.
