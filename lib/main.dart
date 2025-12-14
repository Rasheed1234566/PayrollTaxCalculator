import 'package:flutter/material.dart';
import 'employee.dart';
import 'payroll_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PayrollScreen(),
    );
  }
}

class PayrollScreen extends StatefulWidget {
  const PayrollScreen({super.key});

  @override
  State<PayrollScreen> createState() => _PayrollScreenState();
}

class _PayrollScreenState extends State<PayrollScreen> {
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController allowanceController = TextEditingController();

  final PayrollCalculator payrollCalculator = PayrollCalculator();

  bool applyTax = false;
  String result = '';

  void calculate() {
    final employee = Employee(
      salary: double.parse(salaryController.text),
      allowance: double.parse(allowanceController.text),
    );

    final double gross = payrollCalculator.calculateGross(employee);

    double tax = 0;
    double net = 0;

    if (applyTax) {
      tax = payrollCalculator.calculateTax(employee);
      net = payrollCalculator.calculateNet(employee);

      setState(() {
        result = '''
Gross Salary: $gross
Tax: $tax
Net Salary: $net
''';
      });
    } else {
      net = gross;

      setState(() {
        result = '''
Gross Salary: $gross
Net Salary (No Tax): $net
''';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payroll Calculator'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Tax.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.white.withOpacity(0.85),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: salaryController,
                decoration: const InputDecoration(
                  labelText: 'Salary',
                ),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: allowanceController,
                decoration: const InputDecoration(
                  labelText: 'Allowance',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: applyTax,
                    onChanged: (value) {
                      setState(() {
                        applyTax = value!;
                      });
                    },
                  ),
                  const Text('Apply Tax'),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: calculate,
                child: const Text('Calculate'),
              ),
              const SizedBox(height: 20),
              Text(
                result,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}