extension Logic.Ternary {

    public enum All {}
}

extension Logic.Ternary {

    @inlinable
    public static func all<T: `Protocol`>(@All.Builder<T> _ builder: () -> T) -> T {
        builder()
    }
}
