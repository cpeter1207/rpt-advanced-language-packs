# RPT Advanced language packs

Each directory under `locales/` owns one independently versioned Debian package. Its changelog provides the Debian version. Its Fluent catalog, installation paths, package name and native acceptance tests come from the corresponding original repository.

A change to one locale runs that locale's package checks on Debian 13 AMD64 and ARM64. A shared change selects every locale. Historical release tags are preserved under `import/<locale>/`.

Until archive intake and release promotion have passed for a locale, its existing repository remains the release publisher.
