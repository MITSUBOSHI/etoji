# Changelog

## Unreleased

### Changed

- Update JSON to 3.3.2 or later within 3.x, and refresh Rake, RSpec, RBS, and Steep.
- Use Bundler 4.1.4 and current GitHub Actions releases in CI.

## 0.4.0

### Added

- `geto_details` returns the year, heavenly stem, earthly branch, combined
  spelling, Japanese kun reading, and emoji. Optional neighbors include their
  years and are returned in chronological order.
- `find_years` searches an inclusive year interval by earthly branch or
  sexagenary pair.

### Changed

- Requires Ruby 3.3 or later, with CI coverage through Ruby 4.1.
