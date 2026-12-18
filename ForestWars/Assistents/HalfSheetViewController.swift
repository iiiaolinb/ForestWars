import UIKit

/// Модальное окно на половину экрана. Контент задают наследники.
class HalfSheetViewController: UIViewController {
    
    /// Запрещает закрытие свайпом. Экран результата игры переопределяет в true.
    var isSheetLocked: Bool { false }
    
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
    }
    
    private func configureHalfSheet() {
        modalPresentationStyle = .pageSheet
        
        guard let sheet = sheetPresentationController else { return }
        sheet.detents = [
            .custom { context in
                context.maximumDetentValue * 0.5
            }
        ]
        sheet.prefersGrabberVisible = true
        sheet.prefersScrollingExpandsWhenScrolledToEdge = false
        sheet.preferredCornerRadius = 24
    }
}
