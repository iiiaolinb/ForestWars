import Foundation

enum LocalizedStrings {
    static var appTitle: String { String(localized: "app.title") }
    static var startGameButtonTitle: String { String(localized: "start.game") }
    static var settingsTitle: String { String(localized: "start.settings") }
    static var profileTitle: String { String(localized: "start.profile") }
    static var exitButtonTitle: String { String(localized: "start.exit") }
    static var errorTitle: String { String(localized: "alert.error") }
    static var okButtonTitle: String { String(localized: "alert.ok") }
    
    static var gameNotReady: String { String(localized: "error.gameNotReady") }
    static var settingsUnavailable: String { String(localized: "error.settingsUnavailable") }
    static var profileUnavailable: String { String(localized: "error.profileUnavailable") }
    
    static var profileHeadline: String { String(localized: "profile.headline") }
    static var profileDescription: String { String(localized: "profile.description") }
    
    static var enemyType: String { String(localized: "cell.enemy") }
    static var allyType: String { String(localized: "cell.ally") }
    static var neutralType: String { String(localized: "cell.neutral") }
    static var stoneType: String { String(localized: "cell.stone") }
    static var selectedState: String { String(localized: "cell.selected") }
    static var deselectedState: String { String(localized: "cell.deselected") }
    
    static var resetButtonTitle: String { String(localized: "game.reset") }
    static var closeButtonTitle: String { String(localized: "game.close") }
    static var nextButtonTitle: String { String(localized: "game.next") }
    static var waitingButtonTitle: String { String(localized: "game.wait") }
    static var gameOverTitle: String { String(localized: "game.over") }
    static var finishButtonTitle: String { String(localized: "game.finish") }
    static var fieldSizeTitle: String { String(localized: "settings.fieldSize") }
    static var rowsCountTitle: String { String(localized: "settings.rows") }
    static var columnsCountTitle: String { String(localized: "settings.columns") }
    static var saveButtonTitle: String { String(localized: "settings.save") }
    
    static var topInfoLabelUnitsTitle: String { String(localized: "game.units") }
    static var topInfoLabelBuildingsTitle: String { String(localized: "game.buildings") }
}
