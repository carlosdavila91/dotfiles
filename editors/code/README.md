# VS Code configuration

These files are applied to the VS Code **user** directory by
`scripts/vscode/apply` (run it as `dot vscode apply`).

## Files

| File                     | Role                                                                      |
| ------------------------ | ------------------------------------------------------------------------- |
| `settings.all.json`      | Settings shared by every OS                                              |
| `settings.linux.json`    | Linux-only overrides (merged on top of `settings.all.json`)              |
| `settings.macos.json`    | macOS-only overrides                                                      |
| `settings.windows.json`  | Windows-only overrides                                                    |
| `keybindings.json`       | Linked (or copied) as `keybindings.json`                                 |
| `extensions.json`        | Installed through the `code` CLI (VS Code ignores this file in the user dir) |

`settings.json` in the VS Code user directory is **generated**: VS Code has no
"include" mechanism, so the script deep-merges `settings.all.json` with
`settings.<os>.json` and writes the result. Do not edit it by hand — edit the
files in this folder instead. To change settings on a machine, edit the sources
and re-run the script.

## How it runs

- Automatically on every `dot symlinks apply` (hook in `symlinks/conf.yaml`)
- Automatically at the end of `dot self install`
  (`restoration_scripts/03-vscode.sh`)
- Manually: `dot vscode apply` or `bash scripts/vscode/apply`

## Where the files land

| OS                       | VS Code user directory                                              |
| ------------------------ | -------------------------------------------------------------------- |
| Linux                    | `~/.config/Code/User` (honours `$XDG_CONFIG_HOME`)                  |
| macOS                    | `~/Library/Application Support/Code/User`                            |
| Windows (Git Bash/MSYS)  | `$APPDATA/Code/User`                                                 |
| WSL + Windows VS Code    | Windows-side `%APPDATA%\Code\User` (Remote-WSL keeps settings there) |
| WSL + Linux `code`       | `~/.config/Code/User` inside WSL                                     |

Override the detection with `DOT_VSCODE_USER_DIR=/path/to/Code/User`.

## Behaviour details

- **Backups**: an existing `settings.json` / `keybindings.json` that was not
  produced by this script is moved to `<name>.bak-<timestamp>` the first time.
  Re-runs recognise the `DOTFILES-MANAGED` marker and simply overwrite the
  generated file.
- **Stale links**: `settings.all.json`, `settings.linux.json`, … left in the
  user directory by older versions of this setup are removed (only when they
  are symlinks into this repo).
- **Windows symlinks**: creating symlinks requires Developer Mode or admin
  rights; without them the script copies the file instead and refreshes the
  copy on every run.
- **Extensions**: installed only when the `code` CLI is on `PATH`; failures are
  warnings, never hard errors.
- The `franmastromarino.vs-code-settings-os` extension recommended in
  `extensions.json` only merges settings inside a *workspace's* `.vscode/`
  folder — it does not touch the user directory, which is why this script
  exists.
