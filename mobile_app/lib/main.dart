import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const LuckyDrawApp());
}

class LuckyDrawApp extends StatelessWidget {
  const LuckyDrawApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lucky Draw',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const LuckyDrawScreen(),
    );
  }
}

class LuckyDrawScreen extends StatefulWidget {
  const LuckyDrawScreen({super.key});

  @override
  State<LuckyDrawScreen> createState() => _LuckyDrawScreenState();
}

class _LuckyDrawScreenState extends State<LuckyDrawScreen> {
  final Random _random = Random();
  String _currentTicket = '---';
  bool _isRolling = false;

  void _drawRandomNumber() {
    if (_isRolling) return;

    setState(() {
      _isRolling = true;
    });

    int ticks = 0;
    const totalTicks = 15;

    // Rapidly cycles through numbers before landing on the final draw
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      ticks++;
      final number = _random.nextInt(500) + 1; // Generates 1 to 500
      final formatted = number.toString().padLeft(
        3,
        '0',
      ); // Formats as 001 to 500

      setState(() {
        _currentTicket = formatted;
      });

      if (ticks >= totalTicks) {
        timer.cancel();
        setState(() {
          _isRolling = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AASTU SE/17 Lucky Draw'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'WINNING TICKET',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.0,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 220,
                height: 140,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _isRolling ? Colors.amber : Colors.indigo,
                    width: 3,
                  ),
                ),
                child: Text(
                  _currentTicket,
                  style: TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4.0,
                    color: _isRolling ? Colors.amber.shade800 : Colors.indigo,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 220,
                height: 54,
                child: FilledButton.icon(
                  onPressed: _isRolling ? null : _drawRandomNumber,
                  icon: const Icon(Icons.casino),
                  label: Text(
                    _isRolling ? 'Drawing...' : 'Draw Number',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
