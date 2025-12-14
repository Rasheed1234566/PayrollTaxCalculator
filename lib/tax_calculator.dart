class TaxCalculator {

  double calculateTax(double grossSalary) {
    if (grossSalary <= 1000) {
      return grossSalary * 0.05; // 5% tax
    } else {
      return grossSalary * 0.10; // 10% tax
    }
  }
}