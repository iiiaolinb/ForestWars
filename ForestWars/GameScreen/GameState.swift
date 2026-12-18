import Foundation

final class GameState {
    static let shared = GameState()
    
    var gameField: [[GameCell]] = []
    var isPlayerTurn: Bool = true
    
    private init() {}
    
    func saveGameState(gameField: [[GameCell]], isPlayerTurn: Bool) {
        self.gameField = gameField
        self.isPlayerTurn = isPlayerTurn
    }
}
