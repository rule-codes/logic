extension Logic.Ternary.All {

    @resultBuilder
    public enum Builder<T: Logic.Ternary.`Protocol`> {

        @inlinable
        public static func buildExpression(_ expression: T) -> T {
            expression
        }

        @inlinable
        public static func buildExpression(_ expression: Bool) -> T {
            T(expression)
        }

        @inlinable
        public static func buildPartialBlock(first: T) -> T {
            first
        }

        @inlinable
        public static func buildPartialBlock(first: Void) -> T {
            .true
        }

        @inlinable
        public static func buildPartialBlock(first: Never) -> T {}

        @inlinable
        public static func buildPartialBlock(accumulated: T, next: T) -> T {

            if T.from(accumulated) == .some(false) || T.from(next) == .some(false) {
                return .false
            }
            if T.from(accumulated) == nil || T.from(next) == nil {
                return .unknown
            }
            return .true
        }

        @inlinable
        public static func buildBlock() -> T {
            .true
        }

        @inlinable
        public static func buildOptional(_ component: T?) -> T {
            component ?? .true
        }

        @inlinable
        public static func buildEither(first: T) -> T {
            first
        }

        @inlinable
        public static func buildEither(second: T) -> T {
            second
        }

        @inlinable
        public static func buildArray(_ components: [T]) -> T {
            var hasUnknown = false
            for component in components {
                if T.from(component) == .some(false) {
                    return .false
                }
                if T.from(component) == nil {
                    hasUnknown = true
                }
            }
            return hasUnknown ? .unknown : .true
        }

        @inlinable
        public static func buildLimitedAvailability(_ component: T) -> T {
            component
        }
    }
}
