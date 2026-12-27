import Testing
@testable import Units

@Suite struct ParseMeasurementTests {
    let registry = Registry.default

    @Test func noUnit() throws {
        #expect(
            try Parser("5.1", registry: registry).parseMeasurement() ==
            5.1.measured(in: .none)
        )
    }

    @Test func simpleUnit() throws {
        #expect(
            try Parser("5.1 kW", registry: registry).parseMeasurement() ==
            5.1.measured(in: .kilowatt)
        )
    }

    @Test func unitWithSymbol() throws {
        #expect(
            try Parser("5.1 °F", registry: registry).parseMeasurement() ==
            5.1.measured(in: .fahrenheit)
        )
    }

    @Test func complexUnit() throws {
        #expect(
            try Parser("5.1 m^2*kg/s^3", registry: registry).parseMeasurement() ==
            5.1.measured(in: .meter * .meter * .kilogram / .second / .second / .second)
        )
    }

    @Test func handlesWhitespace() throws {
        #expect(
            try Parser("  5.1 ", registry: registry).parseMeasurement() ==
            5.1.measured(in: .none)
        )

        #expect(
            try Parser("5.1     kW", registry: registry).parseMeasurement() ==
            5.1.measured(in: .kilowatt)
        )

        #expect(
            try Parser("5.1kW", registry: registry).parseMeasurement() ==
            5.1.measured(in: .kilowatt)
        )
    }

    @Test func handlesNoDecimal() throws {
        #expect(
            try Parser("5 kW", registry: registry).parseMeasurement() ==
            5.measured(in: .kilowatt)
        )
    }

    @Test func failsOnBadUnit() {
        #expect(throws: (any Error).self) {
            try Parser("5 +", registry: registry).parseMeasurement()
        }
    }

    @Test func failsOnUnknownUnit() {
        #expect(throws: (any Error).self) {
            try Parser("5 flippers", registry: registry).parseMeasurement()
        }
    }

    @Test func failsOnBadValue() {
        #expect(throws: (any Error).self) {
            try Parser("orange kW", registry: registry).parseMeasurement()
        }
    }
}

@Suite struct ParseExpressionTests {
    let registry = Registry.default

    @Test func simple() throws {
        #expect(
            try Parser("5 m + 3 m", registry: registry).parseExpression() ==
            Expression(node: .init(.measurement(5.measured(in: .meter))))
                .append(op: .add, node: .init(.measurement(3.measured(in: .meter))))
        )
    }

    @Test func complex() throws {
        #expect(
            try Parser("5 m^2/s + (1 m + 2 m)^2 / 5 s", registry: registry).parseExpression() ==
            Expression(node: .init(.measurement(5.measured(in: .meter * .meter / .second))))
                .append(op: .add, node: .init(
                    .subExpression(
                        .init(node: .init(.measurement(1.measured(in: .meter))))
                            .append(op: .add, node: .init(.measurement(2.measured(in: .meter))))
                    ),
                    exponent: 2
                ))
                .append(op: .divide, node: .init(.measurement(5.measured(in: .second))))
        )
    }

    @Test func nestedExpressions() throws {
        #expect(
            try Parser("5 m * (1 m * (1 m + 2 m))", registry: registry).parseExpression() ==
            Expression(node: .init(.measurement(5.measured(in: .meter))))
                .append(op: .multiply, node: .init(
                    .subExpression(
                        .init(node: .init(.measurement(1.measured(in: .meter))))
                            .append(op: .multiply, node: .init(
                                .subExpression(
                                    .init(node: .init(.measurement(1.measured(in: .meter))))
                                        .append(op: .add, node: .init(.measurement(2.measured(in: .meter))))
                                )
                            ))
                    )
                ))
        )
    }

    @Test func noUnit() throws {
        #expect(
            try Parser("5 + 2 * 3", registry: registry).parseExpression() ==
            Expression(node: .init(.measurement(5.measured(in: .none))))
                .append(op: .add, node: .init(.measurement(2.measured(in: .none))))
                .append(op: .multiply, node: .init(.measurement(3.measured(in: .none))))
        )
    }

    @Test func handlesWhitespace() throws {
        #expect(
            try Parser("5  m   +   3  m", registry: registry).parseExpression() ==
            Expression(node: .init(.measurement(5.measured(in: .meter))))
                .append(op: .add, node: .init(.measurement(3.measured(in: .meter))))
        )

        #expect(
            try Parser("5m + 3m", registry: registry).parseExpression() ==
            Expression(node: .init(.measurement(5.measured(in: .meter))))
                .append(op: .add, node: .init(.measurement(3.measured(in: .meter))))
        )
    }

    @Test func failsOnUnspacedOperators() {
        #expect(throws: (any Error).self) {
            try Parser("5m+3m", registry: registry).parseExpression()
        }
        #expect(throws: (any Error).self) {
            try Parser("5m-3m", registry: registry).parseExpression()
        }
        #expect(throws: (any Error).self) {
            try Parser("5m*3m", registry: registry).parseExpression()
        }
        #expect(throws: (any Error).self) {
            try Parser("5m/3m", registry: registry).parseExpression()
        }
    }

    @Test func failsOnIncompleteExpression() {
        #expect(throws: (any Error).self) {
            try Parser("5m + ", registry: registry).parseExpression()
        }

        #expect(throws: (any Error).self) {
            try Parser("(5m + 2m) - (3m", registry: registry).parseExpression()
        }

        #expect(throws: (any Error).self) {
            try Parser("(5m)^", registry: registry).parseExpression()
        }

        #expect(throws: (any Error).self) {
            try Parser("(5m + 2m) (3m)", registry: registry).parseExpression()
        }

        #expect(throws: (any Error).self) {
            try Parser(") + (5m + 2m)", registry: registry).parseExpression()
        }
    }
}
