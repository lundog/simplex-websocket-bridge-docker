# Security Policy

This policy covers simplex-websocket-bridge: the files in this repository (`Dockerfile`,
`entrypoint.sh`, the compose file and the Makefile) and the image built from them, published as
[`lundog/simplex-websocket-bridge`](https://hub.docker.com/r/lundog/simplex-websocket-bridge). The
image bundles simplex-chat and websocat unmodified from their upstream releases. A vulnerability in
SimpleX Chat itself belongs with the SimpleX Chat project; follow
[its security policy](https://github.com/simplex-chat/simplex-chat/blob/master/docs/SECURITY.md). A
vulnerability in websocat belongs with [websocat](https://github.com/vi/websocat), and one in the
Ubuntu base image with Ubuntu. The SimpleX Websocket Bridge StartOS package, which runs this image,
has
[its own policy](https://github.com/Start9-Community/simplex-websocket-bridge-startos/blob/master/SECURITY.md)
with the same contacts as below.

## Reporting a vulnerability

Report privately, never in a public issue, pull request or discussion. Any of these reaches the
maintainer:

- GitHub: private vulnerability reporting,
  <https://github.com/lundog/simplex-websocket-bridge-docker/security/advisories/new>
- Email: security@lundog.com
  - OpenPGP: `89BF F0EA 0FBC CC24 DBF6 1562 E893 5512 E68D AA5A`, from
    <https://mail-api.proton.me/pks/lookup?op=get&search=security@lundog.com>
- Nostr: a direct message to `npub1lund0g20kk4jdvhe3eljfpj85tz3r4ksgxssap685reuxv3dt4gsfh76mv`.
  A private direct message (NIP-17) is preferred; an older NIP-04 message is read too.

Include:

- The image tag, such as `7.1.5`, or the commit you built from.
- What an attacker gains, and what access they need to start: network access to the WebSocket
  port, a SimpleX contact that can message the bot's profile or send it a file, or write access to
  the outbound directory that consumers share. The WebSocket has no authentication by design (see
  the README), so a report that relies only on reaching it needs to show more than that.
- Steps to reproduce, ideally from a fresh container.
- Whether you want credit, and the name to use.

## What to expect

- An acknowledgment within 72 hours.
- A fix published as a new image tag, such as `7.1.5-1`. Fixes are made to the latest image only.
- Time to fix before anything is published: please do not disclose a report until the fix has been
  released.
