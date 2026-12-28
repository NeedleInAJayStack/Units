import Foundation
import Testing
import Units

/// Test conversion coefficients, registry inclusion, and default value inclusion for all units
/// To check all 3, we use tests of the form
/// ```swift
/// #expect(try Measurement("1<symbol>") == <coefficient>.measured(in: .<base_unit>).convert(to: .<name>))
/// ```
/// This really is just a double-check that the unit coefficient assigned as expected, and is included in all the appropriate code locations.
@Suite struct DefinitionTests {
    @Test func acceleration() throws {
        // Base unit: meter / second^2
        #expect(try Measurement("1ɡ") == 9.80665.measured(in: .meter / .second / .second).convert(to: .standardGravity))
    }

    @Test func amount() throws {
        // Base unit: mole
        #expect(Measurement("1mol") == 1.measured(in: .mole))
        #expect(try Measurement("1mmol") == 0.001.measured(in: .mole).convert(to: .millimole))
        #expect(try Measurement("1particle") == (1 / 6.02214076e23).measured(in: .mole).convert(to: .particle))
    }

    @Test func angle() throws {
        // Base unit: radian
        #expect(Measurement("1rad") == 1.measured(in: .radian))
        #expect(try Measurement("1°") == (Double.pi / 180).measured(in: .radian).convert(to: .degree))
        #expect(try Measurement("1rev") == (2 * Double.pi).measured(in: .radian).convert(to: .revolution))
        let radians = try 180.measured(in: .degree).convert(to: .radian).value
        #expect(abs(radians - Double.pi) <= 1e-12)
    }

    @Test func area() throws {
        // Base unit: meter^2
        #expect(try Measurement("1ac") == 4046.8564224.measured(in: .meter * .meter).convert(to: .acre))
        #expect(try Measurement("1a") == 100.measured(in: .meter * .meter).convert(to: .are))
        #expect(try Measurement("1ha") == 10000.measured(in: .meter * .meter).convert(to: .hectare))
    }

    @Test func capacitance() {
        // Base unit: farad
        #expect(Measurement("1F") == 1.measured(in: .farad))
    }

    @Test func charge() {
        // Base unit: coloumb
        #expect(Measurement("1C") == 1.measured(in: .coulomb))
    }

    @Test func current() throws {
        // Base unit: ampere
        #expect(Measurement("1A") == 1.measured(in: .ampere))
        #expect(try Measurement("1μA") == 1e-6.measured(in: .ampere).convert(to: .microampere))
        #expect(try Measurement("1mA") == 0.001.measured(in: .ampere).convert(to: .milliampere))
        #expect(try Measurement("1kA") == 1000.measured(in: .ampere).convert(to: .kiloampere))
        #expect(try Measurement("1MA") == 1e6.measured(in: .ampere).convert(to: .megaampere))
    }

