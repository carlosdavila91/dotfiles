#!/usr/bin/env bash
#
# Applies the VS Code user configuration (editors/code/) for the current OS.
# Safe to re-run; see editors/code/README.md for details.

vscode_dotfiles_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

bash "$vscode_dotfiles_root/scripts/vscode/apply" ||
	echo "VS Code setup failed - run: dot vscode apply"

unset vscode_dotfiles_root
