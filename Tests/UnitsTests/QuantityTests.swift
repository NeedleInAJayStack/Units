import Testing
import Units

/// A user-defined dimension, declared outside the package. This is the capability
/// that `Quantity` being `RawRepresentable` (rather than a closed enum) enables.
private extension Quantity {
    static let money = Quantity(rawValue: "Money")
}

@Suite struct QuantityTests {
    /// Built-in quantities keep their stable string raw values.
    @Test func builtInRawValues() {
        #expect(Quantity.length.rawValue == "Length")
        #expect(Quantity.time.rawValue == "Time")
        #expect(Quantity(rawValue: "Mass") == .mass)
    }

    /// Interpolating a Quantity yields its raw value, matching the former enum behavior.
    @Test func description() {
        #expect(Quantity.length.description == "Length")
        #expect("\(Quantity.money)" == "Money")
    }

    /// A custom dimension is distinct from every built-in one and equal to itself.
    @Test func customQuantityIdentity() {
        #expect(Quantity.money == Quantity(rawValue: "Money"))
        #expect(Quantity.money != .length)
        #expect(Quantity.money != .amount)

        // Usable as a dictionary key alongside built-ins.
        let dimension: [Quantity: Int] = [.money: 1, .length: -3]
        #expect(dimension[.money] == 1)
        #expect(dimension[.length] == -3)
    }

    /// A unit on a custom dimension participates in dimensional arithmetic:
    /// a rate of `$/m^3` multiplied by a volume in `m^3` cancels to pure `$`.
    @Test func customDimensionCancelsInArithmetic() throws {
        let registry = try RegistryBuilder().addUnit(
            name: "dollar",
            symbol: "$",
            dimension: [.money: 1]
        ).registry()

        let dollar = try Unit(fromSymbol: "$", registry: registry)
        let cubicMeter = Unit.meter.pow(3)

        let rate = Measurement(value: 180, unit: dollar / cubicMeter) // $180 per m^3
        let volume = Measurement(value: 24, unit: cubicMeter) // 24 m^3
        let cost = rate * volume

        #expect(abs(cost.value - 4320) <= 1e-9)
        // The volume cancels, leaving a pure money dimension.
        #expect(cost.unit.dimension == [.money: 1])
        #expect(cost.isDimensionallyEquivalent(to: Measurement(value: 1, unit: dollar)))
    }

    /// A custom dimension surfaces in the human-readable dimension description.
    @Test func customDimensionDescription() throws {
        let registry = try RegistryBuilder().addUnit(
            name: "dollar",
            symbol: "$",
            dimension: [.money: 1]
        ).registry()

        let dollar = try Unit(fromSymbol: "$", registry: registry)
        #expect(dollar.dimensionDescription() == "Money")
    }
}
