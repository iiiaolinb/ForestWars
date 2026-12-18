import Foundation

final class GameFieldSizeStore {
    let rowRange = 2...10
    let columnRange = 2...5
    
    private let rowsKey = "gameFieldRows"
    private let columnsKey = "gameFieldColumns"
    private let defaultRows = 8
    private let defaultColumns = 4
    
    var rows: Int {
        get { sanitized(UserDefaults.standard.object(forKey: rowsKey) as? Int, default: defaultRows, range: rowRange) }
        set { UserDefaults.standard.set(sanitized(newValue, default: defaultRows, range: rowRange), forKey: rowsKey) }
    }
    
    var columns: Int {
        get { sanitized(UserDefaults.standard.object(forKey: columnsKey) as? Int, default: defaultColumns, range: columnRange) }
        set { UserDefaults.standard.set(sanitized(newValue, default: defaultColumns, range: columnRange), forKey: columnsKey) }
    }
    
    private func sanitized(_ value: Int?, default defaultValue: Int, range: ClosedRange<Int>) -> Int {
        guard let value, range.contains(value) else { return defaultValue }
        return value
    }
}
