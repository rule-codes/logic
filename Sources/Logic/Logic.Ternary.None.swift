extension Logic.Ternary {

    public enum None {}
}

extension Logic.Ternary {

    @inlinable
    public static func none<T: `Protocol`>(@None.Builder<T> _ builder: () -> T) -> T {
        builder()
    }
}
