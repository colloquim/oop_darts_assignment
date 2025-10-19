// bin/dart_application_1.dart
void main() {
  // List of item prices
  List<double> itemPrices = [5.0, 15.0, 25.0, 8.0, 30.0];

  print("Original prices: $itemPrices");

  // --- Anonymous function to filter items below $10 ---
  List<double> filteredItems = itemPrices
      .where((price) => price >= 10)
      .toList();
  print("Filtered items (>= \$10): $filteredItems");

  // --- Higher-order function: apply discount ---
  List<double> discountedItems = applyDiscount(
    filteredItems,
    (price) => price * 0.9,
  ); // 10% discount
  print("Prices after 10% discount: $discountedItems");

  // --- Standard function: calculate total with optional tax parameter ---
  double totalWithTax = calculateTotal(
    discountedItems,
    taxRate: 0.07,
  ); // 7% tax
  print("Total after tax: \$${totalWithTax.toStringAsFixed(2)}");

  // --- Recursive function: calculate factorial-based special discount ---
  int numItems = discountedItems.length;
  double factorialDiscount = calculateFactorialDiscount(numItems).toDouble();
  print("Special factorial discount (${numItems}!%): $factorialDiscount%");

  // Apply special discount to total
  double finalPrice = totalWithTax - (totalWithTax * (factorialDiscount / 100));
  print(
    "Final price after applying factorial discount: \$${finalPrice.toStringAsFixed(2)}",
  );
}

// ----------------------
// Standard function
// ----------------------
double calculateTotal(List<double> prices, {double taxRate = 0.0}) {
  double subtotal = prices.reduce((a, b) => a + b);
  double total = subtotal + (subtotal * taxRate);
  return total;
}

// ----------------------
// Higher-order function
// ----------------------
List<double> applyDiscount(
  List<double> prices,
  double Function(double) discountFunction,
) {
  return prices.map(discountFunction).toList();
}

// ----------------------
// Recursive function
// ----------------------
int calculateFactorialDiscount(int n) {
  if (n <= 1) {
    return 1;
  } else {
    return n * calculateFactorialDiscount(n - 1);
  }
}
