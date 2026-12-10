# logic

Use this package when a condition can be true, false or not yet known, and the unknown case must carry through the computation instead of being forced to a Boolean early.

Class: atom.

## Products

- `Logic` (library)
- `Logic Ternary Builder` (library)
- `Logic Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Logic

- `Logic` (enum)
- `Logic.Ternary` (enum)
- `Logic.Ternary.Builder` (enum)
- `Logic.Ternary.Builder.All` (enum)
- `Logic.Ternary.Builder.Any` (enum)
- `Logic.Ternary.Builder.None` (enum)
- `Logic.Ternary.Protocol` (protocol)

## Laws

- `Logic.Ternary.Laws.compatibility()`
- `Logic.Ternary.Laws.conformance(_:)`
- `Logic.Ternary.Laws.evaluation(_:)`
- `Logic.Ternary.Laws.exclusion(_:)`
- `Logic.Ternary.Laws.folding(_:)`
- `Logic.Ternary.Laws.kleene(_:)`
- `Logic.Ternary.Laws.negation(_:)`
