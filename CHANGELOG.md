# Changelog

## [1.0.3](https://github.com/igorbasko01/orbitals/compare/v1.0.2...v1.0.3) (2026-05-26)


### Bug Fixes

* **workflow:** use robust python3 based decoder for base64 keystore to handle all spacing, newlines, and escaping edge cases ([#11](https://github.com/igorbasko01/orbitals/issues/11)) ([8af236f](https://github.com/igorbasko01/orbitals/commit/8af236febb23f1f27bae1134498f2c5ec145be06))

## [1.0.2](https://github.com/igorbasko01/orbitals/compare/v1.0.1...v1.0.2) (2026-05-26)


### Bug Fixes

* **workflow:** ignore garbage/newlines when decoding base64 keystore to prevent base64 input errors ([#9](https://github.com/igorbasko01/orbitals/issues/9)) ([69c0b19](https://github.com/igorbasko01/orbitals/commit/69c0b19a6c7911ff8276f1564ea21e0ffd2c7959))

## [1.0.1](https://github.com/igorbasko01/orbitals/compare/v1.0.0...v1.0.1) (2026-05-26)


### Bug Fixes

* **workflow:** define HAS_KEYSTORE at job level to resolve unrecognized secrets context in step conditional ([#7](https://github.com/igorbasko01/orbitals/issues/7)) ([39c7450](https://github.com/igorbasko01/orbitals/commit/39c745091f6f5e7596341333203a4f12b9b52867))

## 1.0.0 (2026-05-26)


### Features

* dynamic type-safe HUD navigation system ([#1](https://github.com/igorbasko01/orbitals/issues/1)) ([eaf0962](https://github.com/igorbasko01/orbitals/commit/eaf09625e5eba525ebc745c1249465ac38499b82))
* implement reactive zoom controls and 1:1 structured game layout ([a8ade30](https://github.com/igorbasko01/orbitals/commit/a8ade30ce2167f9cbbf9216d89e6cb5711fad4e6))


### Bug Fixes

* **workflow:** add fallback to GITHUB_TOKEN for release-please to prevent token input errors ([#4](https://github.com/igorbasko01/orbitals/issues/4)) ([8c43173](https://github.com/igorbasko01/orbitals/commit/8c43173fd281b4bf97f27576b66f04daeb01e71b))
