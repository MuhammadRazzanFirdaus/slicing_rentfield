import 'package:flutter/material.dart';
import 'package:sewa_lapangan/widgets/app_bar.dart';
import 'package:sewa_lapangan/widgets/card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: customAppBar(
        title: "Sport Courts",
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Icon(Icons.shopping_cart_outlined),
          ),
        ],
        automaticallyImplyLeading: false
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ListView.separated(
          itemCount: 6,
          separatorBuilder: (context, index) {
            return SizedBox(height: 15);
          },
          itemBuilder: (context, index) {
            return CustomCard();
          },
        ),
      ),
    );
  }
}
