# dotpath-profile

PATH setup for local bin directories. `.profile` adds directories that exist, skips duplicates, and leaves PATH alone when nothing changes.

## Quick start

```sh
cp .profile ~/.profile
mkdir -p ~/.local/bin
. ~/.profile
```

Use the doctor when a shell cannot find a local tool:

```sh
bin/path-doctor --config config/path.yaml
```

## Flags

| Flag | Default | Meaning |
| --- | --- | --- |
| `--config PATH` | `config/path.yaml` | YAML file with a `dirs` list |
| `--json` | off | Print one JSON object per directory |
| `--strict` | off | Exit 1 when a configured directory is missing |
| `--help` | off | Print usage and exit 0 |

Environment:

| Name | Meaning |
| --- | --- |
| `PATH_CONFIG` | Default config path when `--config` is omitted |
| `HOME` | Expanded in `$HOME/...` entries |

Exit codes:

| Code | Meaning |
| --- | --- |
| `0` | All configured directories exist |
| `1` | Missing directory with `--strict` |
| `2` | Bad arguments or unreadable config |

## Config

`config/path.yaml` is intentionally small:

```yaml
dirs:
  - $HOME/.local/bin
  - $HOME/bin
  - /usr/local/bin
```

## Sample output

```text
$ bin/path-doctor --config config/path.yaml
ok      /home/me/.local/bin
ok      /home/me/bin
missing /usr/local/bin
```

```text
$ bin/path-doctor --json --strict
{"dir":"/home/me/.local/bin","exists":true,"on_path":true}
{"dir":"/usr/local/bin","exists":false,"on_path":false}
```

## Tests

```sh
bash -n .profile bin/path-doctor tests/check.sh
shellcheck -S error bin/path-doctor tests/check.sh
tests/check.sh
```
