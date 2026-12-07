#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
  echo "Не запускай этот скрипт от root: makepkg должен работать обычным пользователем."
  exit 1
fi

command -v pacman >/dev/null 2>&1 || {
  echo "Этот установщик предназначен для Arch Linux и совместимых систем."
  exit 1
}

sudo pacman -S --needed --noconfirm base-devel cmake ninja qt6-base qt6-declarative
cd "$(dirname "$(readlink -f "$0")")"
makepkg -si

echo "FILYA установлена. Запуск: filya"
