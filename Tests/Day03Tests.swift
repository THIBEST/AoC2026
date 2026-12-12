import Testing

struct Day03Tests {
    struct TestCase: Sendable, CustomTestStringConvertible {
        let name: String
        let grid: String
        let expected: Int

        var testDescription: String { "\(name) (attendu: \(expected))" }
    }

    static let gridAngles = """
        #...#
        .....
        .....
        .....
        #...#
        """

    // MARK: - Part 1

    static let part1Cases: [TestCase] = [
        TestCase(name: "Angles", grid: gridAngles, expected: 1),
        TestCase(
            name: "Offset square",
            grid: """
                .#..#
                .....
                .....
                .#..#
                .....
                """,
            expected: 1
        ),
        TestCase(
            name: "Small square",
            grid: """
                .....
                .....
                .##..
                .##..
                .....
                """,
            expected: 1
        ),
        TestCase(
            name: "Dense grid 1",
            grid: """
                #.###
                .##.#
                ##.##
                .#.#.
                .##.#
                """,
            expected: 1
        ),
        TestCase(
            name: "Small square in a big one",
            grid: """
                #..#
                .##.
                .##.
                #..#
                """,
            expected: 2
        ),
        TestCase(
            name: "Mixed grid",
            grid: """
                #...#
                .....
                ..#.#
                .....
                #.#.#
                """,
            expected: 2
        ),
        TestCase(
            name: "Big grid 7x7",
            grid: """
                #...#..
                .......
                ..#...#
                .......
                #...#..
                .......
                ..#...#
                """,
            expected: 2
        ),
        TestCase(
            name: "Dense grid 2",
            grid: """
                .##..
                .##.#
                .....
                #.##.
                ..##.
                """,
            expected: 2
        ),
        TestCase(
            name: "Multiple 3x3 squares",
            grid: """
                #.#.#
                .....
                #.#.#
                .....
                #.#.#
                """,
            expected: 5
        ),
        TestCase(
            name: "Full grid",
            grid: """
                #####
                #####
                #####
                #####
                #####
                """,
            expected: 30
        ),
    ]

    @Test("Part 1", arguments: part1Cases)
    func testPart1(testCase: TestCase) {
        let day = Day03(input: testCase.grid)
        #expect(day.part1() == testCase.expected)
    }

    // MARK: - Part 2

    static let part2Cases: [TestCase] = [
        TestCase(name: "Angles", grid: gridAngles, expected: 1),
        TestCase(
            name: "Offset diamond",
            grid: """
                .#...
                ....#
                .....
                #....
                ...#.
                """,
            expected: 1
        ),
        TestCase(
            name: "Centred diamond",
            grid: """
                ..#..
                .....
                #...#
                .....
                ..#..
                """,
            expected: 1
        ),
        TestCase(
            name: "4x4 diamond in 7x7 grid",
            grid: """
                ....#..
                .......
                #......
                .......
                ......#
                .......
                ..#....
                """,
            expected: 1
        ),
        TestCase(
            name: "Multiple 4x4 diamonds (squares) in a 7x7 grid",
            grid: """
                #..#..#
                .......
                .......
                #..#..#
                .......
                .......
                #..#..#
                """,
            expected: 6
        ),
        TestCase(
            name: "Dense grid",
            grid: """
                ..#....
                ....#..
                .#....#
                ...#...
                #....#.
                ..#....
                ....#..
                """,
            expected: 6
        ),
        TestCase(
            name: "Very dense grid",
            grid: """
                #.###
                .##.#
                ##.##
                .#.#.
                .##.#
                """,
            expected: 5
        ),
        TestCase(
            name: "Full grid",
            grid: """
                #######
                #######
                #######
                #######
                #######
                #######
                #######
                """,
            expected: 196
        )
    ]
    
    @Test("Part 2", arguments: part2Cases)
    func testPart2(testCase: TestCase) {
        let day = Day03(input: testCase.grid)
        #expect(day.part2() == testCase.expected)
    }
}
