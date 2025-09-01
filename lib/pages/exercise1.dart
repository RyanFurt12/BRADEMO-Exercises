import 'package:flutter/material.dart';

class Exercise01 extends StatelessWidget {
  const Exercise01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Exercicio 1",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),
      body: Align(
        alignment: const Alignment(-0.4, -0.2),
        child: Container(
          width: 120,
          height: 120,
          color: Colors.red,
          padding: const EdgeInsets.all(12),
          child: const Text("Container 🫠"),
        ),
      ),
    );
  }
}