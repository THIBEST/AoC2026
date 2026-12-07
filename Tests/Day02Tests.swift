import Testing

struct Day02Tests {
    @Test func testPart1() {
        let testInput1 = "roygbv"
        let testInput2 = "vbgyor"
        let testInput3 = "vvvvvv"

        var day = Day02(input: testInput1)
        #expect(day.part1() == 11)
        day = Day02(input: testInput2)
        #expect(day.part1() == 30)
        day = Day02(input: testInput3)
        #expect(day.part1() == 35)
    }

    @Test func testPart2() {
        let testInput1 = "vrvbvg"
        let testInput2 = "groovyyoyo"
        let testInput3 = "roygbvroygbvroygbv"

        var day = Day02(input: testInput1)
        #expect(day.part2() == 33)
        day = Day02(input: testInput2)
        #expect(day.part2() == 55)
        day = Day02(input: testInput3)
        #expect(day.part2() == 103)
    }
}
