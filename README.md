# Axion Gallery

Axion Gallery is the Axion build of [Proton Gallery](https://github.com/narrrl/proton-gallery): the
same photo and video gallery, which also signs in to self-hosted
[Axion](https://github.com/narrrl/axion) servers, the self-hosted server that speaks the Proton
Drive API. It installs next to Proton Gallery, with its own name, icon, session and library.

Not affiliated with Proton AG. For Proton Drive alone, install
[Proton Gallery](https://github.com/narrrl/proton-gallery) instead.

## Install

| Platform | Package |
|---|---|
| Android | `axion-gallery-v<version>.apk` from the [latest release](https://github.com/narrrl/axion-gallery/releases/latest) |
| Arch Linux | [`axion-gallery-bin`](https://aur.archlinux.org/packages/axion-gallery-bin) in the AUR: `paru -S axion-gallery-bin` |
| Other Linux | `axion-gallery-<version>-x86_64-linux.tar.gz`; start it as `axion-gallery` |

On Android, [Obtainium](https://github.com/ImranR98/Obtainium) can install and update the APK:
add `https://github.com/narrrl/axion-gallery` as an app. The APK's package is
`io.narl.protongallery.axion`, so it installs beside Proton Gallery.

Everything after installing works as in Proton Gallery; see its
[documentation](https://github.com/narrrl/proton-gallery#axion-build).

## What is in this repository

The code lives upstream, behind the `axion` cargo feature and the `axion` Android flavour. This
repository only builds and releases it:

| Path | What it is |
|---|---|
| `upstream/` | proton-gallery as a git submodule, checked out at the release it packs |
| `aur/` | The `axion-gallery-bin` AUR recipe and the scripts that update and publish it |
| `.github/workflows/follow-upstream.yml` | Releases each new proton-gallery release from here, every day |
| `.github/workflows/release.yml` | Builds the Linux tarball and the signed Android APK, releases them and publishes to the AUR |

Bugs in the app itself go to
[proton-gallery's tracker](https://github.com/narrrl/proton-gallery/issues); packaging issues go
here.

## Building

```bash
git clone --recurse-submodules https://github.com/narrrl/axion-gallery
cd axion-gallery/upstream
cargo build --release --locked -p pg-desktop --features axion   # Linux desktop
android/gradlew -p android assembleAxionDebug                    # Android
```

## Releasing

Each release packs the proton-gallery release with the same version.

This happens by itself: `.github/workflows/follow-upstream.yml` looks for a new proton-gallery release
every day, moves `upstream/` to it, tags it here and starts the release workflow. Start it by hand
to release at once. To release without it:

1. Wait for proton-gallery's `vX.Y.Z` release.
2. Move the submodule to it and commit:
   ```bash
   git -C upstream fetch --tags && git -C upstream checkout vX.Y.Z
   git commit -am "chore(release): X.Y.Z"
   ```
3. Push `main`, then tag `vX.Y.Z` and push the tag. The release workflow checks that the tag and
   `upstream/Cargo.toml` agree and that `upstream/` is at proton-gallery's tag, builds the tarball
   and the APK, creates the GitHub release with upstream's changelog section, and publishes
   `axion-gallery-bin` to the AUR.

The workflow needs the secrets `AUR_SSH_PRIVATE_KEY`, and for the APK `RELEASE_KEYSTORE_BASE64`,
`RELEASE_STORE_PASSWORD`, `RELEASE_KEY_PASSWORD` and `RELEASE_KEY_ALIAS`: proton-gallery's release
key, so installed copies of Axion Gallery update.

## License

MIT, like upstream. See [LICENSE](LICENSE).
