import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// WARNA
const background = Color(0xFFF1F1F1);
const grey = Color(0xFFE0E0E0);
const dark = Color(0xFF424242);
const operatorColor = Color(0xFFBDBDBD);

// APLIKASI UTAMA
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Calculator',
      theme: ThemeData(
        scaffoldBackgroundColor: background,
        useMaterial3: true,
      ),
      home: const IdentityPage(),
    );
  }
}

// HALAMAN IDENTITAS
class IdentityPage extends StatelessWidget {
  const IdentityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.calculate_outlined,
                      size: 65, color: dark),
                  const SizedBox(height: 15),
                  const Text(
                    'MY CALCULATOR',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Simple and Minimalist',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'IDENTITAS MAHASISWA',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: 20),

                  identity('Nama', 'Hasnawati'),
                  identity('NIM', 'D0426302'),
                  identity('Program Studi', 'Sistem Informasi'),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: dark,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CalculatorPage(),
                        ),
                      ),
                      child: const Text(
                        'MULAI MENGHITUNG',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget identity(String title, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 5),
          Text(value,
              style: const TextStyle(
                color: dark,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              )),
        ],
      ),
    );
  }
}

// HALAMAN KALKULATOR
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = '0';
  String expression = '';
  String operation = '';
  String firstInput = '';

  double firstNumber = 0;
  bool newNumber = false;

  // FUNGSI HITUNG
  void calculate(String value) {
    setState(() {
      if (value == 'AC') {
        display = '0';
        expression = '';
        operation = '';
        firstInput = '';
        firstNumber = 0;
        newNumber = false;
        return;
      }

      if (value == 'DEL') {
        if (display == 'Error') {
          display = '0';
          expression = '';
          operation = '';
        } else if (!newNumber) {
          display = display.length > 1
              ? display.substring(0, display.length - 1)
              : '0';
          if (operation.isNotEmpty) {
            expression = '$firstInput $operation $display';
          }
        }
        return;
      }

      if (display == 'Error') return;

      // OPERATOR
      if (['+', '-', '×', '÷'].contains(value)) {
        if (operation.isNotEmpty && newNumber) {
          operation = value;
        } else {
          firstNumber = double.tryParse(display) ?? 0;
          firstInput = display;
          operation = value;
          newNumber = true;
        }
        expression = '$firstInput $operation';
        return;
      }

      // HASIL
      if (value == '=') {
        if (operation.isEmpty || newNumber) return;

        double second = double.tryParse(display) ?? 0;
        double result;

        switch (operation) {
          case '+':
            result = firstNumber + second;
            break;
          case '-':
            result = firstNumber - second;
            break;
          case '×':
            result = firstNumber * second;
            break;
          case '÷':
            if (second == 0) {
              expression = '$firstInput $operation $display';
              display = 'Error';
              operation = '';
              newNumber = true;
              return;
            }
            result = firstNumber / second;
            break;
          default:
            return;
        }

        expression = '$firstInput $operation $display';
        display = result % 1 == 0
            ? result.toInt().toString()
            : result.toString();

        operation = '';
        newNumber = true;
        return;
      }

      // PERSEN
      if (value == '%') {
        display = ((double.tryParse(display) ?? 0) / 100).toString();
        newNumber = true;
      }

      // DESIMAL
      else if (value == '.') {
        if (newNumber) {
          display = '0.';
          newNumber = false;
        } else if (!display.contains('.')) {
          display += '.';
        }
      }

      // ANGKA
      else {
        if (newNumber || display == '0') {
          display = value;
          newNumber = false;
        } else {
          display += value;
        }
      }

      if (operation.isNotEmpty) {
        expression = '$firstInput $operation $display';
      }
    });
  }

  // TOMBOL
  Widget button(String text,
      {Color color = Colors.white, Color textColor = dark}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: SizedBox(
          height: 68,
          child: ElevatedButton(
            onPressed: () => calculate(text),
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: textColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(text,
                style: const TextStyle(
                    fontSize: 23, fontWeight: FontWeight.w500)),
          ),
        ),
      ),
    );
  }

  // BARIS TOMBOL
  Widget buttonRow(List<String> values) {
    return Row(
      children: values.map((value) {
        final isOperator = ['+', '-', '×', '÷'].contains(value);
        final isSpecial = ['AC', 'DEL', '%'].contains(value);
        final isEqual = value == '=';

        return button(
          value,
          color: isEqual
              ? dark
              : isOperator
                  ? operatorColor
                  : isSpecial
                      ? grey
                      : Colors.white,
          textColor: isEqual ? Colors.white : dark,
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: dark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Calculator',
          style: TextStyle(color: dark, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const SizedBox(height: 15),

            // LAYAR KALKULATOR
            Container(
              width: double.infinity,
              height: 180,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: dark,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'PERHITUNGAN',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                      letterSpacing: 2,
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      expression,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 22,
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      display,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // SUSUNAN TOMBOL
            Expanded(
              child: Column(
                children: [
                  buttonRow(['AC', 'DEL', '%', '÷']),
                  buttonRow(['7', '8', '9', '×']),
                  buttonRow(['4', '5', '6', '-']),
                  buttonRow(['1', '2', '3', '+']),
                  buttonRow(['0', '.', '=']),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
