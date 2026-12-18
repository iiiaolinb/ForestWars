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
    
    override func setupContent(in contentView: UIView) {
        finishButton.addTarget(self, action: #selector(finishTapped), for: .touchUpInside)
        
        contentView.addSubview(contentStack)
        
        NSLayoutConstraint.activate([
            contentStack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            contentStack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            contentStack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
        ])
    }
    
    @objc private func finishTapped() {
        delegate?.didTapFinishGame()
    }
}
