# My Proton VPN

A personal fork of [iamfitsum/omarchy-proton-vpn](https://github.com/iamfitsum/omarchy-proton-vpn),
an Omarchy bar widget for the official `protonvpn` CLI. It has a map,
a country and city picker, Kill Switch, NetShield, Always On, split tunneling,
port forwarding, and a traffic graph. Your password and 2FA code go to
Proton's own TTY prompt, so the plugin never sees them.

## What this fork changes

- **Right-click opens the panel.** Upstream, right-click connects to the
  fastest server or disconnects, so one stray click could drop the tunnel.
  Here, left-click and right-click both open the panel, and middle-click
  still refreshes.
- **Shield icon in the bar.** The bar shows a shield instead of the Proton mark.
  It turns green with a soft glow while NetworkManager reports the Proton
  tunnel is up. When the tunnel is down, or a connect has only been
  requested, the shield is dim.
- **No "Change server" row.** It did the same thing as Quick connect >
  Random, so the panel now uses Random for both plans.
- **Desktop app check stays current.** The warning about `proton-vpn-gtk-app`
  is checked again on every refresh, so it goes away once the app is
  uninstalled.
- **Its own plugin id**, `athesias.proton-vpn` (named "My Proton VPN"), so
  `omarchy plugin update` for upstream never overwrites it.

Everything else follows upstream 1.1.0.

## Install

```bash
omarchy plugin add https://github.com/Athesias/omarchy-proton-vpn.git --enable
```

That clones this repo into `~/.config/omarchy/plugins/athesias.proton-vpn`,
validates the manifest and puts the widget on the bar. Click the shield to
open the panel. If `proton-vpn-cli` is missing, the panel installs it, then
walks you through sign-in.

To place it next to the network icon:

```bash
omarchy bar move athesias.proton-vpn --after omarchy.network
```

You need Omarchy Quattro. A free Proton account works. Plus adds country
targeting, P2P, Secure Core, Tor, NetShield ads and trackers, and port
forwarding.

**Don't install this alongside the upstream plugin.** Both read the same state
directory, `~/.local/state/iamfitsum-proton-vpn/`, so you can switch between
them without losing recents or Always On. If both are enabled, two services
will poll and auto-connect at the same time. Remove
`io.github.iamfitsum.omarchy-proton-vpn` first.

## Update

```bash
omarchy plugin update athesias.proton-vpn
```

This fast-forwards to the latest commit here. To pull in upstream changes
yourself, run this from the plugin folder:

```bash
git remote add upstream https://github.com/iamfitsum/omarchy-proton-vpn.git
git fetch upstream && git merge upstream/main
omarchy restart shell
```

Hot reload doesn't always pick up changes to `Panel.qml`, so restart the
shell after editing it.

## Remove

```bash
omarchy plugin remove athesias.proton-vpn
```

This doesn't uninstall the CLI, sign you out or touch the keyring. Proton may
write raw newlines back into `~/.local/share/keyrings/Default_keyring.keyring`.
If gnome-keyring then says the file is unrecognized, sign in once from the
panel (or run `python3 sanitize_keyring.py --persist` from a checkout) before
you reboot.

```bash
protonvpn disconnect
protonvpn signout
omarchy pkg drop proton-vpn-cli
```

## Use

| Action | Effect |
|---|---|
| Left-click | Open the panel |
| Right-click | Open the panel |
| Middle-click | Refresh |

| Bar icon | Meaning |
|---|---|
| Green glowing shield | Proton tunnel is up |
| Dim shield | Disconnected, or still connecting |

**Free plan:** Fastest and Random. The CLI won't accept a server name or
`--random` on the free plan, so Random hops through Proton's session API,
the same way the desktop app does.

**Plus:** pick a country, then a city. P2P, Secure Core and Tor servers,
NetShield ads and trackers, and port forwarding on a P2P server.

The map works offline from Natural Earth outlines and Proton's local server
cache. It doesn't look up your location.

Don't install `proton-vpn-gtk-app` as well. The CLI and the desktop app refuse
to run together, and the panel warns you while the app is installed.

## Settings

In the Omarchy widget settings you can set how often nmcli checks the link and
turn desktop notifications on or off. The bar icon follows NetworkManager.
`protonvpn status` runs only while the panel is open, after an action, and
when the tunnel goes up or down, never on a background timer, because
gnome-keyring 50 aborts if that command is polled continuously.

## Session

Sign in once from the panel. The plugin fixes how Proton writes its entry in
the gnome-keyring file so the session survives a reboot until you sign out.
Proton's daemon sometimes writes raw newlines back. While you're signed in,
or while the account check has timed out, the plugin fixes the file again
about once a minute.

## Layout

```
manifest.json        plugin contract (id: athesias.proton-vpn)
Panel.qml            bar widget and panel
Service.qml          host service: one CLI / nmcli / Always On instance per shell
ShieldIcon.qml       bar shield (fork)
ProtonIcon.qml       Proton mark in the panel header
WorldMap.qml         offline city map
Traffic.qml          tunnel sparkline
servers.py           cities from ~/.cache/Proton/VPN/serverlist.json
plan.py              plan tier from the CLI API core (`protonvpn info` has no Plan line)
change.py            Random / named reconnect via the session API
apps.py              split-tunnel app picker
port.py              NAT-PMP renew on 10.2.0.1
sanitize_keyring.py  keep Proton signed in across reboot
```

Run the tests and validate the plugin:

```bash
python3 -m unittest discover -s tests -v
omarchy plugin validate .
```

## Credits

The original plugin is [omarchy-proton-vpn](https://github.com/iamfitsum/omarchy-proton-vpn)
by Iamfitsum (MIT). Its panel, map, protections and CLI glue were adapted
from [OmaProton VPN](https://github.com/grichard99/omaproton-vpn) (MIT).
World outline: [Natural Earth](https://www.naturalearthdata.com/) (public
domain). Proton mark: [Simple Icons](https://simpleicons.org) (CC0). Shield
icon path: [Material Design Icons](https://pictogrammers.com/library/mdi/)
(Apache 2.0). Not affiliated with Proton AG.

See [SECURITY.md](SECURITY.md) for what the plugin reads, writes and runs.

## License

[MIT](LICENSE)
