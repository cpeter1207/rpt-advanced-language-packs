# RPT Advanced language packs

Each directory under `locales/` owns one independently versioned Debian package. Its changelog provides the Debian version. Its Fluent catalog, installation paths, package name and native acceptance tests come from the corresponding original repository.

A change to one locale runs that locale's package checks on Debian 13 AMD64 and ARM64. A shared change selects every locale.

After the native checks pass and the pull request merges, a tag such as `de/v1.0.1` publishes only the German package, its matching source, checksums, and release manifest. The signed APT archive accepts that locale independently.
