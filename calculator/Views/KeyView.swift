import SwiftUI

struct KeyView: View {
    
    @State var number = "0"
    @State var runningNumber = 0.0
    @State var currentOperation: Operations = .none
    @State var newNumber = true
    
    @State private var changeColor = true
    
    var body: some View {
        VStack {
            Spacer()
            
            // Display
            RoundedRectangle(cornerRadius: 15)
                .foregroundColor(changeColor ? .orange.opacity(0.4) : .pink.opacity(0.4))
                .frame(width: 350, height: 280)
                .animation(.easeInOut.speed(0.17).repeatForever(), value: changeColor)
                .onAppear { changeColor.toggle() }
                .overlay(
                    Text(number)
                        .font(.system(size: 60, weight: .bold))
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .padding()
                )
                .padding(.horizontal)
            
            // Grid
            Grid(horizontalSpacing: 10, verticalSpacing: 10) {
                
                GridRow {
                    button(.clear)
                    button(.plusMinus)
                    button(.percent)
                    button(.divide)
                }
                
                GridRow {
                    button(.seven)
                    button(.eight)
                    button(.nine)
                    button(.multiply)
                }
                
                GridRow {
                    button(.four)
                    button(.five)
                    button(.six)
                    button(.subtract)
                }
                
                GridRow {
                    button(.one)
                    button(.two)
                    button(.three)
                    button(.add)
                }
                
                GridRow {
                    button(.zero)
                        .gridCellColumns(2)
                    
                    button(.decimal)
                    button(.equals)
                }
            }
            .padding()
        }
    }
    
    // MARK: - Button UI
    func button(_ key: Keys) -> some View {
        Button(action: {
            handleTap(key)
        }) {
            Text(key.rawValue)
                .font(.system(size: 28))
                .frame(maxWidth: .infinity)
                .frame(height: 70)
                .background(key.buttonColor)
                .foregroundColor(.black)
                .cornerRadius(35)
                .shadow(color: .gray.opacity(0.5), radius: 5, y: 5)
        }
    }
    
    // MARK: - Logic
    func handleTap(_ key: Keys) {
        
        switch key {
            
        // Numbers
        case .zero, .one, .two, .three, .four,
             .five, .six, .seven, .eight, .nine:
            
            if newNumber {
                number = key.rawValue
                newNumber = false
            } else {
                number += key.rawValue
            }
            
        // Clear
        case .clear:
            number = "0"
            runningNumber = 0
            currentOperation = .none
            newNumber = true
            
        // Decimal
        case .decimal:
            if !number.contains(".") {
                number += "."
                newNumber = false
            }
            
        // Plus/Minus
        case .plusMinus:
            if let value = Double(number) {
                number = String(-value)
            }
            
        // Percent
        case .percent:
            if let value = Double(number) {
                number = String(value / 100)
            }
            
        // Operations
        case .add:
            setOperation(.add)
        case .subtract:
            setOperation(.subtract)
        case .multiply:
            setOperation(.multiply)
        case .divide:
            setOperation(.divide)
            
        // Equals
        case .equals:
            calculate()
            
        default:
            break
        }
    }
    
    func setOperation(_ op: Operations) {
        runningNumber = Double(number) ?? 0
        currentOperation = op
        newNumber = true
    }
    
    func calculate() {
        let current = Double(number) ?? 0
        var result: Double = 0
        
        switch currentOperation {
        case .add:
            result = runningNumber + current
        case .subtract:
            result = runningNumber - current
        case .multiply:
            result = runningNumber * current
        case .divide:
            result = current != 0 ? runningNumber / current : 0
        case .none:
            return
        }
        
        number = String(result)
        newNumber = true
        currentOperation = .none
    }
}
