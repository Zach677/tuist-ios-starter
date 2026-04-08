# Repository Guidelines

## Project Scope

This repository is a public Tuist starter template for a pure iOS app built with `SwiftUI` and `Tuist`.

- Prefer modern Apple APIs and platform conventions for `iOS 26.0+`.
- Keep the starter iPhone-first unless the generated project explicitly broadens scope later.
- Treat this repository as template infrastructure, not as a product app.

## Template Rules

- Placeholder values such as `__PROJECT_NAME__`, `__BUNDLE_ID__`, and `__FULL_HANDLE__` are intentional.
- Keep the starter generic and reusable. Do not add project-specific product copy or business logic.
- If you change a script, make sure the Codex actions and `README.md` still describe the same command flow.

## Tuist Workflow

- Use Tuist as the source of truth for project generation.
- Prefer these commands after the template is materialized:
  - `mise run run-ios-sim`
  - `mise run build-ios-sim`
  - `mise run test-ios`
  - `mise run warm-external-cache`
  - `mise run share-ios-preview`
- The scripted workflow scopes Tuist's cache home into `.cache/tuist`, ensures Tuist's Xcode cache daemon is configured for the repo `fullHandle`, warms external binary cache with the `only-external` profile, and regenerates when manifests or dependency inputs change.
- Use `mise exec -- tuist generate --configuration Debug --cache-profile only-external --no-open __PROJECT_NAME__ __TEST_SCHEME__ __PROJECT_NAME__Domain` for manual regeneration.

## Coding Style

- Use 4-space indentation.
- Prefer clear `UpperCamelCase` type names and focused SwiftUI views.
- Keep starter source and tests intentionally small and easy to replace.
