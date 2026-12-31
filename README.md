# bootstrap

The first setup of jdx's new machines, with
[`mise bootstrap`](https://mise.jdx.dev/bootstrap.html). It does just enough for
jdx's laptop to reach a machine over SSH. The rest is applied from the laptop.

**This lets jdx's laptop sign in to the machine you run it on.** To use the idea for your
own machines, copy the repository and change the key in `mise.mac.toml`.

## A new Mac

In Setup Assistant, create an administrator account and leave FileVault off. Then, in
Terminal:

```sh
curl -fsSL https://mise.run | sh && ~/.local/bin/mise -E mac bootstrap --prompt-vars --from 'https://github.com/jdx/bootstrap.git?ref=<commit>'
```

`<commit>` is a full commit hash that you have read. mise doesn't check who signed a
commit here, so the hash is what makes sure you run that code and no other.

`-E` picks what to do:

| Role | What it does |
| --- | --- |
| `mac` | Asks for the Mac's name, adds the laptop's SSH key, turns password login over SSH off and Remote Login on |
| `mac-ci` | `mac` and `unattended` together. Also turns on automatic login and turns the screen lock off, for a Mac that has to come back by itself after a power cut. **Anybody at the machine can then use it** |

On a new Mac mise first offers to install Git, which it needs to fetch this repository.
For `sudo` and automatic login, macOS asks for the account's password. No script here
sees it.

It is safe to run again. To see what it would do first, run
`~/.local/bin/mise -E mac bootstrap --dry-run` in a clone of this repository.

## What doesn't belong here

This repository is public: no secrets, no addresses, and nothing about what the machines
are for.
