#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Logic
    import Logic_Ternary_Builder
    import Testing

    extension Allocations {
        static let ternaryTrue: Bool? = true
        static let ternaryFalse: Bool? = false
        static let ternaryUnknown: Bool? = nil
        static let ternaryAbsent: Bool?? = nil
        static let ternaryFlag: Bool = true
        static let ternaryComponents: [Bool?] = [true, nil, false]

        @Test
        func `Logic.Ternary.Builder.All.buildExpression(_: T)`() {
            Self.record("Logic.Ternary.Builder.All.buildExpression(_: T)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildExpression(Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildExpression(_: Bool)`() {
            Self.record("Logic.Ternary.Builder.All.buildExpression(_: Bool)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildExpression(Self.ternaryFlag))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildPartialBlock(first:)`() {
            Self.record("Logic.Ternary.Builder.All.buildPartialBlock(first:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildPartialBlock(first: Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildPartialBlock(accumulated:next:)`() {
            Self.record("Logic.Ternary.Builder.All.buildPartialBlock(accumulated:next:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildPartialBlock(accumulated: Self.ternaryTrue, next: Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildBlock()`() {
            Self.record("Logic.Ternary.Builder.All.buildBlock()", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildBlock())
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildOptional(_:)`() {
            Self.record("Logic.Ternary.Builder.All.buildOptional(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildOptional(Self.ternaryAbsent))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildEither(first:)`() {
            Self.record("Logic.Ternary.Builder.All.buildEither(first:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildEither(first: Self.ternaryTrue))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildEither(second:)`() {
            Self.record("Logic.Ternary.Builder.All.buildEither(second:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildEither(second: Self.ternaryFalse))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildArray(_:)`() {
            Self.record("Logic.Ternary.Builder.All.buildArray(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildArray(Self.ternaryComponents))
            }
        }

        @Test
        func `Logic.Ternary.Builder.All.buildLimitedAvailability(_:)`() {
            Self.record("Logic.Ternary.Builder.All.buildLimitedAvailability(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.All.buildLimitedAvailability(Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildExpression(_: T)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildExpression(_: T)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildExpression(Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildExpression(_: Bool)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildExpression(_: Bool)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildExpression(Self.ternaryFlag))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildPartialBlock(first:)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildPartialBlock(first:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildPartialBlock(first: Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildPartialBlock(accumulated:next:)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildPartialBlock(accumulated:next:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildPartialBlock(accumulated: Self.ternaryTrue, next: Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildBlock()`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildBlock()", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildBlock())
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildOptional(_:)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildOptional(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildOptional(Self.ternaryAbsent))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildEither(first:)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildEither(first:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildEither(first: Self.ternaryTrue))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildEither(second:)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildEither(second:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildEither(second: Self.ternaryFalse))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildArray(_:)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildArray(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildArray(Self.ternaryComponents))
            }
        }

        @Test
        func `Logic.Ternary.Builder.Any.buildLimitedAvailability(_:)`() {
            Self.record("Logic.Ternary.Builder.`Any`.buildLimitedAvailability(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.`Any`.buildLimitedAvailability(Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildExpression(_: T)`() {
            Self.record("Logic.Ternary.Builder.None.buildExpression(_: T)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildExpression(Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildExpression(_: Bool)`() {
            Self.record("Logic.Ternary.Builder.None.buildExpression(_: Bool)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildExpression(Self.ternaryFlag))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildPartialBlock(first:)`() {
            Self.record("Logic.Ternary.Builder.None.buildPartialBlock(first:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildPartialBlock(first: Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildPartialBlock(accumulated:next:)`() {
            Self.record("Logic.Ternary.Builder.None.buildPartialBlock(accumulated:next:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildPartialBlock(accumulated: Self.ternaryTrue, next: Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildBlock()`() {
            Self.record("Logic.Ternary.Builder.None.buildBlock()", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildBlock())
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildOptional(_:)`() {
            Self.record("Logic.Ternary.Builder.None.buildOptional(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildOptional(Self.ternaryAbsent))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildEither(first:)`() {
            Self.record("Logic.Ternary.Builder.None.buildEither(first:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildEither(first: Self.ternaryTrue))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildEither(second:)`() {
            Self.record("Logic.Ternary.Builder.None.buildEither(second:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildEither(second: Self.ternaryFalse))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildArray(_:)`() {
            Self.record("Logic.Ternary.Builder.None.buildArray(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildArray(Self.ternaryComponents))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildLimitedAvailability(_:)`() {
            Self.record("Logic.Ternary.Builder.None.buildLimitedAvailability(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildLimitedAvailability(Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.Builder.None.buildFinalResult(_:)`() {
            Self.record("Logic.Ternary.Builder.None.buildFinalResult(_:)", expected: 0) {
                Benchmark.consume(Logic.Ternary.Builder<Bool?>.None.buildFinalResult(Self.ternaryUnknown))
            }
        }

        @Test
        func `Logic.Ternary.all(_:)`() {
            Self.record("Logic.Ternary.all(_:)", expected: 0) {
                let value: Bool? = Logic.Ternary.all {
                    Self.ternaryTrue
                    Self.ternaryUnknown
                }
                Benchmark.consume(value)
            }
        }

        @Test
        func `Logic.Ternary.any(_:)`() {
            Self.record("Logic.Ternary.any(_:)", expected: 0) {
                let value: Bool? = Logic.Ternary.any {
                    Self.ternaryTrue
                    Self.ternaryUnknown
                }
                Benchmark.consume(value)
            }
        }

        @Test
        func `Logic.Ternary.none(_:)`() {
            Self.record("Logic.Ternary.none(_:)", expected: 0) {
                let value: Bool? = Logic.Ternary.none {
                    Self.ternaryTrue
                    Self.ternaryUnknown
                }
                Benchmark.consume(value)
            }
        }
    }
#endif
