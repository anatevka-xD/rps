// The Swift Programming Language
// https://docs.swift.org/swift-book
// 
// Swift Argument Parser
// https://swiftpackageindex.com/apple/swift-argument-parser/documentation

import ArgumentParser
import rockPaperScissors

@main
struct PlayGame: ParsableCommand {
  @Option(help:"Times to simulate. If --times > 0, 'action' will be ignored. Defaults to 0.")
  var times: Int = 0

  @Option<RockPaperScissors>(help:"'rock', 'paper' or 'scissors'") 
  var action: RockPaperScissors = rockPaperScissors()

  //Main function
  func run() {
    if times == 0 {
      let results: [RockPaperScissors] = runGame(action)

      print("Player: \(results[0])")
      print("Computer: \(results[1])")
      results[2] == nil ? print("It's a tie!") : (results[0] == results[2] ? print("Player won using \(results[0]) !") : print("Computer won using \(results[1]) !"))
    } else {
      let results: [Int] = runGame(times)
      
      print("Rock won \(100*results[0]/results[3])% of the time")
      print("Paper won \(100*results[1]/results[3])% of the time")
      print("Scissors won \(100*results[2]/results[3])% of the time")
    }
  }
}