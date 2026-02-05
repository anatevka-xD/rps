// Your code goes here
import ArgumentParser

enum RockPaperScissors: String, ExpressibleByArgument {
    case rock, paper, scissors
}
//Conforming to HandShape
extension RockPaperScissors: HandShape {
    var description: String {
        switch self {
            case .rock: "🗿"
            case .paper: "📜"
            case .scissors: "⚔️"
        }
    }
}
//Defines action heirarchy
extension RockPaperScissors {
  var beats: RockPaperScissors {
    switch self {
      case .rock:
        return .scissors
      case .paper:
        return .rock
      case .scissors:
        return .paper
    }
  }
}
//Conformable to LosslessStringConvertible
extension RockPaperScissors: LosslessStringConvertible {
    init?(_ description: String) {
        self.init(rawValue: description)
    }
}
//Returns the winning move
func winner(_ player1: RockPaperScissors, _ player2: RockPaperScissors) -> RockPaperScissors? {
  return player1 == player2 ? nil : (player1.beats == player2 ? player1 : player2)
}
//Picks a random case from 1-3
func rockPaperScissors() -> RockPaperScissors {
  return RockPaperScissors.allCases[Int.random(in: 0...2)]
}
//Run a game where the player chooses a move
func runGame(action: RockPaperScissors) -> [RockPaperScissors?] {
  let playerAction: RockPaperScissors = action
  let computerAction: RockPaperScissors = rockPaperScissors()

  if let result: RockPaperScissors = winner(playerAction, computerAction) {
    //Determines who had the winning move and displays it
    return [playerAction, computerAction, result]
  } else {
    //Must have returned nil
    return [playerAction, computerAction, nil]
  }
}
//Run a simulated game multiple times
func runGame(times: Int) -> [Int] {
  var rock: Int = 0
  var paper: Int = 0
  var scissors: Int = 0

  for _ in 0...times {
    switch simulateGame() {
      case .rock: rock += 1
      case .paper: paper += 1
      case .scissors: scissors += 1
      case .none: continue
    }
  }
  return [rock, paper, scissors, rock+paper+scissors]
}
//Simulate game for statistical analysis
func simulateGame() -> RockPaperScissors? {
  let playerAction: RockPaperScissors = rockPaperScissors()
  let computerAction: RockPaperScissors = rockPaperScissors()

  if let result: RockPaperScissors = winner(playerAction, computerAction) {
    return result
  } else {
    return nil
  }
}
