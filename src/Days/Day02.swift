import Foundation

struct Day02: AdventDay {
    static let day = 2

    private static let alphabet = "roygbv"

    private let input: String
    private let length: Int
    private let positions: [Character: Int]

    init(input: String) {
        self.input = input
        length = Self.alphabet.count
        positions = Dictionary(
            uniqueKeysWithValues: Self.alphabet.enumerated().map {
                [length] index, char in
                (char, index == 0 ? length : index)
            }
        )
    }

    private func calcDist(text: some Sequence<Character>) -> Int {
        var currentPos = 0

        return text.reduce(0) { total, char in
            guard let newPos = positions[char] else { return total }
            let dist = (newPos - currentPos + length) % length
            currentPos = newPos
            return total + (dist == 0 ? length : dist)
        }
    }

    func part1() -> Int {
        return calcDist(text: input)
    }

    func part2() -> Int {
        let sorted =
            input.sorted {
                (positions[$0] ?? Int.min) > (positions[$1] ?? Int.min)
            }
        return calcDist(text: sorted)
    }
}
