# Nokia'z repozity

slop slop slop sahur tweaks down below (vibecoded shii ✌️)

Source URL: **https://nokia-guy123.github.io/repo/**

Add that URL in Sileo or Zebra. The repository currently includes VizbleTouch 1.1.2
for rootless arm64e devices running iPadOS 16.1 or later.

VizbleTouch is based on [ShowMyTouches by Dan (@dayanch96)](https://github.com/dayanch96/ShowMyTouches).
See the package details page for compatibility, credits and current test status.

To add or update a package, copy its `.deb` into `debs/`, then run
`sh scripts/build-repo.sh` and commit the package plus generated `Packages`,
`Packages.gz` and `Release` files. Use a new package version for future releases.

GitHub Pages publishes the root of the `main` branch. `.nojekyll` keeps the
APT indexes and package downloads available as plain files.

PwnedIsland 0.2.35 supports arm64 and arm64e, with native Dynamic Island activation and Settings controls for
rootless iPads on iPadOS 16 and 17. Its standalone activation and disabled startup
pass startup checks; core Island behavior has been user-tested. See its depiction for
compatibility, features and test status.
