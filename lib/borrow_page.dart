import 'package:flutter/material.dart';

class BorrowPage extends StatelessWidget {
  const BorrowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("借入"),
      ),
      body: const Center(
        child: Text("借入画面"),
      ),
    );
  }
}