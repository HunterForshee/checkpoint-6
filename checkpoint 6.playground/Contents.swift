import UIKit

struct Car {
    let model: String
    let seats: Int
    private(set) var gear: Int
    
    enum gearDir {
        case up, down, nuetral
    }
    
    public mutating func gearShift(_ dir: gearDir) {
        switch dir {
        case.down: gear -= 1
            if gear < 1 {gear = 1}
        case.up: gear += 1
            if gear > 10 {gear = 10}
        case.nuetral: gear = 1
        }
        print("Whoa thats a \(model)! that thing has \(seats)! let hop in!")
    }
}

var stagWay = Car(model: "Miata", seats: 2, gear: 6)
stagWay.gearShift(.up)
stagWay.gearShift(.down)
