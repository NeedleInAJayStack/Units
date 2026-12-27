import Testing
@testable import Units

@Suite struct ExpressionTests {
    @Test func parse() throws {
        #expect(
            try Expression("5m + 3m") ==
            Expression(node: .init(.measurement(5.measured(in: .meter))))
                .append(op: .add, node: .init(.measurement(3.measured(in: .meter))))
        )

        #expect(
            try Expression("5.3 m + 3.8 m") ==
            Expression(node: .init(.measurement(5.3.measured(in: .meter))))
                .append(op: .add, node: .init(.measurement(3.8.measured(in: .meter))))
        )

        #expect(
            try Expression("5m^2/s + (1m + 2m)^2 / 5s") ==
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

    @Test func singleMeasurement() throws {
        #expect(
            try Expression("5kW").solve() ==
            5.measured(in: .kilowatt)
        )
    }

    @Test func addition() throws {
        #expect(
            try Expression("5kW + 2kW").solve() ==
            7.measured(in: .kilowatt)
        )
    }

    @Test func subtraction() throws {
        #expect(
            try Expression("5kW - 2kW").solve() ==
            3.measured(in: .kilowatt)
        )
    }

    @Test func multiplication() throws {
        #expect(
            try Expression("5kW * 2hr").solve() ==
            10.measured(in: .kilowatt * .hour)
        )
    }

    @Test func division() throws {
        #expect(
            try Expression("6m / 2s").solve() ==
            3.measured(in: .meter / .second)
        )
    }

    @Test func exponent() throws {
        #expect(
            try Expression("(3m)^2").solve() ==
            9.measured(in: .meter * .meter)
        )

        #expect(
            try Expression("(3m + 2m)^2").solve() ==
            25.measured(in: .meter * .meter)
        )

        #expect(
            try Expression("3m^2 + (2m)^2").solve() ==
            7.measured(in: .meter * .meter)
        )
    }

    @Test func parentheses() throws {
        #expect(
            try Expression("(5kW) * 2hr").solve() ==
            10.measured(in: .kilowatt * .hour)
        )

        #expect(
            try Expression("5kW * (2hr)").solve() ==
            10.measured(in: .kilowatt * .hour)
        )

        #expect(
            try Expression("5kW * (2hr + 1hr)").solve() ==
            15.measured(in: .kilowatt * .hour)
        )
    }

    @Test func orderOfOperations() throws {
        #expect(
            try Expression("5kW * 2hr + 3kW*hr").solve() ==
            13.measured(in: .kilowatt * .hour)
        )

        #expect(
            try Expression("5kW*hr + 3kW * 2hr").solve() ==
            11.measured(in: .kilowatt * .hour)
        )

        #expect(
            try Expression("5kW*hr + 3kW * 2hr + 2kW*hr").solve() ==
            13.measured(in: .kilowatt * .hour)
        )

        #expect(
            try Expression("5kW * 3hr + 2kW * 2hr").solve() ==
            19.measured(in: .kilowatt * .hour)
        )

        #expect(
            try Expression("5kW * (3hr + 2hr) * 2hr").solve() ==
            50.measured(in: .kilowatt * .hour * .hour)
        )
    }

    @Test func description() throws {
        #expect(
            try Expression("5kW * 3hr + 2kW * 2hr").description ==
            "5.0 kW * 3.0 hr + 2.0 kW * 2.0 hr"
        )
    }

    @Test func printParseCycle() throws {
        #expect(
            try Expression(Expression("5kW * 3hr + 2kW * 2hr").description) ==
            Expression("5kW * 3hr + 2kW * 2hr")
        )

        #expect(
            try Expression(Expression("5kW * (3hr + 2hr) * 2hr").description) ==
            Expression("5kW * (3hr + 2hr) * 2hr")
        )
    }

    @Test func equatable() throws {
        #expect(
            try Expression("5kW + 3kW + 2kW") ==
            Expression("5kW + 3kW + 2kW")
        )
    }

    @Test func notEqualWhenCountsDontMatch() throws {
        #expect(
            try Expression("5kW + 3kW") !=
            Expression("5kW + 3kW + 2kW")
        )
    }

    @Test func notEqualWhenOperatorsDontMatch() throws {
        #expect(
            try Expression("5kW + 3kW") !=
            Expression("5kW * 3kW")
        )
    }

    @Test func notEqualWhenUnitsDontMatch() throws {
        #expect(
            try Expression("5kW + 3kW") !=
            Expression("5W + 3W")
        )
    }

    @Test func notEqualWhenScalarsDontMatch() throws {
        #expect(
            try Expression("5kW + 3kW") !=
            Expression("5kW + 4kW")
        )
    }

    @Test func notEqualWhenExponentsDontMatch() throws {
        #expect(
            try Expression("(5kW)^2") !=
            Expression("(5kW)^3")
        )
    }

    @Test func notEqualWhenSubExpressionsDontMatch() throws {
        #expect(
            try Expression("5kW * (2hr + 1hr)") !=
            Expression("5kW * (1hr + 1hr)")
        )
    }

    @Test func solveIsNotDestructive() throws {
        let expression = try Expression("5kW + 2kW")

        #expect(
            expression.description ==
            "5.0 kW + 2.0 kW"
        )

        _ = try expression.solve()

        expression.append(op: .add, node: .init(.measurement(3.measured(in: .kilowatt))))

        #expect(
            expression.description ==
            "5.0 kW + 2.0 kW + 3.0 kW"
        )
    }
}
