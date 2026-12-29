import Testing
@testable import Units

@Suite struct MeasurementTests {
    let accuracy = 1e-12

    @Test func equals() {
        #expect(
            2.measured(in: .meter) ==
            2.measured(in: .meter)
        )
        #expect(
            2.measured(in: .meter) !=
            3.measured(in: .meter)
        )
        #expect(
            2.measured(in: .meter) !=
            2.measured(in: .foot)
        )
        #expect(
            2.measured(in: .meter) !=
            2.measured(in: .second)
        )
        #expect(
            2.measured(in: .meter) !=
            2
        )
    }

    @Test func add() throws {
        let length1 = 5.measured(in: .meter)
        let length2 = 5.measured(in: .meter)
        expectEqual(
            try length1 + length2,
            10.measured(in: .meter),
            accuracy: accuracy
        )

        // Test that adding different units of the same dimension works
        #expect(
            try 5.measured(in: .meter) + 5.measured(in: .millimeter) ==
            5.005.measured(in: .meter)
        )

        // Test that adding different dimensions throws an error
        #expect(throws: (any Error).self) {
            try 5.measured(in: .meter) + 5.measured(in: .second)
        }
        #expect(throws: (any Error).self) {
            try 5.measured(in: .meter) + 5
        }

        var length3 = 3.measured(in: .meter)
        try length3 += length1

        expectEqual(
            length3,
            8.measured(in: .meter),
            accuracy: accuracy
        )
    }

    @Test func subtract() throws {
        let length1 = 5.measured(in: .meter)
        let length2 = 3.measured(in: .meter)
        expectEqual(
            try length1 - length2,
            2.measured(in: .meter),
            accuracy: accuracy
        )

        // Test that subtracting different units of the same dimension works
        #expect(
            try 5.measured(in: .meter) - 5.measured(in: .millimeter) ==
            4.995.measured(in: .meter)
        )

        // Test that subtracting different dimensions throws an error
        #expect(throws: (any Error).self) {
            try 5.measured(in: .meter) - 5.measured(in: .second)
        }
        #expect(throws: (any Error).self) {
            try 5.measured(in: .meter) - 5
        }

        var length3 = 8.measured(in: .meter)
        try length3 -= length1

        expectEqual(
            length3,
            3.measured(in: .meter),
            accuracy: accuracy
        )
    }

    @Test func multiply() throws {
        // Test the same unit
        let length1 = 5.measured(in: .meter)
        let length2 = 5.measured(in: .meter)
        expectEqual(
            length1 * length2,
            25.measured(in: .meter.pow(2)),
            accuracy: accuracy
        )

        // Test mixed units
        let force = 2.measured(in: .newton)
        let time = 7.measured(in: .second)
        expectEqual(
            force * time,
            14.measured(in: .newton * .second),
            accuracy: accuracy
        )

        // Test composite units
        let work = 2.measured(in: .newton * .meter)
        let workUnit = work.unit
        #expect(
            workUnit.dimension ==
            [.mass: 1, .length: 2, .time: -2]
        )

        // Test scalar multiplication
        expectEqual(
            6.measured(in: .meter) * 2,
            12.measured(in: .meter),
            accuracy: accuracy
        )
        expectEqual(
            6.measured(in: .meter) * 2.5,
            15.measured(in: .meter),
            accuracy: accuracy
        )

        // Test that cancelling units coerce to none
        expectEqual(
            6.measured(in: .meter.pow(-1)) * 3.measured(in: .meter),
            18,
            accuracy: accuracy
        )

        // Test *=
        var value = 2.measured(in: .meter)
        value *= length1

        expectEqual(
            value,
            10.measured(in: .meter.pow(2)),
            accuracy: accuracy
        )
    }

    @Test func divide() {
        // Test the same unit
        let length = 8.measured(in: .meter)
        let time = 4.measured(in: .second)
        expectEqual(
            length / time,
            2.measured(in: .meter / .second),
            accuracy: accuracy
        )

        // Test scalar division
        expectEqual(
            6.measured(in: .meter) / 2,
            3.measured(in: .meter),
            accuracy: accuracy
        )
        expectEqual(
            6.measured(in: .meter) / 1.5,
            4.measured(in: .meter),
            accuracy: accuracy
        )

        // Test that cancelling units coerce to none
        expectEqual(
            6.measured(in: .meter) / 3.measured(in: .meter),
            2,
            accuracy: accuracy
        )

        // Test /=
        var value = 10.measured(in: .meter.pow(2))
        value /= 2.measured(in: .meter)

        expectEqual(
            value,
            5.measured(in: .meter),
            accuracy: accuracy
        )
    }

    @Test func pow() {
        expectEqual(
            2.measured(in: .meter).pow(2),
            4.measured(in: .meter.pow(2)),
            accuracy: accuracy
        )
        expectEqual(
            2.measured(in: .meter).pow(3),
            8.measured(in: .meter.pow(3)),
            accuracy: accuracy
        )

        // Test that unitless exponentiation is unitless
        expectEqual(
            3.measured(in: .none).pow(2),
            9.measured(in: .none),
            accuracy: accuracy
        )
    }

    @Test func complexArithmetic() throws {
        expectEqual(
            try 1.measured(in: .mile / .mile) * 1.measured(in: .mile) - 1.measured(in: .mile),
            0.measured(in: .mile),
            accuracy: accuracy
        )

        expectEqual(
            try 0.measured(in: .mile) / 1.measured(in: .mile) + 1,
            1,
            accuracy: accuracy
        )

        expectEqual(
            try 0.measured(in: .none) + 0 + (1.measured(in: .mile) / 1.measured(in: .mile)),
            1,
            accuracy: accuracy
        )
    }

    @Test func isDimensionallyEquivalent() {
        #expect(
            2.measured(in: .meter).isDimensionallyEquivalent(
                to: 2.measured(in: .meter)
            )
        )
        #expect(
            2.measured(in: .meter).isDimensionallyEquivalent(
                to: 4.measured(in: .meter)
            )
        )
        #expect(
            2.measured(in: .newton).isDimensionallyEquivalent(
                to: 4.measured(in: .kilogram * .meter / .second.pow(2))
            )
        )

        // Test none comparisons
        #expect(
            2.measured(in: .none).isDimensionallyEquivalent(
                to: 4
            )
        )
        #expect(
            !2.measured(in: .meter).isDimensionallyEquivalent(
                to: 4
            )
        )
        #expect(
            !2.measured(in: .none).isDimensionallyEquivalent(
                to: 4.measured(in: .meter)
            )
        )
    }

    @Test func convert() throws {
        // Test defined unit conversion
        expectEqual(
            try 1.measured(in: .kilometer).convert(to: .meter),
            1000.measured(in: .meter),
            accuracy: accuracy
        )
        expectEqual(
            try 1.measured(in: .kilowatt).convert(to: .horsepower),
            1.3410220895950278.measured(in: .horsepower),
            accuracy: accuracy
        )
        expectEqual(
            try 1.measured(in: .none).convert(to: .none),
            1,
            accuracy: accuracy
        )

        // Test incompatible defined units error
        #expect(throws: (any Error).self) {
            try 1.measured(in: .kilowatt).convert(to: .meter)
        }
        #expect(throws: (any Error).self) {
            try 1.measured(in: .none).convert(to: .meter)
        }

        // Test composite unit conversion
        expectEqual(
            try 1.measured(in: .kilometer.pow(2)).convert(to: .meter.pow(2)),
            1_000_000.measured(in: .meter.pow(2)),
            accuracy: accuracy
        )
        expectEqual(
            try 1.measured(in: .meter.pow(2)).convert(to: .kilometer.pow(2)),
            0.000001.measured(in: .kilometer.pow(2)),
            accuracy: accuracy
        )
        expectEqual(
            try 1.measured(in: .meter / .second).convert(to: .foot / .minute),
            196.85039370078738.measured(in: .foot / .minute),
            accuracy: accuracy
        )
        expectEqual(
            try 1.measured(in: .meter / .second.pow(2)).convert(to: .foot / .minute.pow(2)),
            11811.023622047243.measured(in: .foot / .minute.pow(2)),
            accuracy: accuracy
        )

        // Test mixed unit conversion
        expectEqual(
            try 1.measured(in: .newton).convert(to: .foot * .pound / .minute.pow(2)),
            26038.849864355616.measured(in: .foot * .pound / .minute.pow(2)),
            accuracy: accuracy
        )

        // Test incompatible composite units error
        #expect(throws: (any Error).self) {
            try 1.measured(in: .meter / .second.pow(2)).convert(to: .foot / .minute)
        }

        // Test conversion with constant
        expectEqual(
            try 25.measured(in: .celsius).convert(to: .kelvin),
            298.15.measured(in: .kelvin),
            accuracy: accuracy
        )
        expectEqual(
            try 0.measured(in: .celsius).convert(to: .fahrenheit),
            31.999999999999986.measured(in: .fahrenheit),
            accuracy: accuracy
        )
        expectEqual(
            try 32.measured(in: .fahrenheit).convert(to: .celsius),
            0.measured(in: .celsius),
            accuracy: accuracy
        )

        // Test composite unit with constant cannot be converted
        #expect(throws: (any Error).self) {
            try 25.measured(in: .meter * .celsius)
                .convert(to: .meter * .fahrenheit)
        }
    }

    @Test func numericExtensions() {
        expectEqual(
            2.0.measured(in: .meter),
            2.measured(in: .meter),
            accuracy: accuracy
        )
        expectEqual(
            2.measured(in: .meter),
            2.measured(in: .meter),
            accuracy: accuracy
        )
    }

    @Test func registryAddUnits() throws {
        let registryBuilder = RegistryBuilder()
        var registry = try registryBuilder.addUnit(
            name: "centifoot",
            symbol: "cft",
            dimension: [.length: 1],
            coefficient: 0.003048
        ).registry()
        let centifoot = try Unit(fromSymbol: "cft", registry: registry)

        // Test conversion from custom unit
        expectEqual(
            try 100.measured(in: centifoot).convert(to: .foot),
            1.measured(in: .foot),
            accuracy: accuracy
        )

        // Test conversion to custom unit
        expectEqual(
            try 1.measured(in: .foot).convert(to: centifoot),
            100.measured(in: centifoot),
            accuracy: accuracy
        )

        registry = try registryBuilder.addUnit(
            name: "centiinch",
            symbol: "cin",
            dimension: [.length: 1],
            coefficient: 0.000254
        ).registry()
        let centiinch = try Unit(fromSymbol: "cin", registry: registry)

        // Test conversion from a custom unit to a different custom unit
        expectEqual(
            try 12.measured(in: centiinch).convert(to: centifoot),
            1.measured(in: centifoot),
            accuracy: accuracy
        )

        // Test that definitions with bad characters are rejected
        #expect(throws: (any Error).self) {
            try registryBuilder.addUnit(
                name: "no name",
                symbol: "",
                dimension: [.amount: 1],
                coefficient: 1
            )
        }
        #expect(throws: (any Error).self) {
            try registryBuilder.addUnit(
                name: "unit with space",
                symbol: "unit with space",
                dimension: [.amount: 1],
                coefficient: 1
            )
        }
        #expect(throws: (any Error).self) {
            try registryBuilder.addUnit(
                name: "slash",
                symbol: "/",
                dimension: [.amount: 1],
                coefficient: 1
            )
        }
        #expect(throws: (any Error).self) {
            try registryBuilder.addUnit(
                name: "star",
                symbol: "*",
                dimension: [.amount: 1],
                coefficient: 1
            )
        }
        #expect(throws: (any Error).self) {
            try registryBuilder.addUnit(
                name: "carrot",
                symbol: "^",
                dimension: [.amount: 1],
                coefficient: 1
            )
        }
    }

    @Test func compositeUnitDefine() throws {
        let ampereHour = Unit.ampere * .hour

        // Test conversion from custom unit
        expectEqual(
            try 1.measured(in: ampereHour).convert(to: .coulomb),
            3600.measured(in: .coulomb),
            accuracy: accuracy
        )

        // Test conversion to custom unit
        expectEqual(
            try 3600.measured(in: .coulomb).convert(to: ampereHour),
            1.measured(in: ampereHour),
            accuracy: accuracy
        )

        let ampereSquareMeters = Unit.ampere * .meter.pow(2)
        let joulePerTesla = Unit.joule / .tesla

        // Test complex conversion from custom unit
        expectEqual(
            try 1.measured(in: ampereSquareMeters).convert(to: joulePerTesla),
            1.measured(in: joulePerTesla),
            accuracy: accuracy
        )

        // Test complex conversion to custom unit
        expectEqual(
            try 1.measured(in: joulePerTesla).convert(to: ampereSquareMeters),
            1.measured(in: ampereSquareMeters),
            accuracy: accuracy
        )
    }

    @Test func unitRegister() throws {
        let registryBuilder = RegistryBuilder()

        try registryBuilder.addUnit(
            name: "centiinch",
            symbol: "cin",
            dimension: [.length: 1],
            coefficient: 0.000254
        )
        let registry = registryBuilder.registry()

        // Test referencing string before running the extension
        expectEqual(
            try 25.measured(in: Unit(fromSymbol: "cin", registry: registry)).convert(to: .inch),
            0.25.measured(in: .inch),
            accuracy: accuracy
        )

        let centiinch = try Unit(fromName: "centiinch", registry: registry)

        // Test typical usage
        expectEqual(
            try 25.measured(in: centiinch).convert(to: .inch),
            0.25.measured(in: .inch),
            accuracy: accuracy
        )
        // Try using twice to verify that multiple access doesn't error
        expectEqual(
            try 100.measured(in: centiinch).convert(to: .inch),
            1.measured(in: .inch),
            accuracy: accuracy
        )
    }

    @Test func customStringConvertible() {
        #expect(
            5.measured(in: .meter).description ==
            "5.0 m"
        )

        #expect(
            5.measured(in: .meter / .second).description ==
            "5.0 m/s"
        )
    }

    @Test func losslessStringConvertible() throws {
        let length = 5.measured(in: .meter)
        #expect(
            Measurement(length.description) ==
            length
        )

        let velocity = 5.measured(in: .meter / .second)
        #expect(
            Measurement(velocity.description) ==
            velocity
        )

        let scalar = 5.measured(in: .none)
        #expect(
            Measurement(scalar.description) ==
            scalar
        )

        #expect(
            Measurement("5 notAUnit") == nil
        )

        #expect(
            try #require(Measurement("5 m/m")) ==
            5
        )
    }

    @Test func customUnitSystemExample() throws {
        let registryBuilder = RegistryBuilder()
        try registryBuilder.addUnit(
            name: "apple",
            symbol: "apple",
            dimension: [.amount: 1],
            coefficient: 1
        )
        try registryBuilder.addUnit(
            name: "carton",
            symbol: "carton",
            dimension: [.amount: 1],
            coefficient: 48
        )
        var registry = registryBuilder.registry()

        let apple = try Unit(fromSymbol: "apple", registry: registry)
        let carton = try Unit(fromSymbol: "carton", registry: registry)

        let harvest = 288.measured(in: apple)
        expectEqual(
            try harvest.convert(to: carton),
            6.measured(in: carton),
            accuracy: accuracy
        )

        try registryBuilder.addUnit(
            name: "person",
            symbol: "person",
            dimension: [.amount: 1],
            coefficient: 1
        )
        registry = registryBuilder.registry()
        let person = try Unit(fromSymbol: "person", registry: registry)

        let personPickRate = 600.measured(in: apple / .day / person)
        let workforce = 4.measured(in: person)
        let weeklyCartons = try (workforce * personPickRate).convert(to: carton / .week)
        expectEqual(
            weeklyCartons,
            350.measured(in: carton / .week),
            accuracy: accuracy
        )
    }
}
