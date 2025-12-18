import 'package:flutter/material.dart';
import 'constant.dart';

enum Gender { male, female }

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  double _height = 170;
  int _weight = 74;
  Gender? selectedGender;

  void _calculateBMI() {
    if (selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى اختيار الجنس أولاً'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    double bmi = _weight / ((_height / 100) * (_height / 100));

    String result;
    Color resultColor;

    if (bmi < 18.5) {
      result = 'نحيف';
      resultColor = AppColors.underWeight;
    } else if (bmi < 25) {
      result = 'طبيعي';
      resultColor = AppColors.normal;
    } else if (bmi < 30) {
      result = 'وزن زائد';
      resultColor = AppColors.overWeight;
    } else {
      result = 'سمنة';
      resultColor = AppColors.obese;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('BMI Result', textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              bmi.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              result,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: resultColor,
              ),
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: resultColor,
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  Widget _genderCard(Gender gender, IconData icon, String label, Color color) {
    final bool isSelected = selectedGender == gender;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedGender = gender),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 150,
          decoration: BoxDecoration(
            color: isSelected ? color : AppColors.cardBg,
            borderRadius: BorderRadius.circular(18),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    )
                  ]
                : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 80, color: isSelected ? Colors.white : color),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                _genderCard(Gender.male, Icons.male, 'Male', AppColors.male),
                const SizedBox(width: 16),
                _genderCard(
                    Gender.female, Icons.female, 'Female', AppColors.female),
              ],
            ),
            const SizedBox(height: 25),
            Container(
              height: 170,
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('HEIGHT',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(
                    '${_height.toStringAsFixed(0)} cm',
                    style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  Slider(
                    value: _height,
                    min: 100,
                    max: 220,
                    activeColor: AppColors.primary,
                    onChanged: (value) => setState(() => _height = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Container(
              height: 170,
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('WEIGHT',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(
                    '$_weight kg',
                    style: const TextStyle(
                        fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle, size: 34),
                        color: Colors.red,
                        onPressed: () => setState(() => _weight--),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle, size: 34),
                        color: Colors.green,
                        onPressed: () => setState(() => _weight++),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 30,
            ),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: _calculateBMI,
                child: const Text(
                  'CALCULATE BMI',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
