// Task 1: Number Analysis App
// Author: [Your Name]
// Assignment: Dart Fundamentals - Programming Assignment 1

/// This function manually iterates through the list to find the largest integer.
int findMax(List<int> numbers) {
  // We start by assuming the first number is the biggest[cite: 67, 102].
  int max = numbers[0]; 
  
  for (int num in numbers) {
    // If we find a number larger than our current 'max', we update it.
    if (num > max) {
      max = num;
    }
  }
  return max;
}

/// This function manually iterates through the list to find the smallest integer.
int findMin(List<int> numbers) {
  int min = numbers[0];
  
  for (int num in numbers) {
    // If the current number is less than our 'min', update the record.
    if (num < min) {
      min = num;
    }
  }
  return min;
}

/// This function calculates the total sum of the list using an accumulator.
int calculateSum(List<int> numbers) {
  int sum = 0; // The 'accumulator' starts at zero[cite: 45].
  
  for (int num in numbers) {
    sum += num; // Add each number to the total.
  }
  return sum;
}

/// This function calculates the average by reusing the sum function[cite: 81].
double calculateAverage(List<int> numbers) {
  if (numbers.isEmpty) return 0.0;
  
  // Design Principle: Reuse the calculateSum function instead of re-writing the loop[cite: 104].
  int totalSum = calculateSum(numbers);
  return totalSum / numbers.length;
}

void main() {
  // Defined a list with at least 8 integers, including positive and negative values[cite: 48, 49].
  final numbers = <int>[34, -7, 89, 12, -45, 67, 3, 100, -2, 55];

  print('Number Analysis Results');
  print('=======================');
  print('Numbers: $numbers'); // Using string interpolation[cite: 59].

  // Calling the functions and storing results in clearly named variables[cite: 58].
  int maximum = findMax(numbers);
  int minimum = findMin(numbers);
  int total = calculateSum(numbers);
  double average = calculateAverage(numbers);

  // Formatting output to match the sample provided in the assignment[cite: 92].
  print('Maximum value: $maximum');
  print('Minimum value: $minimum');
  print('Sum: $total');
  print('Average: ${average.toStringAsFixed(1)}');
}

/* CONCEPTUAL QUESTIONS (Q1 - Q5) [cite: 93]
  
  Q1: List<int> is a typed list that only accepts integers, while List<dynamic> can 
      hold any data type at once. It's better to use List<int> because it provides 
      type safety, which helps prevent bugs and makes the code more readable[cite: 96, 97].

  Q2: It's vital to initialize with the first element (numbers[0]) so the starting 
      value is part of the actual data. If you initialize to 0 and all numbers in the 
      list are negative, the program would wrongly say 0 is the maximum[cite: 102, 103].

  Q3: Reusing calculateSum() demonstrates the DRY (Don't Repeat Yourself) principle. 
      It is better than duplicating code because if the sum logic needs to change, 
      you only have to fix it in one place[cite: 104].

  Q4: The for-in loop automatically visits every item in a list without needing to 
      manage a counter (like i++). I prefer it for simple reading, but I'd use a 
      traditional for-loop if I needed to know the specific index of an item[cite: 105, 106].

  Q5: If called with an empty list, numbers[0] would crash with a RangeError. 
      To handle this, I could add an 'if (numbers.isEmpty)' check at the top of 
      each function to return a default value or print a warning[cite: 107, 108].
*/