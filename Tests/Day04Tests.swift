import Testing

struct Day04Tests {
    @Test func testPart1() {
        let testInput = """
            rgbrgbrgbr
            ?rv
            o??v???y
            ??bg?v??
            ??b?????
            ???
            """
        let day = Day04(input: testInput)
        #expect(day.part1() == 16)
    }

    @Test func testPart2() {
        let testInput = """
            rro??
            ?g
            ?g???
            ??r?????
            ??g?
            ??
            yy?v?o
            ???v
            b?g??
            ?y??v?or
            ????r?o
            ??
            ?????
            ?r??v?r
            """
        let day = Day04(input: testInput)
        #expect(day.part2() == 16)
    }
}
