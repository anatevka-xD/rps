public protocol HandShape: CaseIterable, CustomStringConvertible, RawRepresentable<String>, Sendable {
  
  /// One of three valid values in a game of rock-paper-scissors
  static var rock: Self { get }
  
  /// One of three valid values in a game of rock-paper-scissors
  static var paper: Self { get }
  
  /// One of three valid values in a game of rock-paper-scissors
  static var scissors: Self { get }
}

