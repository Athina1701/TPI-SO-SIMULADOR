#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
# Requiere Python 3 con venv, Tk y binutils en Linux.
python3 -c 'import tkinter'
if [[ ! -x .venv/linux/bin/python ]]; then
    python3 -m venv --copies .venv/linux
fi
python_linux=.venv/linux/bin/python
"$python_linux" -m pip install --no-compile -r requirements.txt pyinstaller==6.22.3
export PYINSTALLER_CONFIG_DIR="$PWD/.venv/cache-linux"
"$python_linux" -m PyInstaller --onefile --collect-all customtkinter \
    --name SimuladorSO-Linux --specpath .venv --workpath .venv/build-linux main_gui.py
