import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticket_app/home_page.dart';

class ReceiptPage extends StatefulWidget {
  const ReceiptPage({super.key});

  @override
  State<ReceiptPage> createState() => _ReceiptPageState();
}

class _ReceiptPageState extends State<ReceiptPage> {
  @override
  Widget build(BuildContext context) {
    void showSuccessModal(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => GestureDetector(
          onTap: () {
            Navigator.pop(context); // tutup dialog

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          },
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: Color.fromARGB(255, 160, 240, 188)),
            ),
            backgroundColor: Color.fromARGB(255, 240, 255, 244),
            child: Container(
              height: 45,
              width: 352,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    color: Color.fromARGB(255, 0, 135, 70),
                    size: 20,
                  ),

                  SizedBox(width: 15),

                  Text(
                    "Bukti pembayaran berhasil di unduh!",
                    style: GoogleFonts.poppins(
                      color: Color.fromARGB(255, 0, 135, 70),
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: Text(
          "Bukti Pembayaran",
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),

        backgroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 50),
        child: Center(
          child: Container(
            padding: EdgeInsets.all(20),
            width: 450,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(29, 78, 216, 0.2),
                  ),

                  child: Center(
                    child: Icon(
                      Icons.check_rounded,
                      size: 36,
                      weight: 600,
                      color: Color.fromARGB(255, 37, 99, 235),
                    ),
                  ),
                ),

                SizedBox(height: 14),

                Text(
                  "Pembayaran Berhasil",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  "Transaksi kamu telah selesai.",
                  style: GoogleFonts.poppins(
                    color: Colors.blueGrey[500],
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "Detail pembelian ada dibawah ini.",
                  style: GoogleFonts.poppins(
                    color: Colors.blueGrey[500],
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 23),

                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color.fromARGB(255, 248, 250, 252),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Tiket untuk dewasa",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),

                              Text(
                                "VIP",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey[400],
                                ),
                              ),
                            ],
                          ),

                          Spacer(),

                          Text(
                            "Rp. 450.000",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 40),
                      Row(
                        children: [
                          Text(
                            "Total Pembayaran",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "Rp. 450.000",
                            style: GoogleFonts.poppins(
                              color: Color.fromARGB(255, 37, 99, 235),
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                      Divider(thickness: 1, color: Colors.grey[300]),
                    ],
                  ),
                ),

                SizedBox(height: 62),

                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: Color.fromARGB(255, 37, 99, 235),
                          ),
                        ),
                      ),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        width: 146,
                        height: 48,
                        child: Center(
                          child: Text(
                            "Kembali",
                            style: GoogleFonts.poppins(
                              color: Color.fromARGB(255, 37, 99, 235),
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),

                    Spacer(),

                    ElevatedButton(
                      onPressed: () => showSuccessModal(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 37, 99, 235),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      child: Container(
                        padding: EdgeInsets.all(10),
                        width: 146,
                        height: 48,
                        child: Center(
                          child: Text(
                            "Unduh Bukti",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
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
