import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ticket_app/receipt_page.dart';

// biru
// Color.fromARGB(255, 37, 99, 235)

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    void showPaymentModal(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          child: Container(
            height: 455,
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Pembayaran Tunai",
                      style: GoogleFonts.poppins(
                        color: Color.fromARGB(255, 37, 99, 235),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.close,
                        color: Colors.grey[400],
                        weight: 100,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey[100],
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/money.png",
                            height: 135,
                            width: 135,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 30),

                    Text(
                      "Pembayaran Tunai",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    SizedBox(height: 10),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 70),
                      child: Text(
                        "Jika Pembayaran telah diterima, klik button konfirmasi pembayaran untuk menyelesaikan transaksi",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey[600],
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 70),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReceiptPage(),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 37, 99, 235),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Center(
                            child: Text(
                              "Konfirmasi Pembayaran",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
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
      );
    }

    void showCreditModal(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          child: Container(
            height: 530,
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Pembayaran Kartu Kredit",
                      style: GoogleFonts.poppins(
                        color: Color.fromARGB(255, 37, 99, 235),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.close,
                        color: Colors.grey[400],
                        weight: 100,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey[100],
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/credit_card.png",
                            height: 138,
                            width: 138,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 30),

                    Container(
                      width: 222,
                      height: 42,
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: BoxBorder.all(
                          color: const Color.fromRGBO(227, 242, 253, 1),
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "8810 7766 1234 9876",
                            style: GoogleFonts.inter(
                              color: Colors.blueGrey[700],
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                          Spacer(),

                          Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.file_copy,
                                  size: 11,
                                  color: Color.fromARGB(255, 37, 99, 235),
                                ),

                                Text(
                                  "Salin",
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Color.fromARGB(255, 37, 99, 235),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Transfer Pembayaran",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    SizedBox(height: 10),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 70),
                      child: Text(
                        "Pastikan nominal dan tujuan pembayaran sudah benar sebelum melanjutkan.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey[600],
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 70),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReceiptPage(),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 37, 99, 235),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Center(
                            child: Text(
                              "Konfirmasi Pembayaran",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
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
      );
    }

    void showQrisModal(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          child: Container(
            height: 455,
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Pembayaran QRIS",
                      style: GoogleFonts.poppins(
                        color: Color.fromARGB(255, 37, 99, 235),
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.close,
                        color: Colors.grey[400],
                        weight: 100,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.grey[100],
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/qris.png",
                            height: 138,
                            width: 138,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Scan QR untuk Membayar",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    SizedBox(height: 10),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 70),
                      child: Text(
                        "Gunakan aplikasi e-wallet atau mobile banking untuk scan QR di atas dan selesaikan pembayaran",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey[600],
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 70),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReceiptPage(),
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 37, 99, 235),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Center(
                            child: Text(
                              "Konfirmasi Pembayaran",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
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
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          "Pembayaran",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, top: 20),
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              padding: EdgeInsets.all(14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[100],
                        ),
                        child: Center(
                          child: Icon(
                            Icons.request_page_sharp,
                            color: Colors.blue[900],
                            size: 35,
                            weight: 300,
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Total Tagihan",
                            style: GoogleFonts.poppins(color: Colors.grey[400]),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Rp. 450.000",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        "Nama Pesanan",
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey[600],
                          fontSize: 16,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Tiket Dewasa - VIP",
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey[600],
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      Text(
                        "Tanggal",
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey[600],
                          fontSize: 16,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "5 Desember 2025",
                        style: GoogleFonts.poppins(
                          color: Colors.blueGrey[600],
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pilih Metode Pembayaran",
                  textAlign: TextAlign.right,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            InkWell(
              onTap: () => showPaymentModal(context),
              child: Container(
                padding: EdgeInsets.all(18),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.payments, color: Colors.green, size: 30),

                    SizedBox(width: 10),

                    Text(
                      "Tunai (Cash)",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),

                    Icon(Icons.keyboard_arrow_right, color: Colors.grey),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),

            InkWell(
              onTap: () => showCreditModal(context),
              child: Container(
                padding: EdgeInsets.all(18),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.credit_card_rounded,
                      color: Colors.deepPurple[600],
                      size: 30,
                    ),

                    SizedBox(width: 10),

                    Text(
                      "Kartu Kredit",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),

                    Icon(Icons.keyboard_arrow_right, color: Colors.grey),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),

            InkWell(
              onTap: () => showQrisModal(context),
              child: Container(
                padding: EdgeInsets.all(18),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.qr_code, color: Colors.blue, size: 30),

                    SizedBox(width: 10),

                    Text(
                      "QRIS / QR PAY",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Spacer(),

                    Icon(Icons.keyboard_arrow_right, color: Colors.grey),
                  ],
                ),
              ),
            ),

            SizedBox(height: 15),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Punya Pertanyaan?",
                  style: GoogleFonts.poppins(
                    color: Color.fromARGB(255, 156, 163, 175),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),

            SizedBox(height: 5),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                children: [
                  Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Color.fromARGB(255, 37, 99, 235),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.question_mark,
                        color: Colors.blue[900],
                        size: 18,
                      ),
                    ),
                  ),

                  SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hubungi Admin untuk Bantuan",
                        style: GoogleFonts.poppins(
                          color: Color.fromARGB(255, 107, 114, 128),
                          fontSize: 16,
                        ),
                      ),

                      Text(
                        "Pembayaran.",
                        style: GoogleFonts.poppins(
                          color: Color.fromARGB(255, 107, 114, 128),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
