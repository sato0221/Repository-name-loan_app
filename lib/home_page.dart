import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'borrow_page.dart';
import 'repayment_page.dart';
import 'other_page.dart';
import 'widgets/menu_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final formatter = NumberFormat('#,###');

  int available = 300000;
  int balance = 200000;

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("ホーム"),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
                          Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.notifications,
                      color: Colors.red,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text("お客さまへのお知らせ"),
                    ),
                    Icon(Icons.chevron_right),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      "利用可能額",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "¥${formatter.format(available)}",
                      style: const TextStyle(
                        fontSize: 40,
                        color: Color(0xff00A651),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Divider(),

                    const SizedBox(height: 20),

                    const Text(
                      "利用残高",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "¥${formatter.format(balance)}",
                      style: const TextStyle(
                        fontSize: 40,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 30),

Row(
  children: [
    Expanded(
      child: SizedBox(
        height: 55,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const BorrowPage(),
              ),
            );
          },
          icon: const Icon(Icons.account_balance_wallet),
          label: const Text("借入"),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xff00695C),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
      ),
    ),

    const SizedBox(width: 15),

    Expanded(
      child: SizedBox(
        height: 55,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const RepaymentPage(),
              ),
            );
          },
          icon: const Icon(Icons.payments),
          label: const Text("返済"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
      ),
    ),
  ],
),

const SizedBox(height: 18),

SizedBox(
  width: double.infinity,
  height: 55,
  child: OutlinedButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const OtherPage(),
        ),
      );
    },
    icon: const Icon(Icons.settings, color: Colors.teal),
    label: const Text(
      "その他手続き",
      style: TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
    ),
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: Colors.grey),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
    ),
  ),
),

const SizedBox(height: 30),

GridView.count(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  crossAxisCount: 4,
  mainAxisSpacing: 20,
  crossAxisSpacing: 20,
  children: const [
    MenuItem(Icons.account_balance_wallet, "残高照会"),
    MenuItem(Icons.phone_android, "スマホATM"),
    MenuItem(Icons.language, "インターネット"),
    MenuItem(Icons.qr_code, "PayPayチャージ"),
  ],
),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "ホーム",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "借入",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payments),
            label: "返済",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu),
            label: "その他",
          ),
        ],
      ),
    );
  }
}