import Foundation
import Testing
@testable import Units

@Suite struct UnitTests {
    @Test func equal() {
        #expect(Unit.meter == Unit.meter)
        #expect(Unit.meter != Unit.foot)
        #expect(Unit.meter * Unit.second / Unit.second == Unit.meter)
        #expect(Unit.newton != Unit.kilogram * Unit.meter / Unit.second.pow(2))
    }

    @Test func isDimensionallyEquivalent() {
        #expect(
            Unit.meter.isDimensionallyEquivalent(to: .meter)
        )
        #expect(
            Unit.meter.isDimensionallyEquivalent(to: .foot)
        )
        #expect(
            !Unit.meter.pow(2).isDimensionallyEquivalent(to: .foot)
        )
        #expect(
            Unit.meter.pow(2).isDimensionallyEquivalent(to: .foot.pow(2))
        )
        #expect(
            (Unit.meter / Unit.second).isDimensionallyEquivalent(to: Unit.foot / Unit.second)
        )
        #expect(
            Unit.newton.isDimensionallyEquivalent(to: Unit.kilogram * Unit.meter / Unit.second.pow(2))
        )
    }

    @Test func multiply() {
        #expect(
            Unit.meter * Unit.meter ==
            Unit.meter.pow(2)
        )

        // Test that cancelling units give nil
        #expect(
            Unit.meter.pow(-1) * Unit.meter ==
            .none
        )
    }

    @Test func divide() {
        #expect(
            Unit.meter.pow(2) / Unit.meter ==
            Unit.meter
        )

        // Test that cancelling units give nil
        #expect(
            Unit.meter / Unit.meter ==
            .none
        )
    }

    @Test func pow() {
        #expect(
            Unit.meter.pow(3) ==
            Unit.meter * Unit.meter * Unit.meter
        )

        // Test dividing by powers works (order of operations is preserved)
        #expect(
            Unit.meter / Unit.second.pow(2) ==
            Unit.meter / Unit.second / Unit.second
        )

        #expect(
            Unit.meter / Unit.second.pow(2) ==
            Unit.meter / (Unit.second * Unit.second)
        )

        // Test negative powers is the same as dividing by powers
        #expect(
            Unit.meter * Unit.second.pow(-2) ==
            Unit.meter / (Unit.second * Unit.second)
        )
    }

    @Test func percent() {
        let value1 = 100.measured(in: .none)

        #expect(Percent.unit.symbol == "%")

        #expect(1% == 1%)

        #expect(110.measured(in: .none) == value1 + 10%)
        #expect(90.measured(in: .none) == value1 - 10%)

        #expect(10.measured(in: .none) == value1 * 10%)
        #expect(1_000.measured(in: .none) == value1 / 10%)
    }

    @Test func symbol() {
        #expect(
            Unit.meter.symbol ==
            "m"
        )

        #expect(
            (Unit.meter / Unit.second).symbol ==
            "m/s"
        )

        #expect(
            (Unit.meter * Unit.foot / Unit.second).symbol ==
            "ft*m/s"
        )

        #expect(
            (Unit.meter * Unit.meter / Unit.second).symbol ==
            "m^2/s"
        )

        #expect(
            (Unit.meter / Unit.second / Unit.foot).symbol ==
            "m/ft/s"
        )

        #expect(
            (Unit.meter / (Unit.second * Unit.foot)).symbol ==
            "m/ft/s"
        )

        #expect(
            (Unit.meter / Unit.second.pow(2)).symbol ==
            "m/s^2"
        )

        #expect(
            Unit.none.symbol ==
            "none"
        )
    }

    @Test func name() {
        #expect(
            Unit.meter.name ==
            "meter"
        )

        #expect(
            (Unit.meter / Unit.second).name ==
            "meter / second"
        )

        #expect(
            (Unit.meter * Unit.foot / Unit.second).name ==
            "foot * meter / second"
        )

        #expect(
            (Unit.meter * Unit.meter / Unit.second).name ==
            "meter^2 / second"
        )

        #expect(
            (Unit.meter / Unit.second / Unit.foot).name ==
            "meter / foot / second"
        )

        #expect(
            (Unit.meter / (Unit.second * Unit.foot)).name ==
            "meter / foot / second"
        )

        #expect(
            (Unit.meter / Unit.second.pow(2)).name ==
            "meter / second^2"
        )
    }

    @Test func dimension() {
        #expect(
            Unit.meter.dimension ==
            [.length: 1]
        )

        #expect(
            (Unit.meter / Unit.second).dimension ==
            [.length: 1, .time: -1]
        )

        #expect(
            (Unit.meter * Unit.foot / Unit.second).dimension ==
            [.length: 2, .time: -1]
        )

        #expect(
            (Unit.meter * Unit.meter / Unit.second).dimension ==
            [.length: 2, .time: -1]
        )

        #expect(
            (Unit.meter / Unit.second / Unit.foot).dimension ==
            [.time: -1]
        )

        #expect(
            (Unit.meter / (Unit.second * Unit.foot)).dimension ==
            [.time: -1]
        )

        #expect(
            (Unit.meter / Unit.second.pow(2)).dimension ==
            [.length: 1, .time: -2]
        )
    }

    @Test func encode() throws {
        let encoder = JSONEncoder()
        encoder.userInfo[Unit.registryUserInfoKey] = Registry.default

        #expect(
            try String(data: encoder.encode(Unit.meter / .second), encoding: .utf8) ==
            "\"m\\/s\""
        )
    }

    @Test func decode() throws {
        let decoder = JSONDecoder()
        decoder.userInfo[Unit.registryUserInfoKey] = Registry.default

        #expect(
            try decoder.decode(Unit.self, from: "\"m\\/s\"".data(using: .utf8)!) ==
            Unit.meter / .second
        )
    }

    @Test func fromSymbol() throws {
        #expect(
            try Unit(fromSymbol: "m") ==
            Unit.meter
        )

        #expect(
            try Unit(fromSymbol: "m*s") ==
            Unit.meter * .second
        )

        #expect(
            try Unit(fromSymbol: "m/s") ==
            Unit.meter / .second
        )

        #expect(
            try Unit(fromSymbol: "m^2") ==
            Unit.meter.pow(2)
        )

        #expect(
            try Unit(fromSymbol: "1/s") ==
            Unit.second.pow(-1)
        )

        #expect(
            try Unit(fromSymbol: "m*s/ft^2/N") ==
            Unit.meter * .second / .foot.pow(2) / .newton
        )

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "")
        }

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "notAUnit")
        }

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "m*")
        }

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "m/")
        }

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "m^")
        }

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "m*2")
        }

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "m/2")
        }
    }

    @Test func fromName() throws {
        #expect(
            try Unit(fromName: "meter") ==
            Unit.meter
        )

        #expect(throws: (any Error).self) {
            try Unit(fromSymbol: "notAUnit")
        }
    }

    @Test func losslessStringConvertible() {
        #expect(
            Unit(Unit.meter.description) ==
            Unit.meter
        )

        #expect(
            Unit((Unit.meter * .second).description) ==
            Unit.meter * .second
        )

        #expect(
            Unit(Unit.none.description) ==
            Unit.none
        )

        #expect(
            Unit("notAUnit") == nil
        )
    }
}
