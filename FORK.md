# cloud-in-a-bottle fork of signal-cli

[signal-cli](https://github.com/AsamK/signal-cli) with the few changes
[bottled-signal-client](https://github.com/cloud-in-a-bottle/bottled-signal-client) needs, kept small so they can be
rebased onto each upstream release (and offered upstream).

## Changes

- **Link and sync, receiving side.** A device linked by signal-cli advertises link-and-sync support (capability
  `backup5`), so the primary device offers to transfer its message history, and the JSON-RPC `finishLink` returns the
  `ephemeralBackupKey` the primary sent for decrypting the transfer archive. signal-cli doesn't fetch or import the
  archive; the caller does (`GET /v1/devices/transfer_archive`, authenticated as the new device).
- **Linux aarch64.** A native binary for 64-bit ARM is built and released too. Signal doesn't publish libsignal's
  library for it, so it's built from their source.
- **CI.** Builds only the Java 25 archive and native binary; a tag like `v0.14.11-bottled.1` (upstream's version, then
  the fork's patch number) publishes them as a release, with `SHA256SUMS`. Upstream's container images and the Rust
  client aren't built.

## Updating to a new upstream release

```bash
git fetch upstream --tags
git checkout -b bottled-<version> v<version>
git cherry-pick <the fork's commits>   # from the previous bottled branch
# if libsignal-version changed, update LIBSIGNAL_COMMIT in reproducible-builds/libsignal.Containerfile
git tag v<version>-bottled.1 && git push origin bottled-<version> v<version>-bottled.1
```
