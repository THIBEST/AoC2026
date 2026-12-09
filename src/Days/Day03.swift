struct Day03: AdventDay {
    static let day = 3

    private let positionsWithTreeByRow: [[Point]]
    private let allPointsWithTrees: Set<Point>

    init(input: String) {
        positionsWithTreeByRow =
            input.lines.enumerated().map {
                row,
                line in
                line.enumerated().compactMap { col, char in
                    char == "#" ? Point(x: col, y: row) : nil
                }
            }
        allPointsWithTrees = Set(positionsWithTreeByRow.joined())
    }

    func part1() -> Int {
        positionsWithTreeByRow.reduce(into: 0) { total, rowPositions in
            for (i, current) in rowPositions.enumerated() {
                for next in rowPositions.dropFirst(i + 1) {
                    let sideLength = next.x - current.x
                    let bottomRow = current.y + sideLength

                    let bottomLeftPoint = Point(x: current.x, y: bottomRow)
                    let bottomRightPoint = Point(x: next.x, y: bottomRow)

                    if allPointsWithTrees.contains(bottomLeftPoint),
                        allPointsWithTrees.contains(bottomRightPoint)
                    {
                        total += 1
                    }
                }
            }
        }
    }

    func part2() -> Int {
        positionsWithTreeByRow.enumerated().reduce(into: 0) { total, element in
            let (rowIndex, rowPositions) = element

            for current in rowPositions {
                for nextLine in positionsWithTreeByRow.dropFirst(rowIndex + 1) {
                    for next in nextLine {
                        guard next.x <= current.x else { break }

                        let deltaX = current.x - next.x
                        let deltaY = next.y - current.y

                        let bottomPoint = Point(
                            x: next.x + deltaY,
                            y: next.y + deltaX
                        )
                        let rightPoint = Point(
                            x: current.x + deltaY,
                            y: current.y + deltaX
                        )

                        if allPointsWithTrees.contains(bottomPoint),
                            allPointsWithTrees.contains(rightPoint)
                        {
                            total += 1
                        }
                    }
                }
            }
        }
    }
}
