import Foundation

extension String {
    /// Splits the string into non-empty lines, trimming outer whitespace and newlines.
    var lines: [String] {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
            .split(whereSeparator: \.isNewline)
            .map(String.init)
    }

    /// Trims outer whitespace and removes all interior newlines.
    var condensed: String {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
            .filter { !$0.isNewline }
    }
}
