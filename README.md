# atv

Control any Apple TV on your network from the Linux command line. `atv`
discovers Apple TVs automatically and talks to them over the Companion and
AirPlay protocols using [pyatv](https://pyatv.dev).

## Install

```sh
./install.sh
```

Creates a venv at `~/.local/share/pyatv-venv` with pyatv and symlinks `atv`
into `~/.local/bin`. On Debian/Ubuntu this needs the `python3-venv` package.

To uninstall:

```sh
./uninstall.sh            # remove the symlink and venv
./uninstall.sh --purge    # also delete pairing credentials and config
```

## Usage

```sh
atv help                          # list all commands, keys, and options
atv scan                          # list Apple TVs and pairing status
atv -d "Living Room" pair         # one-time; enter the PIN shown on the TV
atv default "Living Room"         # device used when none is named

atv                               # interactive remote (arrows, enter, backspace, h, space, +/-, q)
atv up up select                  # send buttons (append :hold for a long press)
atv home | menu | play_pause | volume_up | skip_forward ...
atv app netflix                   # launch by name, bundle id, or URL
atv apps                          # list installed apps
atv playing                       # what's playing
atv on | off | power              # power control / state
atv text "search terms"           # type into a focused text field

atv -d den home                   # target another device (name substring, IP, or id)
ATV_DEVICE=basement atv menu
```

Device selection order: `-d`, then `$ATV_DEVICE`, then the saved default, then
the only paired Apple TV if there is just one.

Credentials are stored in `~/.pyatv.conf`; the device cache and default in
`~/.config/atv/`.

pyatv's bundled `atvremote` CLI does not work on Python 3.14 (it relies on the
removed implicit event loop), which is why `atv` uses the library directly.
