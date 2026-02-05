import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

class genrateqr extends StatefulWidget {
  const genrateqr({super.key});

  @override
  State<genrateqr> createState() => _genrateqrState();
}

class _genrateqrState extends State<genrateqr> {
  String qrResult = 'SCANNED DATA APPEARS HERE';
  Future<void> scanqr() async {
    try {
      final QrCode = await FlutterBarcodeScanner.scanBarcode(
        '#ff6666',
        'cancel',
        true,
        ScanMode.QR,
      );
      if (!mounted) return;
      setState(() {
        this.qrResult = QrCode.toString();
      });
    } on PlatformException catch (e) {
      qrResult = 'unable to read this';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('qr code scanner')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 40),
            Text("$qrResult", style: TextStyle(color: Colors.black)),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('san code'),
            ),
          ],
        ),
      ),
    );
  }
}