    @Test func data() throws {
        // Base unit: bit
        #expect(Measurement("1bit") == 1.measured(in: .bit))
        #expect(try Measurement("1kbit") == 1000.measured(in: .bit).convert(to: .kilobit))
        #expect(try Measurement("1Mbit") == 1e6.measured(in: .bit).convert(to: .megabit))
        #expect(try Measurement("1Gbit") == 1e9.measured(in: .bit).convert(to: .gigabit))
        #expect(try Measurement("1Tbit") == 1e12.measured(in: .bit).convert(to: .terabit))
        #expect(try Measurement("1Pbit") == 1e15.measured(in: .bit).convert(to: .petabit))
        #expect(try Measurement("1Ebit") == 1e18.measured(in: .bit).convert(to: .exabit))
        #expect(try Measurement("1Zbit") == 1e21.measured(in: .bit).convert(to: .zetabit))
        #expect(try Measurement("1Ybit") == 1e24.measured(in: .bit).convert(to: .yottabit))

        #expect(try Measurement("1Kibit") == 1024.measured(in: .bit).convert(to: .kibibit))
        #expect(try Measurement("1Mibit") == pow(1024, 2).measured(in: .bit).convert(to: .mebibit))
        #expect(try Measurement("1Gibit") == pow(1024, 3).measured(in: .bit).convert(to: .gibibit))
        #expect(try Measurement("1Tibit") == pow(1024, 4).measured(in: .bit).convert(to: .tebibit))
        #expect(try Measurement("1Pibit") == pow(1024, 5).measured(in: .bit).convert(to: .pebibit))
        #expect(try Measurement("1Eibit") == pow(1024, 6).measured(in: .bit).convert(to: .exbibit))
        #expect(try Measurement("1Zibit") == pow(1024, 7).measured(in: .bit).convert(to: .zebibit))
        #expect(try Measurement("1Yibit") == pow(1024, 8).measured(in: .bit).convert(to: .yobibit))

        #expect(try Measurement("1byte") == 8.measured(in: .bit).convert(to: .byte))
        #expect(try Measurement("1kB") == 8000.measured(in: .bit).convert(to: .kilobyte))
        #expect(try Measurement("1MB") == 8e6.measured(in: .bit).convert(to: .megabyte))
        #expect(try Measurement("1GB") == 8e9.measured(in: .bit).convert(to: .gigabyte))
        #expect(try Measurement("1TB") == 8e12.measured(in: .bit).convert(to: .terabyte))
        #expect(try Measurement("1PB") == 8e15.measured(in: .bit).convert(to: .petabyte))
        #expect(try Measurement("1EB") == 8e18.measured(in: .bit).convert(to: .exabyte))
        #expect(try Measurement("1ZB") == 8e21.measured(in: .bit).convert(to: .zetabyte))
        #expect(try Measurement("1YB") == 8e24.measured(in: .bit).convert(to: .yottabyte))

        #expect(try Measurement("1KiB") == (8 * 1024).measured(in: .bit).convert(to: .kibibyte))
        #expect(try Measurement("1MiB") == (8 * pow(1024, 2)).measured(in: .bit).convert(to: .mebibyte))
        #expect(try Measurement("1GiB") == (8 * pow(1024, 3)).measured(in: .bit).convert(to: .gibibyte))
        #expect(try Measurement("1TiB") == (8 * pow(1024, 4)).measured(in: .bit).convert(to: .tebibyte))
        #expect(try Measurement("1PiB") == (8 * pow(1024, 5)).measured(in: .bit).convert(to: .pebibyte))
        #expect(try Measurement("1EiB") == (8 * pow(1024, 6)).measured(in: .bit).convert(to: .exbibyte))
        #expect(try Measurement("1ZiB") == (8 * pow(1024, 7)).measured(in: .bit).convert(to: .zebibyte))
        #expect(try Measurement("1YiB") == (8 * pow(1024, 8)).measured(in: .bit).convert(to: .yobibyte))
    }

    @Test func electricPotentialDifference() throws {
        // Base unit: volt
        #expect(Measurement("1V") == 1.measured(in: .volt))
        #expect(try Measurement("1μV") == 1e-6.measured(in: .volt).convert(to: .microvolt))
        #expect(try Measurement("1mV") == 0.001.measured(in: .volt).convert(to: .millivolt))
        #expect(try Measurement("1kV") == 1000.measured(in: .volt).convert(to: .kilovolt))
        #expect(try Measurement("1MV") == 1e6.measured(in: .volt).convert(to: .megavolt))
    }

