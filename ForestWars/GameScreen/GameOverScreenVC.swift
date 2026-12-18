import UIKit

protocol GameOverScreenDelegate: AnyObject {
    func didTapFinishGame()
}

final class GameOverScreenVC: HalfSheetViewController {
    
    weak var delegate: GameOverScreenDelegate?
    
    override var isSheetLocked: Bool { true }
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizedStrings.gameOverTitle
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.textColor = .label
        label.textAlignment = .center
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.7
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let finishButton: ButtonAssistent = {
        let button = ButtonAssistent(
            title: LocalizedStrings.finishButtonTitle,
            imageName: Constants.SystemImages.finishIcon,
            color: Constants.Colors.buttonBackground
        )
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private lazy var contentStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [titleLabel, finishButton])
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 32
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        finishButton.addTarget(self, action: #selector(finishTapped), for: .touchUpInside)
        
        view.addSubview(contentStack)
        
        NSLayoutConstraint.activate([
            contentStack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            contentStack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            contentStack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32)
        ])
    }
    
    @objc private func finishTapped() {
        delegate?.didTapFinishGame()
    }
}
