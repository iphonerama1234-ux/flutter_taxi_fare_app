import 'package:flutter/material.dart';
import '../widgets/red_taxi_widget.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  final TextEditingController _distanceController = TextEditingController();
  final TextEditingController _trafficTimeController = TextEditingController();

  double _totalFare = 0.0;
  String? _errorMessage;

  @override
  void dispose() {
    _distanceController.dispose();
    _trafficTimeController.dispose();
    super.dispose();
  }

  double _calculateTaxiFare(double distanceKm, double trafficMinutes) {
    if (distanceKm <= 0) return 0.0;

    double fare = 35.0;

    if (distanceKm > 1) {
      final tier1Km = (distanceKm.clamp(1.0, 10.0)) - 1.0;
      fare += tier1Km * 6.50;
    }

    if (distanceKm > 10) {
      final tier2Km = (distanceKm.clamp(10.0, 20.0)) - 10.0;
      fare += tier2Km * 7.00;
    }

    if (distanceKm > 20) {
      final tier3Km = (distanceKm.clamp(20.0, 40.0)) - 20.0;
      fare += tier3Km * 8.00;
    }

    if (distanceKm > 40) {
      final tier4Km = (distanceKm.clamp(40.0, 60.0)) - 40.0;
      fare += tier4Km * 8.50;
    }

    if (distanceKm > 60) {
      final tier5Km = (distanceKm.clamp(60.0, 80.0)) - 60.0;
      fare += tier5Km * 9.00;
    }

    if (distanceKm > 80) {
      final tier6Km = distanceKm - 80.0;
      fare += tier6Km * 10.50;
    }

    fare += trafficMinutes * 3.00;

    return fare;
  }

  void _onCalculatePressed() {
    final distanceText = _distanceController.text.trim();
    final trafficText = _trafficTimeController.text.trim();

    if (distanceText.isEmpty || trafficText.isEmpty) {
      setState(() {
        _errorMessage = 'กรุณากรอกข้อมูลให้ครบถ้วน';
      });
      return;
    }

    final distance = double.tryParse(distanceText);
    final trafficMinutes = double.tryParse(trafficText);

    if (distance == null ||
        trafficMinutes == null ||
        distance < 0 ||
        trafficMinutes < 0) {
      setState(() {
        _errorMessage = 'กรุณากรอกตัวเลขให้ถูกต้อง';
      });
      return;
    }

    setState(() {
      _errorMessage = null;
      _totalFare = _calculateTaxiFare(distance, trafficMinutes);
    });
  }

  void _onClearPressed() {
    setState(() {
      _distanceController.clear();
      _trafficTimeController.clear();
      _totalFare = 0.0;
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    const primaryRed = Color(0xFFD32F2F);
    const darkRed = Color(0xFFB71C1C);
    const softRedBg = Color(0xFFFFE5E5);
    const screenBg = Color(0xFFFFF5F5);

    return Scaffold(
      backgroundColor: screenBg,
      appBar: AppBar(
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Taxi Fare',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Center(
                        child: RedTaxiWidget(width: 124, height: 82),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'คำนวณค่าโดยสารแท็กซี่',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 22),

                      Row(
                        children: [
                          const Text(
                            'ระยะทาง (กิโลเมตร)',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF374151),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.local_taxi,
                            size: 16,
                            color: Colors.red.shade600,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _distanceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          hintText: 'กรุณากรอกระยะทาง',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 13,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Colors.red.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: primaryRed,
                              width: 1.8,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      Row(
                        children: [
                          const Text(
                            'เวลารถติด (นาที)',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF374151),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.access_alarm,
                            size: 16,
                            color: Colors.red.shade600,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _trafficTimeController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          hintText: 'กรุณากรอกเวลารถติด',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 13,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: Colors.red.shade200),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: primaryRed,
                              width: 1.8,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          onPressed: _onCalculatePressed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryRed,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'คำนวณค่าโดยสาร',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      SizedBox(
                        height: 42,
                        child: ElevatedButton(
                          onPressed: _onClearPressed,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade500,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'ยกเลิก',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: softRedBg,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'ค่าโดยสารแท็กซี่',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _totalFare.toStringAsFixed(2),
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: darkRed,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'บาท',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          if (_errorMessage != null)
            Container(
              width: double.infinity,
              color: darkRed,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}