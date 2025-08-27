import UIKit

/*
  String type closure : Accepts the String and returns the String
*/


var sampleClosure: (String) -> String

sampleClosure = { passedString in
    
    print("Passed from function to Closure", passedString)
    return passedString
    
}

sampleClosure("Hello Closure") // invoking the closure


/*
 Int type closure: Acceots the Int and returns the Int
*/

var sampleIntClosure: (Int) -> Int


func paasingClosureAsParameter (passedClosure: (Int)-> Int) -> Int {
    passedClosure(50)
}

var finalVariable = paasingClosureAsParameter { (passedNumber) -> Int in
   // passedNumber*10
    var calculateNumber = passedNumber*10
    return calculateNumber
}

print("Final Variable", finalVariable)


/*
   @escaping closure
*/

var escapingClosure: ((Int)->Void)?

func escapingClosureSample (completion: @escaping (Int)-> Void) {
    escapingClosure = completion
    /*
    
    1) We stored the closure passed to 'completion' to another variable 'escapingClosure'. We can store because both are of same type (Int)-> Void)
    2) We marked it as @escaping because the 'completion' closure is being assigned to the outside closure and will be executed outside the function scope, instead of calling completion(10) from inside the escapingClosureSample scope.
     
 
    */
}

escapingClosureSample { (value) in
    print("Passed value from Stored Closure", value)
}

// Calling the 'escapingClosure' Closure from outside the function scope
escapingClosure?(200)

/*
  @autoclosure
 
   @autoclosure automatically wraps an expression into a closure.
   It lets you pass an expression without using { }, and Swift turns it into a closure behind the scenes.
 
   ⚠️ Important: Not a Replacement for All Closures

   1) It only works for parameter-less closures (() -> Type)

   2) You cannot pass a closure that takes arguments as an @autoclosure - Explained in the 3rd Example
 
   1st example without @autoclosue
   2nd example replaced with autoclosure
   3rd example passing parameter to the closure - Explaination of above rule
 
*/

// 1st Example

func simpleClosure(passSimpleClosure: () -> String) {
    print("Simple closure", passSimpleClosure())
}

simpleClosure { () -> String in
    //print("Hello Simple Closure")
    var returnedString = "Hello Simple Closure"
    return returnedString
}

// 2nd Example - > added @autoclosure to the above example

func autoClosure(passAutoClosure: @autoclosure ()-> String) {
    print("Auto Closure", passAutoClosure())
}

autoClosure(passAutoClosure: "Hello AutoClosure")

// 3rd Example - Passing the parameter to the closure (String) -> String

//func autoClosureWithParameter(passAutoClosure: @autoclosure (String) -> String) {
//    print("Auto Closure with Parameter", passAutoClosure(10))
//}

// Uncomment and run above code : Will throw error: ClosuresDay2.playground:98:49: error: argument type of @autoclosure parameter must be '()' func autoClosureWithParameter(passAutoClosure: @autoclosure (String) -> String) {

/*
    Trailing closure
  
    A trailing closure is a way to pass a closure outside the parentheses of a function call() — it makes the code cleaner and easier to read, especially when the closure is long.
 
     ✅ Only works if the closure is the last parameter
 */

func greetperson(name: String, withClosure: ()-> Void) {
    print("Hello \(name)")
    withClosure()
}

// Simple closure invocation

greetperson(name: "Adam") {
    print("Good Morning")
}

// Trailing Closure invocation
greetperson(name: "Abel") {
    print("This is trailing closure calling way")
}




