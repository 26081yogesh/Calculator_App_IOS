import SwiftUI

enum Keys: String {
    case zero = "0", one = "1", two = "2", three = "3", four = "4"
    case five = "5", six = "6", seven = "7", eight = "8", nine = "9"

    case add = "+"
    case subtract = "-"
    case multiply = "*"
    case divide = "/"

    case equals = "="
    case clear = "AC"
    case plusMinus = "+/-"
    case percent = "%"
    case decimal = "."
    case empty = ""
    
    var buttonColor: Color{
        switch self{
        case .add,.subtract, .multiply, .divide:
            return Color.purple
            
        case .equals, .clear, .plusMinus, .percent, .decimal:
            return Color.white
            
        default:
            return Color.orange
        }
    }
}

enum Operations : String{
    case add, subtract, multiply, divide, none
}
