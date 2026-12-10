public import Logic
public import Logic_Ternary_Builder

extension Logic.Ternary {

    @frozen
    public enum Laws {}
}

extension Logic.Ternary.Laws {

    @usableFromInline
    static var values: [Bool?] { [true, false, nil] }

    @usableFromInline
    static func pairs() -> [(Bool?, Bool?)] {
        values.flatMap { lhs in values.map { rhs in (lhs, rhs) } }
    }

    @usableFromInline
    enum Operation: CaseIterable {
        case and
        case or
        case nand
        case nor
        case implies
    }
}

extension Logic.Ternary.Laws.Operation {

    @usableFromInline
    var decider: Bool {
        switch self {
        case .and, .nand, .implies: false
        case .or, .nor: true
        }
    }

    @usableFromInline
    func table(_ lhs: Bool?, _ rhs: Bool?) -> Bool? {
        switch self {
        case .and:
            if lhs == false || rhs == false { return false }
            return lhs == nil || rhs == nil ? nil : true

        case .or:
            if lhs == true || rhs == true { return true }
            return lhs == nil || rhs == nil ? nil : false

        case .nand:
            if lhs == false || rhs == false { return true }
            return lhs == nil || rhs == nil ? nil : false

        case .nor:
            if lhs == true || rhs == true { return false }
            return lhs == nil || rhs == nil ? nil : true

        case .implies:
            if lhs == false || rhs == true { return true }
            return lhs == nil || rhs == nil ? nil : false
        }
    }

    @usableFromInline
    func function<T: Logic.Ternary.`Protocol`>(_ lhs: T, _ rhs: () -> T) -> T {
        switch self {
        case .and: Logic.Ternary.and(lhs, rhs())
        case .or: Logic.Ternary.or(lhs, rhs())
        case .nand: Logic.Ternary.nand(lhs, rhs())
        case .nor: Logic.Ternary.nor(lhs, rhs())
        case .implies: Logic.Ternary.implies(lhs, rhs())
        }
    }

    @usableFromInline
    func `operator`<T: Logic.Ternary.`Protocol`>(_ lhs: T, _ rhs: () -> T) -> T {
        switch self {
        case .and: lhs && rhs()
        case .or: lhs || rhs()
        case .nand: lhs !&& rhs()
        case .nor: lhs !|| rhs()
        case .implies: Logic.Ternary.implies(lhs, rhs())
        }
    }
}

extension Logic.Ternary.Laws {

    @inlinable
    public static func conformance<T: Logic.Ternary.`Protocol`>(_ type: T.Type) -> Bool {
        let constants =
            T.from(.true) == true
            && T.from(.false) == false
            && T.from(.unknown) == nil
        let inverse = values.allSatisfy { value in
            T.from(T(value)) == value && Bool?(T(value)) == value
        }
        let known = [true, false].allSatisfy { value in
            T.from(T(value)) == .some(value)
        }
        return constants && inverse && known
    }

    @inlinable
    public static func kleene<T: Logic.Ternary.`Protocol`>(_ type: T.Type) -> Bool {
        pairs().allSatisfy { lhs, rhs in
            Operation.allCases.allSatisfy { operation in
                let expected = operation.table(lhs, rhs)
                return T.from(operation.function(T(lhs), { T(rhs) })) == expected
                    && T.from(operation.`operator`(T(lhs), { T(rhs) })) == expected
            }
        }
    }

    @inlinable
    public static func exclusion<T: Logic.Ternary.`Protocol`>(_ type: T.Type) -> Bool {
        pairs().allSatisfy { lhs, rhs in
            let unknown = lhs == nil || rhs == nil
            let different: Bool? = unknown ? nil : lhs != rhs
            let same: Bool? = unknown ? nil : lhs == rhs
            return T.from(Logic.Ternary.xor(T(lhs), T(rhs))) == different
                && T.from(T(lhs) ^ T(rhs)) == different
                && T.from(Logic.Ternary.xnor(T(lhs), T(rhs))) == same
                && T.from(T(lhs) !^ T(rhs)) == same
                && T.from(Logic.Ternary.iff(T(lhs), T(rhs))) == same
        }
    }

