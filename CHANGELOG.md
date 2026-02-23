# Changelog

All notable changes to this module will be documented in this file.

## [v2.0.0] - 2026-02-22

### ⚠ BREAKING CHANGES

- **Renamed output `subnet_ids` to `private_subnet_ids`.**
  Consumers referencing `module.networking.subnet_ids` must update to
  `module.networking.private_subnet_ids`.

### Changed

- Subnet IDs now include `private` in the identifier to clarify network scope.

---

## [v1.0.0] - 2026-02-22

### Added

- Initial release of the networking module.
- Outputs: `vnet_id` (string), `subnet_ids` (list(string)).
- Variables: `environment`, `address_space`, `subnet_count`.
- No real Azure credentials required — uses locals for simulated output.