    @Test func energy() throws {
        // Base unit: joule
        #expect(Measurement("1J") == 1.measured(in: .joule))
        #expect(try Measurement("1kJ") == 1000.measured(in: .joule).convert(to: .kilojoule))
        #expect(try Measurement("1MJ") == 1_000_000.measured(in: .joule).convert(to: .megajoule))
        #expect(try Measurement("1cal") == 4.184.measured(in: .joule).convert(to: .calorie))
        #expect(try Measurement("1kCal") == 4184.measured(in: .joule).convert(to: .kilocalorie))
        #expect(try Measurement("1BTU") == 1054.35.measured(in: .joule).convert(to: .btu))
        #expect(try Measurement("1kBTU") == 1.05435e6.measured(in: .joule).convert(to: .kilobtu))
        #expect(try Measurement("1MBTU") == 1.05435e9.measured(in: .joule).convert(to: .megabtu))
        #expect(try Measurement("1therm") == 1.05435e8.measured(in: .joule).convert(to: .therm))
        #expect(try Measurement("1eV") == 1.602176634e-19.measured(in: .joule).convert(to: .electronVolt))
    }

    @Test func force() throws {
        // Base unit: newton
        #expect(Measurement("1N") == 1.measured(in: .newton))
        #expect(try Measurement("1lbf") == 4.448222.measured(in: .newton).convert(to: .poundForce))
    }

    @Test func frequency() throws {
        // Base unit: hertz
        #expect(Measurement("1Hz") == 1.measured(in: .hertz))
        #expect(try Measurement("1nHz") == 1e-9.measured(in: .hertz).convert(to: .nanohertz))
        #expect(try Measurement("1μHz") == 1e-6.measured(in: .hertz).convert(to: .microhertz))
        #expect(try Measurement("1mHz") == 0.001.measured(in: .hertz).convert(to: .millihertz))
        #expect(try Measurement("1kHz") == 1000.measured(in: .hertz).convert(to: .kilohertz))
        #expect(try Measurement("1MHz") == 1e6.measured(in: .hertz).convert(to: .megahertz))
        #expect(try Measurement("1GHz") == 1e9.measured(in: .hertz).convert(to: .gigahertz))
        #expect(try Measurement("1THz") == 1e12.measured(in: .hertz).convert(to: .terahertz))
    }

    @Test func illuminance() throws {
        // Base unit: lux
        #expect(Measurement("1lx") == 1.measured(in: .lux))
        #expect(try Measurement("1fc") == 10.76.measured(in: .lux).convert(to: .footCandle))
        #expect(try Measurement("1phot") == 10000.measured(in: .lux).convert(to: .phot))
    }

    @Test func inductance() {
        // Base unit: henry
        #expect(Measurement("1H") == 1.measured(in: .henry))
    }

    @Test func length() throws {
        // Base unit: meter
        #expect(Measurement("1m") == 1.measured(in: .meter))
        #expect(try Measurement("1pm") == 1e-12.measured(in: .meter).convert(to: .picometer))
        #expect(try Measurement("1nm") == 1e-9.measured(in: .meter).convert(to: .nanoometer))
        #expect(try Measurement("1μm") == 1e-6.measured(in: .meter).convert(to: .micrometer))
        #expect(try Measurement("1mm") == 0.001.measured(in: .meter).convert(to: .millimeter))
        #expect(try Measurement("1cm") == 0.01.measured(in: .meter).convert(to: .centimeter))
        #expect(try Measurement("1dm") == 10.measured(in: .meter).convert(to: .decameter))
        #expect(try Measurement("1hm") == 100.measured(in: .meter).convert(to: .hectometer))
        #expect(try Measurement("1km") == 1000.measured(in: .meter).convert(to: .kilometer))
        #expect(try Measurement("1Mm") == 1e6.measured(in: .meter).convert(to: .megameter))
        #expect(try Measurement("1in") == 0.0254.measured(in: .meter).convert(to: .inch))
        #expect(try Measurement("1ft") == 0.3048.measured(in: .meter).convert(to: .foot))
        #expect(try Measurement("1yd") == 0.9144.measured(in: .meter).convert(to: .yard))
        #expect(try Measurement("1mi") == 1609.344.measured(in: .meter).convert(to: .mile))
        #expect(try Measurement("1smi") == 10000.measured(in: .meter).convert(to: .scandanavianMile))
        #expect(try Measurement("1NM") == 1852.measured(in: .meter).convert(to: .nauticalMile))
        #expect(try Measurement("1fathom") == 1.8288.measured(in: .meter).convert(to: .fathom))
        #expect(try Measurement("1furlong") == 201.168.measured(in: .meter).convert(to: .furlong))
        #expect(try Measurement("1au") == 1.495978707e11.measured(in: .meter).convert(to: .astronomicalUnit))
        #expect(try Measurement("1ly") == 9.4607304725808e15.measured(in: .meter).convert(to: .lightyear))
        #expect(try Measurement("1pc") == 3.0856775814913673e16.measured(in: .meter).convert(to: .parsec))
    }

