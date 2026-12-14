# Axion Gallery

The photo gallery for [Axion](https://github.com/narrrl/axion), the self-hosted server that speaks
the Proton Drive API. It is the Axion build of [Proton Gallery](https://github.com/narrrl/proton-gallery)
(the `axion` cargo feature and Android flavour), released from here so Proton Gallery's releases
carry only Proton apps.

Not affiliated with Proton AG. For Proton Drive photos, use
[Proton Gallery](https://github.com/narrrl/proton-gallery).

## Status

Moving here from proton-gallery's releases: the Axion APK, the `axion-gallery` Linux tarball and the
`axion-gallery-bin` AUR package. Until the first release here, they are on
[proton-gallery's releases](https://github.com/narrrl/proton-gallery/releases).

## How it works

The code lives upstream, behind the `axion` feature. This repository pins proton-gallery as a
submodule, builds the Axion build with Axion's name and icon, and releases it. See
[axion-drive-linux](https://github.com/narrrl/axion-drive-linux) for the same setup.

## License

MIT, like upstream. See [LICENSE](LICENSE).