    @inlinable
    public static func negation<T: Logic.Ternary.`Protocol`>(_ type: T.Type) -> Bool {
        let swaps = values.allSatisfy { value in
            let expected = value.map { !$0 }
            return T.from(Logic.Ternary.not(T(value))) == expected
                && T.from(!T(value)) == expected
        }
        let morgan = pairs().allSatisfy { lhs, rhs in
            let a = T(lhs)
            let b = T(rhs)
            return T.from(!(a && b)) == T.from(!a || !b)
                && T.from(!(a || b)) == T.from(!a && !b)
        }
        return swaps && morgan
    }

    @inlinable
    public static func evaluation<T: Logic.Ternary.`Protocol`>(_ type: T.Type) -> Bool {
        Operation.allCases.allSatisfy { operation in
            values.allSatisfy { lhs in
                let decides = lhs == .some(operation.decider)
                var evaluated = 0
                let rhs = {
                    evaluated += 1
                    return T.unknown
                }
                _ = operation.function(T(lhs), rhs)
                _ = operation.`operator`(T(lhs), rhs)
                return evaluated == (decides ? 0 : 2)
            }
        }
    }

    @inlinable
    public static func folding<T: Logic.Ternary.`Protocol`>(_ type: T.Type) -> Bool {
        let identities =
            T.from(Logic.Ternary.all { () -> T in }) == true
            && T.from(Logic.Ternary.any { () -> T in }) == false
            && T.from(Logic.Ternary.none { () -> T in }) == true
        let folds = pairs().allSatisfy { lhs, rhs in
            values.allSatisfy { third in
                let block = [lhs, rhs, third]
                let conjunction = block.reduce(true as Bool?) { Operation.and.table($0, $1) }
                let disjunction = block.reduce(false as Bool?) { Operation.or.table($0, $1) }
                let negated = disjunction.map { !$0 }
                var evaluated = 0
                func mark(_ value: Bool?) -> T {
                    evaluated += 1
                    return T(value)
                }
                let all = Logic.Ternary.all {
                    mark(lhs)
                    mark(rhs)
                    mark(third)
                }
                let any = Logic.Ternary.any {
                    mark(lhs)
                    mark(rhs)
                    mark(third)
                }
                let none = Logic.Ternary.none {
                    mark(lhs)
                    mark(rhs)
                    mark(third)
                }
                return T.from(all) == conjunction
                    && T.from(any) == disjunction
                    && T.from(none) == negated
                    && evaluated == 9
                    && controlFlow(T.self, block, conjunction, disjunction, negated)
            }
        }
        return identities && folds
    }

    @usableFromInline
    static func controlFlow<T: Logic.Ternary.`Protocol`>(
        _ type: T.Type,
        _ block: [Bool?],
        _ conjunction: Bool?,
        _ disjunction: Bool?,
        _ negated: Bool?
    ) -> Bool {
        let taken = true
        let skipped = false
        let all = Logic.Ternary.all {
            for value in block { T(value) }
            if skipped { T.false }
            if taken { T.true } else { T.false }
            if !taken { T.false } else { T.true }
            if #available(macOS 27, iOS 27, tvOS 27, watchOS 27, visionOS 27, *) { T.true }
            true
        }
        let any = Logic.Ternary.any {
            for value in block { T(value) }
            if skipped { T.true }
            if taken { T.false } else { T.true }
            if !taken { T.true } else { T.false }
            if #available(macOS 27, iOS 27, tvOS 27, watchOS 27, visionOS 27, *) { T.false }
            false
        }
        let none = Logic.Ternary.none {
            for value in block { T(value) }
            if skipped { T.true }
            if taken { T.false } else { T.true }
            if !taken { T.true } else { T.false }
            if #available(macOS 27, iOS 27, tvOS 27, watchOS 27, visionOS 27, *) { T.false }
            false
        }
        return T.from(all) == conjunction
            && T.from(any) == disjunction
            && T.from(none) == negated
    }

    @inlinable
    public static func compatibility() -> Bool {
        values.allSatisfy { lhs in
            [true, false].allSatisfy { rhs in
                let fallback: Bool = if case .some(let value) = lhs { value } else { rhs }
                return (lhs == rhs) == (lhs == Optional(rhs))
                    && (lhs != rhs) == (lhs != Optional(rhs))
                    && (lhs ?? rhs) == fallback
            }
        }
    }
}
