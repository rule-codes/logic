extension Logic.Ternary {

    public enum `Any` {}
}

extension Logic.Ternary {

    @inlinable
    public static func any<T: `Protocol`>(@`Any`.Builder<T> _ builder: () -> T) -> T {
        builder()
    }
}
