# Reflection Questions

### QR1: Why Use Async/Await?
In Task 2, we used `await` to handle a 1.5-second simulated delay. In a real-world app—like a car battery inventory system—fetching data from a database takes time. Using `async/await` ensures the app stays responsive and doesn't "freeze" while waiting for that data to arrive.

### QR2: Learning from Experimentation
While writing Task 2, I tested what happens if I remove the `await` keyword. The program immediately printed "Instance of Future" instead of the calculation result. This taught me that `await` is the bridge that turns a "promise of a value" into the actual value we can use.

### QR3: Real-World Scenarios
This logic is perfect for a business app like "SPARK." If a customer checks the price of a Toyota Corolla battery, the app needs to perform an asynchronous request to check stock. If the internet is slow or the database is down, the `try-catch` block we implemented would show a helpful "Connection Error" instead of the app crashing.

### QR4: Design Decisions (DRY Principle)
In Task 1, I called `calculateSum()` inside `calculateAverage()`. This follows the "Don't Repeat Yourself" (DRY) principle. It makes the code cleaner and easier to maintain because if I ever need to change how the sum is calculated, I only have to update it in one single function.