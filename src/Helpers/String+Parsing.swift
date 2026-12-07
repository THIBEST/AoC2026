import Foundation

extension String {
    /// Splits the string into non-empty lines
    var lines: [String] {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
            .components(separatedBy: .newlines)
    }
    
    /// Splits the string into blocks separated by blank lines (\n\n)
    var blocks: [String] {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
            .components(separatedBy: "\n\n")
    }
    
    /// Extracts all integers (including negative numbers) from a line or block
    var integers: [Int] {
        self.matches(of: /-?\d+/).compactMap { Int($0.output) }
    }
}
