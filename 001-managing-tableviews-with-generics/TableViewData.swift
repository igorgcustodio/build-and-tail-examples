/// Stores ordered sections and provides lookups for the sections a table view displays.
///
/// `W` is the section type and `U` is the row type.
///
/// ```swift
/// enum SectionKind: TableViewEnumType {
///     case main
///     case details
/// }
///
/// enum RowKind: TableViewEnumType {
///     case text(String)
///     case action(title: String)
/// }
///
/// let data = TableViewData<SectionKind, RowKind>()
/// let main = TableViewData<SectionKind, RowKind>.DataSection(
///     rows: [.text("Welcome"), .action(title: "Continue")],
///     type: .main,
///     visible: true
/// )
/// let details = TableViewData<SectionKind, RowKind>.DataSection(
///     rows: [.text("More information")],
///     type: .details
/// )
/// data.add(sections: main, details)
/// details.visible = true
/// ```
open class TableViewData<W: TableViewEnumType, U: TableViewEnumType> {
    public typealias DataSection = TableViewDataSection<W, U>

    public init() {}

    public private(set) var sections: [DataSection] = []

    /// Count of all sections.
    public var sectionCount: Int {
        sections.count
    }

    /// Count of all visible sections.
    public var visibleSectionCount: Int {
        visibleSections.count
    }

    /// Visible sections in their original order.
    public var visibleSections: [DataSection] {
        sections.filter(\.visible)
    }

    public func sectionIndex(for sectionType: W) -> Int {
        for (index, section) in visibleSections.enumerated() where section.type == sectionType {
            return index
        }
        return -1
    }

    public func sectionType(at section: Int) -> W {
        visibleSections[section].type
    }

    public func rowType(in section: Int, in row: Int) -> U {
        visibleSections[section].rows[row]
    }

    public func add(sections: DataSection...) {
        add(sections: sections)
    }

    public func add(sections: [DataSection]) {
        self.sections.append(contentsOf: sections)
    }

    public func insert(section: DataSection, at index: Int) {
        sections.insert(section, at: index)
    }

    public func remove(sectionAt index: Int) {
        sections.remove(at: index)
    }

    public func remove(in section: Int, in row: Int) {
        sections[section].rows.remove(at: row)
    }

    public func clearData() {
        sections.removeAll()
    }
}

public protocol TableViewEnumType: EquatableAssociateValue {}

/// Holds the rows and visibility of a section of type `S` with rows of type `R`.
public class TableViewDataSection<S: TableViewEnumType, R: TableViewEnumType> {
    public var rows: [R]
    public let type: S
    public var visible: Bool

    public init(rows: [R], type: S, visible: Bool = false) {
        self.rows = rows
        self.type = type
        self.visible = visible
    }
}
