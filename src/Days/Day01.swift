import Foundation

struct Day01: AdventDay {
    static let day = 1

    private let numbers: [Int]

    init(input: String) {
        self.numbers = input.lines.compactMap { Int($0) }
    }

    func part1() -> Int {
        return
            numbers
            .reduce(into: [:]) { res, number in res[number, default: 0] += 1 }
            .sorted { $0.value > $1.value }
            .prefix(3)
            .reduce(1) { $0 * $1.key }
    }

    func part2() -> Int {
        return
            numbers
            .reduce(into: [:]) { res, number in res[number, default: 0] += 1 }
            .sorted { $0.value > $1.value }
            .suffix(3)
            .reduce(1) { $0 * $1.key }
    }
}
