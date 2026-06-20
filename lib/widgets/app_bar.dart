import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

AppBar customAppBar({
  required String title,
  List<Widget>? actions,
  required bool automaticallyImplyLeading,
  bool centerTitle = true,
}) {
  return AppBar(
    title: Text(
      title,
      style: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 20,
      ),
    ),
    centerTitle: centerTitle,
    automaticallyImplyLeading: automaticallyImplyLeading,
    elevation: 2,
    shadowColor: Colors.black,
    surfaceTintColor: Colors.transparent,
    actions: actions,
  );
}