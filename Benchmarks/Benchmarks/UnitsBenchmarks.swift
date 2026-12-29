import Benchmark
import Units

let benchmarks: @Sendable () -> Void = {
    Benchmark("instantiate") { _ in
        blackHole(5.3.measured(in: .meter))
    }

    Benchmark("add") { _, measurements in
        blackHole(try measurements.0 + measurements.1)
    } setup: {
        (5.measured(in: .meter), 2.measured(in: .meter))
    }

    Benchmark("divide") { _, measurements in
        blackHole(measurements.0 / measurements.1)
    } setup: {
        (5.measured(in: .meter), 2.measured(in: .second))
    }

    Benchmark("convert") { _, measurement in
        blackHole(try measurement.convert(to: .foot))
    } setup: {
        5.measured(in: .meter)
    }

    Benchmark("compare") { _, measurements in
        blackHole(measurements.0 == measurements.1)
    } setup: {
        (5.measured(in: .meter), 5.measured(in: .foot))
    }
}
