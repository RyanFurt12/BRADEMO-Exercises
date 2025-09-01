import 'package:flutter/material.dart';
import 'package:flutter_app/pages/exercise1.dart';

class Exercise02 extends StatelessWidget {
  const Exercise02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Home Page",
          style: TextStyle(fontSize: 40),
        ),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          children: [
            const Text(
              "Esse é o Exercicio 2",
              style: TextStyle(fontSize: 30),
            ),
            const SizedBox(
              height: 80,
            ),
            TextButton(
                style: TextButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () => {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Exercise01()))
                    },
                child: const Text(
                  "Ir Ex1",
                  style: TextStyle(fontSize: 26),
                )),
          ],
        ),
      ),
    );
  }
}
