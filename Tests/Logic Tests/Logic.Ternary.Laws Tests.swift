import Logic
import Logic_Test_Support
import Testing

enum Verdict: Logic.Ternary.`Protocol` {
    case yes
    case no
    case open

    static var `true`: Self { .yes }

    static var `false`: Self { .no }

    static var unknown: Self { .open }

    static func from(_ value: Self) -> Bool? {
        switch value {
        case .yes: true
        case .no: false
        case .open: nil
        }
    }

    init(_ bool: Bool) {
        self = bool ? .yes : .no
    }

    init(_ bool: Bool?) {
        switch bool {
        case true: self = .yes
        case false: self = .no
        case nil: self = .open
        }
    }
}

enum `Logic.Ternary.Laws Tests` {}

extension `Logic.Ternary.Laws Tests` {
    @Suite
    struct `Optional Booleans and a conforming enum satisfy every law of Logic` {

        @Test
        func `A conforming type maps its three values to true false and unknown`() {
            #expect(Logic.Ternary.Laws.conformance(Bool?.self))
            #expect(Logic.Ternary.Laws.conformance(Verdict.self))
        }

        @Test
        func `Conjunction disjunction NAND NOR and implication follow Strong Kleene`() {
            #expect(Logic.Ternary.Laws.kleene(Bool?.self))
            #expect(Logic.Ternary.Laws.kleene(Verdict.self))
        }

        @Test
        func `Exclusive disjunction and equivalence give unknown for an unknown operand`() {
            #expect(Logic.Ternary.Laws.exclusion(Bool?.self))
            #expect(Logic.Ternary.Laws.exclusion(Verdict.self))
        }

        @Test
        func `Negation swaps known values and De Morgan holds over three values`() {
            #expect(Logic.Ternary.Laws.negation(Bool?.self))
            #expect(Logic.Ternary.Laws.negation(Verdict.self))
        }

        @Test
        func `A deciding left operand skips the right operand and unknown never decides`() {
            #expect(Logic.Ternary.Laws.evaluation(Bool?.self))
            #expect(Logic.Ternary.Laws.evaluation(Verdict.self))
        }

        @Test
        func `Builders evaluate every expression and fold with their identity`() {
            #expect(Logic.Ternary.Laws.folding(Bool?.self))
            #expect(Logic.Ternary.Laws.folding(Verdict.self))
        }

        @Test
        func `Equality inequality and coalescing keep their standard library meaning`() {
            #expect(Logic.Ternary.Laws.compatibility())
        }
    }
}

extension `Logic.Ternary.Laws Tests`.`Optional Booleans and a conforming enum satisfy every law of Logic` {
    @Suite struct `No law unit cases are defined` {}

    @Suite struct `No law boundary cases are defined` {}

    @Suite struct `No law integration cases are defined` {}
}
