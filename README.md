# Adw-Dark-Accent

## Установка
    mkdir -p ~/.local/share/themes
    cp -r Adw-Dark-Accent ~/.local/share/themes/

## Запуск
    GTK_THEME=Adw-Dark-Accent gtk4-widget-factory        # проверить
    gsettings set org.gnome.desktop.interface gtk-theme Adw-Dark-Accent

Для всей сессии: добавьте `GTK_THEME=Adw-Dark-Accent` в
`~/.config/environment.d/gtk-theme.conf` и перелогиньтесь.

## Акцент
    cd ~/.local/share/themes/Adw-Dark-Accent
    ./accent.sh purple
    ./accent.sh '#ff7800'
    ./accent.sh system   # из настроек GNOME 47+
    ./accent.sh watch    # следить за изменениями (процесс должен работать)

После смены цвета перезапустите приложения.

## Ограничения
- Тема рассчитана на обычные GTK4-приложения. Приложения на libadwaita
  уже выглядят так; GTK_THEME заменит их родной стиль и может испортить вид,
  поэтому для них переменную лучше не задавать.
- Это приближение к libadwaita, а не точная копия: редкие виджеты
  могут выглядеть проще.

## GTK3
Тема та же, акцент `accent.sh` меняет сразу для GTK3 и GTK4.

    GTK_THEME=Adw-Dark-Accent gtk3-widget-factory
