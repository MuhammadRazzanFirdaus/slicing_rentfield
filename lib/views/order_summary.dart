import 'package:flutter/material.dart';
import 'package:from_css_color/from_css_color.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sewa_lapangan/views/payment_method.dart';
import 'package:sewa_lapangan/widgets/app_bar.dart';
import 'package:sewa_lapangan/widgets/button.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: customAppBar(
        title: "Order Summary",
        automaticallyImplyLeading: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 30, horizontal: 30),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Basketball Court A",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Indoor || Air Conditioned",
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                    SizedBox(height: 25),
                    Row(
                      children: [
                        Icon(Icons.calendar_month_outlined),
                        Text(
                          "Date",
                          style: GoogleFonts.poppins(
                            color: fromCssColor('#4B5563'),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Monday, Apr 30",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30,
                      child: Center(child: Divider(thickness: 1)),
                    ),
                    Row(
                      children: [
                        Icon(Icons.hourglass_bottom_outlined),
                        Text(
                          "Duration",
                          style: GoogleFonts.poppins(
                            color: fromCssColor('#4B5563'),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "2 Hours",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30,
                      child: Center(child: Divider(thickness: 1)),
                    ),
                    Row(
                      children: [
                        Icon(Icons.discount_outlined),
                        Text(
                          "Price per Hour",
                          style: GoogleFonts.poppins(
                            color: fromCssColor('#4B5563'),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 50.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 45),
                    Row(
                      children: [
                        Text(
                          "Subtotal (2 hours)",
                          style: GoogleFonts.poppins(
                            color: fromCssColor('#4B5563'),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 50.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          "Service Fee",
                          style: GoogleFonts.poppins(
                            color: fromCssColor('#4B5563'),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 5.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          "Total",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 105.000",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListTile(
                  title: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: Icon(Icons.info),
                      ),
                      Text(
                        "Booking Policy",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Text(
                      "Free cancellation up to 5 hours before your booking time. Equipment rental available on-site, my brooo",
                      style: GoogleFonts.poppins(
                        color: fromCssColor('#4B5563'),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              CustomButton(
                textButton: "Choose Payment Method",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PaymentMethod()),
                  );
                },
                rounded: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
