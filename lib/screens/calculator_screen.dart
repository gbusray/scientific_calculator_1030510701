import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/calculator_button.dart';
import '../logic/calculator_logic.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic _logic = CalculatorLogic();

  Color _getBtnColor(String label, int rowIndex) {
    if (label == 'C') return AppTheme.colorClearBtn;
    if (label == '=') return AppTheme.colorEqualsBtn;
    if (label == '⌫') return AppTheme.colorDeleteBtn; // Reverted to the classic symbol
    if (rowIndex == 0) return AppTheme.colorScientificRow;
    if (rowIndex == 1) return AppTheme.colorSpecialRow;
    if (['+', '-', '×', '÷'].contains(label)) return AppTheme.colorOperatorBtn;
    return AppTheme.colorNumberBtn; 
  }

  Color _getTextColor(String label, int rowIndex) {
    if (rowIndex == 0 || rowIndex == 1) return AppTheme.textDark;
    return AppTheme.textPrimary;
  }

  void _onPress(String label) {
    setState(() {
      if (label == 'C') {
        _logic.clear();
      } else if (label == '⌫') { // Reverted logic for the classic symbol
        _logic.delete();
      } else if (label == '=') {
        _logic.calculate();
      } else {
        _logic.append(label);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<List<String>> rows = [
      ['sin', 'cos', 'log', 'ln'],   
      ['tan', 'sqrt', '^', 'x!'],        
      ['C', '(', ')', '÷'],           
      ['1', '2', '3', '×'],
      ['4', '5', '6', '-'],
      ['7', '8', '9', '+'],
      ['⌫', '0', '.', '='], // Placed the backspace symbol here!
    ];

    return Scaffold(
      backgroundColor: AppTheme.primaryBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: Container(
                width: double.infinity,
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Scientific Calculator',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),

            // Increased flex to 4 to give the display more room and shrink the buttons
            Expanded(
              flex: 4, 
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(_logic.expression, style: Theme.of(context).textTheme.headlineMedium),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(_logic.result, style: Theme.of(context).textTheme.displayLarge),
                    ),
                  ],
                ),
              ),
            ),
            
            // Decreased flex to 5 to stop the buttons from looking too tall and "big"
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Column(
                  children: rows.asMap().entries.map((entry) {
                    int idx = entry.key;
                    List<String> labels = entry.value;
                    return Expanded(
                      child: Row(
                        children: labels.map((l) => CalculatorButton(
                          label: l,
                          bgColor: _getBtnColor(l, idx),
                          textColor: _getTextColor(l, idx),
                          onTap: () => _onPress(l),
                        )).toList(),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}