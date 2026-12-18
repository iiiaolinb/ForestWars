import UIKit

/// Нативная шторка на половину экрана. Наследники наполняют её в `setupContent(in:)`.
class HalfSheetViewController: UIViewController {
    
    /// Запрещает закрытие свайпом. Экран результата игры переопределяет в true.
    var isSheetLocked: Bool { false }
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    convenience init() {
        self.init(nibName: nil, bundle: nil)
    }
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        configureHalfSheet()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configureHalfSheet()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        isModalInPresentation = isSheetLocked
        setupContentView()
        setupContent(in: contentView)
    }
    
    /// Наследник добавляет интерфейс в область с отступами от краёв шторки.
    func setupContent(in contentView: UIView) {}
    
    private func configureHalfSheet() {
        modalPresentationStyle = .pageSheet
        
        guard let sheet = sheetPresentationController else { return }
        sheet.detents = [
            .custom { context in
                context.maximumDetentValue * Constants.HalfSheet.heightFraction
            }
        ]
        sheet.prefersGrabberVisible = true
        sheet.prefersScrollingExpandsWhenScrolledToEdge = false
        sheet.preferredCornerRadius = Constants.HalfSheet.cornerRadius
    }
    
    private func setupContentView() {
        view.addSubview(contentView)
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: Constants.HalfSheet.contentTopMargin),
            contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: Constants.HalfSheet.contentHorizontalMargin),
            contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -Constants.HalfSheet.contentHorizontalMargin),
            contentView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -Constants.HalfSheet.contentBottomMargin)
        ])
    }
}
