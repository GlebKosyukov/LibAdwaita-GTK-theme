#!/usr/bin/env bash
# accent.sh blue|teal|green|yellow|orange|red|pink|purple|slate|#RRGGBB|system|watch
set -euo pipefail
DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
KEY=(org.gnome.desktop.interface accent-color)

apply() {
  local bg fg='#ffffff' text
  case "$1" in
    blue)   bg='#3584e4'; text='#81d0ff' ;;
    teal)   bg='#2190a4'; text='#7bdff4' ;;
    green)  bg='#3a944a'; text='#8de698' ;;
    yellow) bg='#c88800'; text='#ffc057' ;;
    orange) bg='#ed5b00'; text='#ff9c5b' ;;
    red)    bg='#e62d42'; text='#ff888c' ;;
    pink)   bg='#d56199'; text='#ffa0d8' ;;
    purple) bg='#9141ac'; text='#fba7ff' ;;
    slate)  bg='#6f8396'; text='#bbd1e5' ;;
    \#*)
      [[ $1 =~ ^#[0-9a-fA-F]{6}$ ]] || { echo "Нужен формат #RRGGBB" >&2; return 1; }
      bg=$1; text="mix($1, #ffffff, 0.45)"
      # тёмный текст на светлом акценте
      local r=$((16#${1:1:2})) g=$((16#${1:3:2})) b=$((16#${1:5:2}))
      if (( (r*299 + g*587 + b*114) / 1000 > 160 )); then fg='#1d1d20'; fi ;;
    *) echo "Неизвестный цвет: $1" >&2; return 1 ;;
  esac
  local f
  for f in "$DIR"/gtk-[34].0/{gtk,gtk-dark,accent}.css; do
    sed -i -e "s|^@define-color accent_bg_color .*|@define-color accent_bg_color $bg;|" \
           -e "s|^@define-color accent_fg_color .*|@define-color accent_fg_color $fg;|" \
           -e "s|^@define-color accent_color .*|@define-color accent_color $text;|" "$f"
  done
  echo "Акцент: $1 (перезапустите приложения)"
}

system_accent() { gsettings get "${KEY[@]}" | tr -d "'"; }

case "${1:-system}" in
  system) apply "$(system_accent)" ;;
  watch)
    apply "$(system_accent)"
    gsettings monitor "${KEY[@]}" | while read -r _; do apply "$(system_accent)"; done ;;
  *) apply "$1" ;;
esac
