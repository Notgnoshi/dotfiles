---
name: notify
description: Use when the user asks to be notified, alerted, or pinged when something finishes or happens, or when project instructions say to send an alert.
---

# notify

`notify` is a script on PATH, from the user's dotfiles, that posts a Markdown alert to their phone.
Use it in place of the built-in push notification. Refer to `notify --help` for exact usage.

## Sending an arbitrary alert

```sh
notify send --title 'nightly build' --priority high 'build failed'
some-command | notify send --title 'disk report'
```

The body is Markdown, taken from the arguments or from stdin.

## Wrapping a command

```sh
notify watch cargo build --release
notify watch --output stdout pytest -x
```

`notify watch` runs a command, then posts its exit status, its elapsed time, and the tail of its
output. Use it for a long command that you start yourself.

## Watching a process that is already running

`notify watch` cannot attach to a running process. Doing so with a generic script is challenging,
but with specific knowledge of the process being monitored, it could work better to build a custom
monitor and then send an alert with `notify send`.

The user almost always works in tmux.

* Find the pane with `tmux list-panes -a -F '#{pane_id} #{pane_pid} #{pane_current_command}'`
* Read the tail end of its output with `tmux capture-pane -p -J -t PANE_ID -S -50`
* If the process writes a log file, read that instead
