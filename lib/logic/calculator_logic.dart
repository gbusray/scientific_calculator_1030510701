import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  String expression = '';
  String result = '0';

  void append(String input) {
    if (expression == 'Error') expression = '';

    // Added 'ln' so it automatically opens parentheses too!
    const scientificFunctions = ['sin', 'cos', 'tan', 'log', 'ln'];

    if (scientificFunctions.contains(input)) {
      expression += '$input(';
    } else if (input == 'sqrt') {
      expression += 'sqrt(';
    } else if (input == 'x!') {
      // Factorials don't need opening parens, just the symbol!
      expression += '!';
    } else {
      expression += input;
    }
  }

  void clear() {
    expression = '';
    result = '0';
  }

  void delete() {
    if (expression.isNotEmpty) {
      expression = expression.substring(0, expression.length - 1);
    }
  }

  void calculate() {
    if (expression.isEmpty) return;

    // Bestie's Auto-Close Parentheses Logic ✨
    int openCount = expression.split('(').length - 1;
    int closeCount = expression.split(')').length - 1;
    for (int i = 0; i < (openCount - closeCount); i++) {
      expression += ')';
    }

    try {
      String parsedString = expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('log', 'log10'); // 'ln' is natively supported by the parser!

      Parser p = Parser();
      Expression exp = p.parse(parsedString);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      
      result = eval.toString();
      if (result.endsWith('.0')) {
        result = result.substring(0, result.length - 2);
      }
    } catch (e) {
      result = 'Error';
    }
  }
}