//
//  Test.swift
//  Units
//
//  Created by Jason Jobe on 9/13/25.
//

import Testing
@testable import Units

@Suite struct PercentTests {
    @Test func parse() throws {
        #expect(
            try Expression("10m + 25%") ==
            Expression(node: .init(.measurement(10.measured(in: .meter))))
                .append(op: .add, node: .init(.measurement(25.measured(in: .percent))))
        )
    }

    @Test func solutions() throws {
        #expect(
            try Expression("10m + 25%").solve() ==
            12.5.measured(in: .meter)
        )

        #expect(
            try Expression("10m - 25%").solve() ==
            7.5.measured(in: .meter)
        )

        #expect(
            try Expression("10m * 25%").solve() ==
            2.5.measured(in: .meter)
        )

        #expect(
            try Expression("10m / 25%").solve() ==
            40.measured(in: .meter)
        )
    }
}
