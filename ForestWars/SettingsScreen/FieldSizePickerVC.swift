import UIKit

protocol FieldSizePickerDelegate: AnyObject {
    func fieldSizePicker(_ picker: FieldSizePickerVC, didSaveRows rows: Int, columns: Int)
}

final class FieldSizePickerVC: HalfSheetViewController {
    
    weak var delegate: FieldSizePickerDelegate?
    
    private let rowValues: [Int]
    private let columnValues: [Int]
    private var selectedRows: Int
    private var selectedColumns: Int
    
    private let rowsPicker = UIPickerView()
    private let columnsPicker = UIPickerView()
    
    private let saveButton: ButtonAssistent = {
        let button = ButtonAssistent(
            title: LocalizedStrings.saveButtonTitle,
            imageName: Constants.SystemImages.saveIcon,
            color: Constants.Colors.buttonBackground
        )
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    init(fieldSize: GameFieldSizeStore) {
        rowValues = Array(fieldSize.rowRange)
        columnValues = Array(fieldSize.columnRange)
        selectedRows = fieldSize.rows
        selectedColumns = fieldSize.columns
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        selectCurrentValues()
    }
    
    override func setupContent(in contentView: UIView) {
        rowsPicker.dataSource = self
        rowsPicker.delegate = self
        columnsPicker.dataSource = self
        columnsPicker.delegate = self
        
        let rowsColumn = makeColumn(title: LocalizedStrings.rowsCountTitle, picker: rowsPicker)
        let columnsColumn = makeColumn(title: LocalizedStrings.columnsCountTitle, picker: columnsPicker)
        
        let pickersRow = UIStackView(arrangedSubviews: [rowsColumn, columnsColumn])
        pickersRow.axis = .horizontal
        pickersRow.alignment = .fill
        pickersRow.distribution = .fillEqually
        pickersRow.spacing = 12
        pickersRow.translatesAutoresizingMaskIntoConstraints = false
        
        saveButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        
        contentView.addSubview(pickersRow)
        contentView.addSubview(saveButton)
        
        NSLayoutConstraint.activate([
            pickersRow.topAnchor.constraint(equalTo: contentView.topAnchor),
            pickersRow.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            pickersRow.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            saveButton.topAnchor.constraint(equalTo: pickersRow.bottomAnchor, constant: 12),
            saveButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            saveButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            saveButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    private func makeColumn(title: String, picker: UIPickerView) -> UIStackView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 2
        titleLabel.setContentHuggingPriority(.required, for: .vertical)
        titleLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        
        picker.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
        picker.setContentHuggingPriority(.defaultLow, for: .vertical)
        
        let stack = UIStackView(arrangedSubviews: [titleLabel, picker])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 8
        return stack
    }
    
    private func selectCurrentValues() {
        if let rowIndex = rowValues.firstIndex(of: selectedRows) {
            rowsPicker.selectRow(rowIndex, inComponent: 0, animated: false)
        }
        if let columnIndex = columnValues.firstIndex(of: selectedColumns) {
            columnsPicker.selectRow(columnIndex, inComponent: 0, animated: false)
        }
    }
    
    @objc private func saveTapped() {
        delegate?.fieldSizePicker(self, didSaveRows: selectedRows, columns: selectedColumns)
        dismiss(animated: true)
    }
}

// MARK: - UIPickerViewDataSource
extension FieldSizePickerVC: UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        values(for: pickerView).count
    }
}

// MARK: - UIPickerViewDelegate
extension FieldSizePickerVC: UIPickerViewDelegate {
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let label = (view as? UILabel) ?? UILabel()
        label.text = "\(values(for: pickerView)[row])"
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 22, weight: .medium)
        return label
    }
    
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        36
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        let value = values(for: pickerView)[row]
        if pickerView === rowsPicker {
            selectedRows = value
        } else {
            selectedColumns = value
        }
    }
    
    private func values(for pickerView: UIPickerView) -> [Int] {
        pickerView === rowsPicker ? rowValues : columnValues
    }
}