    @Test func luminousIntensity() {
        // Base unit: candela
        #expect(Measurement("1cd") == 1.measured(in: .candela))
    }

    @Test func luminousFlux() {
        // Base unit: lumen
        #expect(Measurement("1lm") == 1.measured(in: .lumen))
    }

    @Test func magneticFlux() {
        // Base unit: weber
        #expect(Measurement("1Wb") == 1.measured(in: .weber))
    }

    @Test func magneticFluxDensity() {
        // Base unit: tesla
        #expect(Measurement("1T") == 1.measured(in: .tesla))
    }

    @Test func mass() throws {
        // Base unit: kilogram
        #expect(Measurement("1kg") == 1.measured(in: .kilogram))
        #expect(try Measurement("1pg") == 1e-15.measured(in: .kilogram).convert(to: .picogram))
        #expect(try Measurement("1ng") == 1e-12.measured(in: .kilogram).convert(to: .nanogram))
        #expect(try Measurement("1μg") == 1e-9.measured(in: .kilogram).convert(to: .microgram))
        #expect(try Measurement("1mg") == 1e-6.measured(in: .kilogram).convert(to: .milligram))
        #expect(try Measurement("1cg") == 0.00001.measured(in: .kilogram).convert(to: .centigram))
        #expect(try Measurement("1dg") == 0.0001.measured(in: .kilogram).convert(to: .decigram))
        #expect(try Measurement("1g") == 0.001.measured(in: .kilogram).convert(to: .gram))
        #expect(try Measurement("1t") == 1000.measured(in: .kilogram).convert(to: .metricTon))
        #expect(try Measurement("1ct") == 0.0002.measured(in: .kilogram).convert(to: .carat))
        #expect(try Measurement("1oz") == 0.028349523125.measured(in: .kilogram).convert(to: .ounce))
        #expect(try Measurement("1lb") == 0.45359237.measured(in: .kilogram).convert(to: .pound))
        #expect(try Measurement("1st") == 6.35029318.measured(in: .kilogram).convert(to: .stone))
        #expect(try Measurement("1ton") == 907.18474.measured(in: .kilogram).convert(to: .shortTon))
        #expect(try Measurement("1troyOunces") == 0.0311034768.measured(in: .kilogram).convert(to: .troyOunces))
        #expect(try Measurement("1slug") == 14.5939.measured(in: .kilogram).convert(to: .slug))
    }

    @Test func power() throws {
        // Base unit: watt
        #expect(Measurement("1W") == 1.measured(in: .watt))
        #expect(try Measurement("1fW") == 1e-15.measured(in: .watt).convert(to: .femptowatt))
        #expect(try Measurement("1pW") == 1e-12.measured(in: .watt).convert(to: .picowatt))
        #expect(try Measurement("1nW") == 1e-9.measured(in: .watt).convert(to: .nanowatt))
        #expect(try Measurement("1μW") == 1e-6.measured(in: .watt).convert(to: .microwatt))
        #expect(try Measurement("1mW") == 0.001.measured(in: .watt).convert(to: .milliwatt))
        #expect(try Measurement("1kW") == 1000.measured(in: .watt).convert(to: .kilowatt))
        #expect(try Measurement("1MW") == 1e6.measured(in: .watt).convert(to: .megawatt))
        #expect(try Measurement("1GW") == 1e9.measured(in: .watt).convert(to: .gigawatt))
        #expect(try Measurement("1TW") == 1e12.measured(in: .watt).convert(to: .terawatt))
        #expect(try Measurement("1hp") == 745.6998715822702.measured(in: .watt).convert(to: .horsepower))
        #expect(try Measurement("1TR") == 3516.853.measured(in: .watt).convert(to: .tonRefrigeration))
    }

