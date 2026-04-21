import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/widgets/card_duration.dart';

class PackageDuration extends StatelessWidget {
  const PackageDuration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Package Duration",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        centerTitle: true,
        elevation: 2,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.transparent,
      ),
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
