import Testing

struct Day03Tests {
    let testInputAngles = """
        #...#
        .....
        .....
        .....
        #...#
        """

    @Test func testPart1() {
        var day = Day03(input: testInputAngles)
        #expect(day.part1() == 1)

        let testInput2 = """
            .#..#
            .....
            .....
            .#..#
            .....
            """
        day = Day03(input: testInput2)
        #expect(day.part1() == 1)

        let testInput3 = """
            .#..#
            .....
            .....
            .#..#
            .....
            """
        day = Day03(input: testInput3)
        #expect(day.part1() == 1)

        let testInput4 = """
            #.###
            .##.#
            ##.##
            .#.#.
            .##.#
            """
        day = Day03(input: testInput4)
        #expect(day.part1() == 1)

        let testInput5 = """
            #..#
            .##.
            .##.
            #..#
            """
        day = Day03(input: testInput5)
        #expect(day.part1() == 2)

        let testInput6 = """
            #...#
            .....
            ..#.#
            .....
            #.#.#
            """
        day = Day03(input: testInput6)
        #expect(day.part1() == 2)

        let testInput7 = """
            #...#..
            .......
            ..#...#
            .......
            #...#..
            .......
            ..#...#
            """
        day = Day03(input: testInput7)
        #expect(day.part1() == 2)

        let testInput8 = """
            .##..
            .##.#
            .....
            #.##.
            ..##.
            """
        day = Day03(input: testInput8)
        #expect(day.part1() == 2)

        let testInput9 = """
            #.#.#
            .....
            #.#.#
            .....
            #.#.#
            """

        day = Day03(input: testInput9)
        #expect(day.part1() == 5)

        let testInput10 = """
            #####
            #####
            #####
            #####
            #####
            """
        day = Day03(input: testInput10)
        #expect(day.part1() == 30)
    }

    @Test func testPart2() {
        var day = Day03(input: testInputAngles)
        let res = day.part2()
        print("res \(res)")
        #expect(res == 1)

        let testInput2 = """
            .#...
            ....#
            .....
            #....
            ...#.
            """
        day = Day03(input: testInput2)
        #expect(day.part2() == 1)

        let testInput3 = """
            ..#..
            .....
            #...#
            .....
            ..#..
            """
        day = Day03(input: testInput3)
        #expect(day.part2() == 1)

        let testInput4 = """
            ....#..
            .......
            #......
            .......
            ......#
            .......
            ..#....
            """
        day = Day03(input: testInput4)
        #expect(day.part2() == 1)

        let testInput5 = """
            #..#..#
            .......
            .......
            #..#..#
            .......
            .......
            #..#..#
            """
        day = Day03(input: testInput5)
        #expect(day.part2() == 6)

        let testInput6 = """
            ..#....
            ....#..
            .#....#
            ...#...
            #....#.
            ..#....
            ....#..
            """
        day = Day03(input: testInput6)
        #expect(day.part2() == 6)

        let testInput7 = """
            #.###
            .##.#
            ##.##
            .#.#.
            .##.#
            """
        day = Day03(input: testInput7)
        #expect(day.part2() == 5)

        let testInput8 = """
            #######
            #######
            #######
            #######
            #######
            #######
            #######
            """
        day = Day03(input: testInput8)
        #expect(day.part2() == 196)
    }
}