    @Test func pressure() throws {
        // Base unit: pascal
        #expect(Measurement("1Pa") == 1.measured(in: .pascal))
        #expect(try Measurement("1hPa") == 100.measured(in: .pascal).convert(to: .hectopascal))
        #expect(try Measurement("1kPa") == 1000.measured(in: .pascal).convert(to: .kilopascal))
        #expect(try Measurement("1MPa") == 1e6.measured(in: .pascal).convert(to: .megapascal))
        #expect(try Measurement("1GPa") == 1e9.measured(in: .pascal).convert(to: .gigapascal))
        #expect(try Measurement("1bar") == 100_000.measured(in: .pascal).convert(to: .bar))
        #expect(try Measurement("1mbar") == 100.measured(in: .pascal).convert(to: .millibar))
        #expect(try Measurement("1atm") == 101_325.measured(in: .pascal).convert(to: .atmosphere))
        #expect(try Measurement("1mmhg") == 133.322387415.measured(in: .pascal).convert(to: .millimeterOfMercury))
        #expect(try Measurement("1cmhg") == 1333.22387415.measured(in: .pascal).convert(to: .centimeterOfMercury))
        #expect(try Measurement("1inhg") == 3386.389.measured(in: .pascal).convert(to: .inchOfMercury))
        #expect(try Measurement("1cmH₂0") == 98.0665.measured(in: .pascal).convert(to: .centimeterOfWater))
        #expect(try Measurement("1inH₂0") == 249.082.measured(in: .pascal).convert(to: .inchOfWater))
    }

    @Test func resistance() throws {
        // Base unit: ohm
        #expect(Measurement("1Ω") == 1.measured(in: .ohm))
        #expect(try Measurement("1μΩ") == 1e-6.measured(in: .ohm).convert(to: .microohm))
        #expect(try Measurement("1mΩ") == 0.001.measured(in: .ohm).convert(to: .milliohm))
        #expect(try Measurement("1kΩ") == 1000.measured(in: .ohm).convert(to: .kiloohm))
        #expect(try Measurement("1MΩ") == 1e6.measured(in: .ohm).convert(to: .megaohm))
    }

    @Test func solidAngle() {
        // Base unit: steridian
        #expect(Measurement("1sr") == 1.measured(in: .steradian))
    }

