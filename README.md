# Sylin Homebrew Tap

Homebrew formulae for [Sylin](https://github.com/sylin-org) tools.

## Ghostlight

Governed browser automation over your own authenticated Chromium session, for AI agents
(any MCP client, your real logged-in browser, capability grants + audit when you want them).

```sh
brew install sylin-org/tap/ghostlight
ghostlight install   # connect the browser side (idempotent)
```

Docs and the full walkthrough: https://sylin-org.github.io/ghostlight/

## Suzu

A tiny bell for your machines: a small service that turns software events into
light and one soft ring, on companion displays you adopt from a shelf of
spare boards. Self-contained binary, installs itself as a service.

```sh
brew install sylin-org/tap/suzu
suzu scan        # who is plugged in?
sudo suzu install   # deploy the service, then open http://127.0.0.1:7899
```

Linux x86_64 today (Homebrew needs glibc, so the formula rides the gnu
archive); the macOS tier is planned. Docs: https://github.com/sylin-org/suzu
