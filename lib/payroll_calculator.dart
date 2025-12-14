import 'employee.dart';
import 'tax_calculator.dart';

class PayrollCalculator {

  final TaxCalculator taxCalculator = TaxCalculator();

  double calculateGross(Employee employee) {
    return employee.salary + employee.allowance;
  }

  double calculateTax(Employee employee) {
    final gross = calculateGross(employee);
    return taxCalculator.calculateTax(gross);
  }

  double calculateNet(Employee employee) {
    final gross = calculateGross(employee);
    final tax = calculateTax(employee);
    return gross - tax;
  }
}