    @Test func temperature() throws {
        // Base unit: kelvin
        #expect(Measurement("1K") == 1.measured(in: .kelvin))
        #expect(try Measurement("1°C") == (273.15.measured(in: .kelvin) + 1.measured(in: .kelvin)).convert(to: .celsius))
        // 1°F expressed in kelvin, within the test's margin of error: (1 - 32) * 5 / 9 + 273.15
        try expectEqual(#require(Measurement("1°F")), 255.927778.measured(in: .kelvin).convert(to: .fahrenheit), accuracy: 0.0001)
        #expect(try Measurement("1°R") == (5.0 / 9.0).measured(in: .kelvin).convert(to: .rankine))
    }

    @Test func time() throws {
        // Base unit: second
        #expect(Measurement("1s") == 1.measured(in: .second))
        #expect(try Measurement("1ns") == 1e-9.measured(in: .second).convert(to: .nanosecond))
        #expect(try Measurement("1μs") == 1e-6.measured(in: .second).convert(to: .microsecond))
        #expect(try Measurement("1ms") == 0.001.measured(in: .second).convert(to: .millisecond))
        #expect(try Measurement("1min") == 60.measured(in: .second).convert(to: .minute))
        #expect(try Measurement("1hr") == 3600.measured(in: .second).convert(to: .hour))
        #expect(try Measurement("1d") == 86400.measured(in: .second).convert(to: .day))
        #expect(try Measurement("1week") == 604_800.measured(in: .second).convert(to: .week))
        #expect(try Measurement("1yr") == 31_557_600.measured(in: .second).convert(to: .year))
    }

    @Test func velocity() throws {
        // Base unit: meter / second
        #expect(try Measurement("1knot") == 0.514444.measured(in: .meter / .second).convert(to: .knots))
    }

    @Test func volume() throws {
        // Base unit: meter^3
        #expect(try Measurement("1L") == 0.001.measured(in: .meter * .meter * .meter).convert(to: .liter))
        #expect(try Measurement("1mL") == 1e-6.measured(in: .meter * .meter * .meter).convert(to: .milliliter))
        #expect(try Measurement("1cL") == 1e-5.measured(in: .meter * .meter * .meter).convert(to: .centiliter))
        #expect(try Measurement("1dL") == 1e-4.measured(in: .meter * .meter * .meter).convert(to: .deciliter))
        #expect(try Measurement("1kL") == 1.measured(in: .meter * .meter * .meter).convert(to: .kiloliter))
        #expect(try Measurement("1ML") == 1000.measured(in: .meter * .meter * .meter).convert(to: .megaliter))

        #expect(try Measurement("1tsp") == 4.92892159375e-6.measured(in: .meter * .meter * .meter).convert(to: .teaspoon))
        #expect(try Measurement("1tbsp") == 14.7867647812e-6.measured(in: .meter * .meter * .meter).convert(to: .tablespoon))
        #expect(try Measurement("1fl_oz") == 29.5735295625e-6.measured(in: .meter * .meter * .meter).convert(to: .fluidOunce))
        #expect(try Measurement("1cup") == 236.5882365e-6.measured(in: .meter * .meter * .meter).convert(to: .cup))
        #expect(try Measurement("1pt") == 473.176473e-6.measured(in: .meter * .meter * .meter).convert(to: .pint))
        #expect(try Measurement("1qt") == 9.46352946e-4.measured(in: .meter * .meter * .meter).convert(to: .quart))
        #expect(try Measurement("1gal") == 0.003785411784.measured(in: .meter * .meter * .meter).convert(to: .gallon))

        #expect(try Measurement("1drypt") == 5.506104713575e-4.measured(in: .meter * .meter * .meter).convert(to: .dryPint))
        #expect(try Measurement("1dryqt") == 1.101220942715e-3.measured(in: .meter * .meter * .meter).convert(to: .dryQuart))
        #expect(try Measurement("1pk") == 8.80976754172e-3.measured(in: .meter * .meter * .meter).convert(to: .peck))
        #expect(try Measurement("1bu") == 0.035239070167.measured(in: .meter * .meter * .meter).convert(to: .bushel))

        #expect(try Measurement("1ifl_oz") == 28.4130625e-6.measured(in: .meter * .meter * .meter).convert(to: .imperialFluidOunce))
        #expect(try Measurement("1icup") == 197.15686375e-6.measured(in: .meter * .meter * .meter).convert(to: .imperialCup))
        #expect(try Measurement("1ipt") == 568.26125e-6.measured(in: .meter * .meter * .meter).convert(to: .imperialPint))
        #expect(try Measurement("1iqt") == 1.1365225e-3.measured(in: .meter * .meter * .meter).convert(to: .imperialQuart))
        #expect(try Measurement("1igal") == 0.00454609.measured(in: .meter * .meter * .meter).convert(to: .imperialGallon))
        #expect(try Measurement("1ipk") == 9.09218e-3.measured(in: .meter * .meter * .meter).convert(to: .imperialPeck))
        #expect(try Measurement("1mcup") == 0.00025.measured(in: .meter * .meter * .meter).convert(to: .metricCup))
    }
}
