struct Day04: AdventDay {
    static let day = 4

    private static let colors = ["r", "o", "y", "g", "b", "v"]
    private let input: String

    init(input: String) {
        self.input = input
    }

    private func findShortestRepeatingPattern(in str: String) -> String {
        guard !str.isEmpty else { return "" }

        let chars = Array(str)
        let strLen = chars.count

        for patternLen in 1...strLen {
            var pattern = Array(chars[0..<patternLen])
            var isMatch = true

            for i in patternLen..<strLen {
                let patternIndex = i % patternLen
                let expected = pattern[patternIndex]
                let current = chars[i]

                if expected == "?" {
                    pattern[patternIndex] = current
                } else if current != "?" && current != expected {
                    isMatch = false
                    break
                }
            }

            if isMatch {
                return String(pattern)
            }
        }

        return str
    }

    func part1() -> Int {
        return input.lines.reduce(0) {
            $0 + findShortestRepeatingPattern(in: $1).count
        }

    }

    func part2() -> Int {
        return findShortestRepeatingPattern(in: input.condensed).count
    }
}
