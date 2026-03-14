import 'dart:async';



// Task 2: Async Calculator App

// Demonstrating Classes, Exception Handling, and Async/Await.



class Calculator {

  final String name;



  // Constructor to initialize the calculator's name

  Calculator(this.name);



  // 1. Basic Synchronous Methods

  double add(double a, double b) => a + b;

  double subtract(double a, double b) => a - b;

  double multiply(double a, double b) => a * b;



  // Requirement: Method that throws an error for division by zero

  double divide(double a, double b) {

    if (b == 0) {

      throw ArgumentError('Cannot divide by zero.');

    }

    return a / b;

  }



  // 2. Asynchronous Wrapper with Required 1.5-Second Delay

  Future<double> computeAsync(double a, double b, String operation) async {

    double result;

    

    switch (operation) {

      case 'add': result = add(a, b); break;

      case 'subtract': result = subtract(a, b); break;

      case 'multiply': result = multiply(a, b); break;

      case 'divide': result = divide(a, b); break;

      default: throw ArgumentError('Unknown operation: $operation');

    }



    // Requirement: Simulated delay of exactly 1.5 seconds (1500ms)

    await Future.delayed(Duration(milliseconds: 1500));

    return result;

  }



  // 3. Method to display results and handle errors (try-catch)

  Future<void> displayResult(double a, double b, String op) async {

    try {

      final result = await computeAsync(a, b, op);

      print('[$name] Result of $op($a, $b): $result');

    } catch (e) {

      // Requirement: Graceful error handling

      print('[$name] Error during $op: $e');

    }

  }

}



Future<void> main() async {

  // Creating the Calculator instance

  final myCalc = Calculator('AAU-Dart-Calc');

  

  print('--- Starting Calculator Tasks ---');

  print('(Please wait: 1.5s delay active per operation)');



  // Requirement: Call displayResult at least 6 times

  await myCalc.displayResult(12, 8, 'add');

  await myCalc.displayResult(50, 15, 'subtract');

  await myCalc.displayResult(7, 9, 'multiply');

  await myCalc.displayResult(144, 12, 'divide');

  await myCalc.displayResult(25, 5, 'divide');

  

  // Requirement: Test Case for Division by Zero

  await myCalc.displayResult(10, 0, 'divide');



  print('--- All calculations complete ---');

}



/* CONCEPTUAL QUESTIONS (Q6 - Q10)

  

  Q6: Synchronous functions (like divide) execute immediately and block the 

      program until finished. Asynchronous functions (like computeAsync) return 

      a Future, allowing the program to stay responsive while waiting for a 

      delayed task like a network request.

  

  Q7: The 'await' keyword pauses the execution of the async function until the 

      Future completes. If forgotten, the program prints "Instance of 'Future<double>'" 

      because it receives the "promise" of a value instead of the value itself.

  

  Q8: The try-catch block prevents the entire application from crashing when an 

      error occurs. If removed, calling divide by zero would terminate the program 

      with an "Unhandled Exception" error.

  

  Q9: Throwing an ArgumentError is better design because it forces the developer 

      using the class to handle the problem. Returning 0 is misleading because 0 

      is a valid mathematical answer for some operations.

  

  Q10: The 'async' keyword on main() is required to use 'await' inside the function. 

       Without it, we could not process the asynchronous calculator results in 

       a specific, ordered sequence.

*/