import UIKit

class StartScreen: UIViewController {
    
    // MARK: - Properties
    private var buttonsStackView: UIStackView!
    private let viewModel: StartScreenVMProtocol
    private let fieldSize = GameFieldSizeStore()
    
    // MARK: - Initialization
    init(viewModel: StartScreenVMProtocol = StartScreenVM()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        setupViewModel()
    }
    
    required init?(coder: NSCoder) {
        self.viewModel = StartScreenVM()
        super.init(coder: coder)
        setupViewModel()
    }
    
    private func setupViewModel() {
        viewModel.delegate = self
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = LocalizedStrings.appTitle
        
        setupTitleLabel()
        setupButtons()
        setupConstraints()
    }
    
    private func setupTitleLabel() {
        let titleLabel = UILabel()
        titleLabel.text = LocalizedStrings.appTitle
        titleLabel.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50)
        ])
    }
    
    private func setupButtons() {
        // Создаем кнопки с помощью ButtonAssistant
        let startGameButton = ButtonAssistent(
            title: LocalizedStrings.startGameButtonTitle,
            imageName: "play.fill",
            color: Constants.Colors.buttonBackground
        )
        startGameButton.addTarget(self, action: #selector(startGameTapped), for: .touchUpInside)
        
        let settingsButton = ButtonAssistent(
            title: LocalizedStrings.settingsTitle,
            imageName: "gear",
            color: Constants.Colors.buttonBackground
        )
        settingsButton.addTarget(self, action: #selector(settingsTapped), for: .touchUpInside)
        
        let profileButton = ButtonAssistent(
            title: LocalizedStrings.profileTitle,
            imageName: "person.fill",
            color: Constants.Colors.buttonBackground
        )
        profileButton.addTarget(self, action: #selector(profileTapped), for: .touchUpInside)
        
        let exitButton = ButtonAssistent(
            title: LocalizedStrings.exitButtonTitle,
            imageName: "xmark.circle.fill",
            color: Constants.Colors.buttonBackground
        )
        exitButton.addTarget(self, action: #selector(exitTapped), for: .touchUpInside)
        
        // Создаем вертикальный стек с кнопками
        buttonsStackView = UIStackView(arrangedSubviews: [startGameButton, settingsButton, profileButton, exitButton])
        buttonsStackView.axis = .vertical
        buttonsStackView.spacing = 20
        buttonsStackView.distribution = .fillEqually
        buttonsStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(buttonsStackView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            buttonsStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            buttonsStackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            buttonsStackView.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 40),
            buttonsStackView.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -40)
        ])
    }
    
    // MARK: - Button Actions
    @objc private func startGameTapped() {
        viewModel.startGame()
    }
    
    @objc private func settingsTapped() {
        viewModel.openSettings()
    }
    
    @objc private func profileTapped() {
        viewModel.openProfile()
    }
    
    @objc private func exitTapped() {
        viewModel.exitApp()
    }
}

// MARK: - StartScreenVMDelegate
extension StartScreen: StartScreenVMDelegate {
    func navigateToGame() {
        let gameVC = GameScreenVC(fieldSize: fieldSize)
        let navigationController = UINavigationController(rootViewController: gameVC)
        
        // Отключаем возможность закрытия смахиванием вниз
        navigationController.isModalInPresentation = true
        
        present(navigationController, animated: true)
    }
    
    func navigateToSettings() {
        let settingsVC = SettingsScreenVC(fieldSize: fieldSize)
        let navigationController = UINavigationController(rootViewController: settingsVC)
        present(navigationController, animated: true)
    }
    
    func navigateToProfile() {
        let profileVC = ProfileScreenVC()
        let navigationController = UINavigationController(rootViewController: profileVC)
        present(navigationController, animated: true)
    }
    
    func exitApplication() {
        // Здесь будет логика выхода из приложения
        // TODO: Реализовать логику выхода из приложения
    }
    
    func showError(_ message: String) {
        let alert = UIAlertController(
            title: LocalizedStrings.errorTitle,
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: LocalizedStrings.okButtonTitle, style: .default))
        present(alert, animated: true)
    }
}
