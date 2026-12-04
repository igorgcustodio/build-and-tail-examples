import UIKit

final class SettingsDataSource: NSObject, UITableViewDataSource {
    private enum Section: TableViewEnumType {
        case general
        case advanced
    }

    private enum Row: TableViewEnumType {
        case text(String)
        case navigation(title: String)
    }

    private typealias Data = TableViewData<Section, Row>

    private let data = Data()
    private let advanced = Data.DataSection(
        rows: [.navigation(title: "Diagnostics")],
        type: .advanced
    )

    override init() {
        super.init()

        let general = Data.DataSection(
            rows: [.text("Version 1.0"), .navigation(title: "Appearance")],
            type: .general,
            visible: true
        )
        data.add(sections: general, advanced)
    }

    func setShowsAdvancedSettings(_ showsAdvanced: Bool, in tableView: UITableView) {
        advanced.visible = showsAdvanced
        tableView.reloadData()
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        data.visibleSectionCount
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        data.visibleSections[section].rows.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch data.rowType(in: indexPath.section, in: indexPath.row) {
        case .text(let title):
            let cell = tableView.dequeueReusableCell(withIdentifier: "TextCell")
                ?? UITableViewCell(style: .default, reuseIdentifier: "TextCell")
            cell.textLabel?.text = title
            cell.selectionStyle = .none
            return cell
        case .navigation(let title):
            let cell = tableView.dequeueReusableCell(withIdentifier: "NavigationCell")
                ?? UITableViewCell(style: .default, reuseIdentifier: "NavigationCell")
            cell.textLabel?.text = title
            cell.accessoryType = .disclosureIndicator
            return cell
        }
    }
}
