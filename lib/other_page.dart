import 'package:flutter/material.dart';

class OtherPage extends StatelessWidget {
  const OtherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("その他手続き"),
      ),
      body: const Center(
        child: Text("その他手続き画面"),
      ),
    );
  }
}