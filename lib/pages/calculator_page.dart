import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import '../models/history_model.dart';
import '../widgets/calc_button.dart';
import '../theme.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String input = '';
  String result = '0';
  bool shouldResetInput = false;

  void onTap(String value) {
    setState(() {

      if (shouldResetInput && !isOperator(value) && value != 'AC' && value != '⌫') {
        input = '';
        result = '0';
        shouldResetInput = false;
      }

      if (value == 'AC') {
        input = '';
        result = '0';
        shouldResetInput = false;
      } else if (value == '⌫') {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
        if (input.isEmpty) {
          result = '0';
        }
      } else if (value == '=') {
        calculate();
      } else if (value == '%') {
        handlePercentage();
      } else {

        if (isValidInput(value)) {
          input += value;
          shouldResetInput = false;
        }
      }
    });
  }

  bool isOperator(String value) {
    return value == '+' || value == '-' || value == '×' || value == '÷';
  }

  bool isValidInput(String value) {

    if (input.isEmpty) {
      return !isOperator(value) || value == '-';
    }

    String lastChar = input[input.length - 1];

    if (isOperator(value) && isOperator(lastChar)) {
      return false;
    }


    if (value == '.') {
      List<String> parts = input.split(RegExp(r'[+\-×÷]'));
      String lastNumber = parts.last;
      if (lastNumber.contains('.')) {
        return false;
      }
    }

    return true;
  }

  void handlePercentage() {
    if (input.isEmpty) return;
    try {
      final exp = input.replaceAll('×', '*').replaceAll('÷', '/');
      final parser = Parser();
      final expression = parser.parse(exp);
      final value = expression.evaluate(EvaluationType.REAL, ContextModel());

      double percentValue = value / 100;
      input = percentValue.toString();
      result = percentValue.toString();
    } catch (_) {
      result = 'Error';
    }
  }

  void calculate() {
    if (input.isEmpty) return;

    try {
      final exp = input.replaceAll('×', '*').replaceAll('÷', '/');
      final parser = Parser();
      final expression = parser.parse(exp);
      final value = expression.evaluate(EvaluationType.REAL, ContextModel());

      String formattedResult;
      if (value == value.toInt()) {
        formattedResult = value.toInt().toString();
      } else {
        formattedResult = value.toStringAsFixed(8);
        formattedResult = formattedResult.replaceAll(RegExp(r'0*$'), '');
        formattedResult = formattedResult.replaceAll(RegExp(r'\.$'), '');
      }

      result = formattedResult;
      historyList.insert(0, HistoryModel(input, formattedResult));
      shouldResetInput = true;
    } catch (_) {
      result = 'Error';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Calculator',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            onPressed: () => Navigator.pushNamed(context, '/history'),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline_rounded),
            onPressed: () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      input.isEmpty ? '0' : input,
                      style: TextStyle(
                        fontSize: 28,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Result
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      result,
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // BUTTON AREA
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background,
                  AppColors.darkCard.withOpacity(0.3),
                ],
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      row(['AC', '⌫', '÷']),
                      row(['7', '8', '9']),
                      row(['4', '5', '6']),
                      row(['1', '2', '3']),
                      row(['0', '.', '%']),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      opBtn('×'),
                      opBtn('-'),
                      opBtn('+'),
                      CalcButton(
                        text: '=',
                        height: 140,
                        isGradient: true,
                        gradientColors: const [
                          Color(0xFF3B82F6),
                          Color(0xFF2563EB),
                        ],
                        onTap: () => onTap('='),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget row(List<String> texts) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: texts.map((t) {
          Color? btnColor;
          if (t == 'AC') {
            btnColor = const Color(0xFFEF4444); // Red for clear
          } else if (t == '⌫') {
            btnColor = const Color(0xFFF59E0B); // Orange for backspace
          } else if (t == '÷') {
            btnColor = AppColors.operator;
          }

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: CalcButton(
                text: t,
                color: btnColor,
                onTap: () => onTap(t),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget opBtn(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CalcButton(
        text: text,
        color: AppColors.operator,
        onTap: () => onTap(text),
      ),
    );
  }
}
