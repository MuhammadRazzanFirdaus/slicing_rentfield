import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/views/success_page.dart';
import 'package:sewa_lapangan/widgets/app_bar.dart';
import 'package:sewa_lapangan/widgets/button.dart';

class QrPage extends StatelessWidget {
  const QrPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: "QRIS Payment",
        automaticallyImplyLeading: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            child: Column(
              children: [
                Text(
                  "Payment Amount",
                  style: GoogleFonts.poppins(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Rp. 125.000",
                  style: GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.grey[300],
                  ),
                  child: Icon(Icons.qr_code_2_outlined, size: 300),
                ),
                SizedBox(height: 20),
                Text(
                  "Scan to Pay",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Point your camera at the QR code",
                  style: GoogleFonts.poppins(),
                ),
                SizedBox(height: 15),
                Text(
                  "Open your mobile banking or e-wallet app and scan the QR code above to complete your payment",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(),
                ),
                SizedBox(height: 30),
                CustomButton(
                  textButton: "I Have Paid",
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SuccessPage()));
                  },
                  rounded: 15,
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.share_outlined, size: 20),
                    SizedBox(width: 5),
                    Text(
                      "Share",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[500],
                      ),
                    ),
                    SizedBox(width: 20),
                    Icon(Icons.download_for_offline_sharp, size: 20),
                    SizedBox(width: 5),
                    Text(
                      "Save",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
