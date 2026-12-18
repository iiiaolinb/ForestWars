import UIKit

class SettingsScreenVC: UIViewController {
    
    private let fieldSize: GameFieldSizeStore
    private let fieldSizeCellID = "fieldSizeCell"
    
    init(fieldSize: GameFieldSizeStore) {
        self.fieldSize = fieldSize
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .insetGrouped)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: fieldSizeCellID)
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = LocalizedStrings.settingsTitle
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .close,
            target: self,
            action: #selector(closeButtonTapped)
        )
        
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func fieldSizeText() -> NSAttributedString {
        let prefix = NSAttributedString(
            string: LocalizedStrings.fieldSizeTitle,
            attributes: [
                .font: UIFont.systemFont(ofSize: 17),
                .foregroundColor: UIColor.label
            ]
        )
        let size = NSAttributedString(
            string: "\(fieldSize.rows) x \(fieldSize.columns)",
            attributes: [
                .font: UIFont.italicSystemFont(ofSize: 17),
                .foregroundColor: UIColor.systemGray
            ]
        )
        let result = NSMutableAttributedString(attributedString: prefix)
        result.append(size)
        return result
    }
    
    @objc private func closeButtonTapped() {
        print("SettingsScreenVC: Закрытие экрана настроек")
        dismiss(animated: true)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if isBeingDismissed {
            print("SettingsScreenVC: Экран настроек будет закрыт")
        }
    }
    
    deinit {
        print("SettingsScreenVC: Экран настроек деинициализирован")
    }
}

// MARK: - UITableViewDataSource
extension SettingsScreenVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: fieldSizeCellID, for: indexPath)
        var configuration = cell.defaultContentConfiguration()
        configuration.attributedText = fieldSizeText()
        configuration.textProperties.numberOfLines = 2
        configuration.textProperties.adjustsFontSizeToFitWidth = true
        configuration.textProperties.minimumScaleFactor = 0.7
        cell.contentConfiguration = configuration
        cell.accessoryType = .disclosureIndicator
        return cell
    }
}

// MARK: - UITableViewDelegate
extension SettingsScreenVC: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let picker = FieldSizePickerVC(fieldSize: fieldSize)
        picker.delegate = self
        present(picker, animated: true)
    }
}

// MARK: - FieldSizePickerDelegate
extension SettingsScreenVC: FieldSizePickerDelegate {
    func fieldSizePicker(_ picker: FieldSizePickerVC, didSaveRows rows: Int, columns: Int) {
        fieldSize.rows = rows
        fieldSize.columns = columns
        tableView.reloadData()
    }
}
