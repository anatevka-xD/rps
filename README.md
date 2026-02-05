[![Open in Codespaces](https://classroom.github.com/assets/launch-codespace-2972f46106e565e64193e422d61a12cf1da4916b45550586e14ef0a7c637dd04.svg)](https://classroom.github.com/open-in-codespaces?assignment_repo_id=22434049)
# HW (part D)

For each checkbox, follow the instructions **and** run `git add`, `git commit -m "MEANINGFUL MESSAGE"`, and `git push`

* [x] In `RockPaperScissors.swift`, implement `enum RockPaperScissors` with cases `rock`, `paper`, and `scissors`.
* [x] Make the type conform to `CustomStringConvertible`, using emoji for the `String` representation of each emoji
* [x] Make the type conform to `HandShape`
* [x] Implement `func rockPaperScissors() -> RockPaperScissors` that generates a random number and uses that to return one of the three cases.
* [x] Implement `func winner(_ player1: RockPaperScissors, _ player2: RockPaperScissors) -> RockPaperScissors?` that returns the winning play, or `nil` if there is a tie
* [x] When your program is run with no parameters, it should simulate a single two-player game of rock-paper-scissors. Use emoji to represent rock, paper, and scissors, and print what each player chose, along with who won.
