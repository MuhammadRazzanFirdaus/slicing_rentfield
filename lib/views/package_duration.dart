import 'package:flutter/material.dart';
import 'package:sewa_lapangan/widgets/app_bar.dart';
import 'package:sewa_lapangan/widgets/card_duration.dart';

class PackageDuration extends StatelessWidget {
  const PackageDuration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: customAppBar(title: "Package Duration", automaticallyImplyLeading: true),
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: ListView.separated(
        itemCount: 3,
        separatorBuilder: (context, index) {
          return SizedBox(height: 10,);},
        itemBuilder: (context, index) {
          return CardDuration();
        },
      ),
      ),
    );
  }
}
