# logic

Use this package when a condition can be true, false or not yet known, and the unknown case must carry through the computation instead of being forced to a Boolean early.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/logic", branch: "main")`
- `.product(name: "Logic", package: "logic")`
- `.product(name: "Logic Ternary Builder", package: "logic")`
- `.product(name: "Logic Test Support", package: "logic")`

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
- `Logic.Ternary.Protocol` (protocol)

### Logic_Ternary_Builder

- `Logic.Ternary.Builder` (enum)
- `Logic.Ternary.Builder.All` (enum)
- `Logic.Ternary.Builder.Any` (enum)
- `Logic.Ternary.Builder.None` (enum)

### Logic_Test_Support

- `Logic.Ternary.Laws` (enum)

## Laws

- `Logic.Ternary.Laws.compatibility()`
- `Logic.Ternary.Laws.conformance(_:)`
- `Logic.Ternary.Laws.evaluation(_:)`
- `Logic.Ternary.Laws.exclusion(_:)`
- `Logic.Ternary.Laws.folding(_:)`
- `Logic.Ternary.Laws.kleene(_:)`
- `Logic.Ternary.Laws.negation(_:)`
