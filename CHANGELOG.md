## 0.3.3

- Support Flutter 3.50.2 / Dart 3.14.2.

## 0.3.2

- Support Flutter 3.47.9 / Dart 3.13.7.

## 0.3.1

- Keep all registered aspects reachable before multi-entry and resident
  compilation starts, preventing silent `@Execute` / `@Inject` misses.
- Keep Flutter dependency resolution from dirtying publish dry-run checkouts.

## 0.3.0

- Support Flutter 3.47.2 / Dart 3.13.2.

## 0.2.0

- Support Flutter 3.44.1.

## 0.1.0

- Initial AOPD release.
- Introduces the `aopd` package identity and `package:aopd/aopd.dart` entrypoint.
- Adds app-local frontend server snapshot generation for AOPD compiler transforms.
- Keeps AOP logic outside `compiler/pkg/*`, which remains an upstream SDK mirror.
- Supports AspectD-style `Call`, `Execute`, `Inject`, `Add`, and `FieldGet` transforms.
- Supports Flutter 3.35.7.
