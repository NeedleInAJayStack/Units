import Testing
import Units

func expectEqual(
    _ expression1: Units.Measurement,
    _ expression2: Units.Measurement,
    accuracy: Double,
    _ comment: Comment? = nil,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    #expect(expression1.unit == expression2.unit, comment, sourceLocation: sourceLocation)
    #expect(abs(expression1.value - expression2.value) <= accuracy, comment, sourceLocation: sourceLocation)
}
