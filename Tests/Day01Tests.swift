import Testing

struct Day01Tests {
    let testInput = """
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
        """

    @Test func testPart1() {
        let day = Day01(input: testInput)
        #expect(day.part1() == 186276)
    }

    @Test func testPart2() {
        let day = Day01(input: testInput)
        #expect(day.part2() == 193050)
    }
}
