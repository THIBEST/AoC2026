import Foundation

protocol AdventDay {
    static var day: Int { get }
    init(input: String)
    func part1() -> Int
    func part2() -> Int
}

extension AdventDay {
    // Automatically loads Inputs/day01.txt, Inputs/day02.txt, etc.
    init() {
        let filename = String(format: "Day%02d.txt", Self.day)
        let url = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()  // Core/
            .deletingLastPathComponent()  // App source folder
            .deletingLastPathComponent()  // Root project folder
            .appendingPathComponent("Inputs")
            .appendingPathComponent(filename)

        let input = (try? String(contentsOf: url, encoding: .utf8)) ?? ""
        self.init(input: input)
    }

    private func _run(partNb: Int) {
        let start = Date()
        let ans = partNb == 1 ? part1() : part2()
        let time = String(format: "%.3f", Date().timeIntervalSince(start))
        print("Day \(Self.day) - Part \(partNb): \(ans) (\(time)s)")
    }

    func run() {
        _run(partNb: 1)
        _run(partNb: 2)
    }
}
