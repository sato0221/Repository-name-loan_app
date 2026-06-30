import 'package:flutter/material.dart';

class RepaymentPage extends StatelessWidget {
  const RepaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("返済"),
      ),
      body: const Center(
        child: Text("返済画面"),
      ),
    );
  }
}