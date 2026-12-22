# Changelog

## Unreleased

- Enable Swift 6 concurrency checks in the sample and tests while keeping the iOS 15 deployment target.
- Let `simctl` pick the newest compatible iPhone 17 runtime so device-specific iOS images no longer break simulator setup.
- Move CI to `xcode-27` and select the newest installed iOS simulator runtime while preserving iOS 15 support.
