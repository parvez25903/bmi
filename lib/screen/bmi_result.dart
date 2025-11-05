import 'package:bmi/screen/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../get_fuction/function.dart';

class BMIResult extends StatefulWidget {
  final RxDouble weight;
  final RxDouble height;

  BMIResult({required this.weight, required this.height});

  @override
  State<BMIResult> createState() => _BMIResultState();
}

class _BMIResultState extends State<BMIResult> {
  final MyFunction controller = Get.put(MyFunction());
  late double bmi;
  late String status;
  late String advice;

  @override
  void initState() {
    super.initState();
    double heightInMeters = widget.height.value / 100;
    bmi = widget.weight.value / (heightInMeters * heightInMeters);

    if (bmi < 18.5) {
      status = "Underweight";
    } else if (bmi < 25) {
      status = "Normal";
    } else if (bmi < 30) {
      status = "Overweight";
    } else {
      status = "Obese";
    }

    advice = _getAdvice(status);
    _saveBMIResult(); // ✅ এখানে কল করা হবে
  }

  Future<void> _saveBMIResult() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('bmi_value', bmi);
    await prefs.setString('bmi_status', status);
    await prefs.setString('bmi_advice', advice);
  }

  String _getAdvice(String status) {
    switch (status) {
      case "Underweight":
        return "Try to eat more nutritious food and maintain a balanced diet.";
      case "Normal":
        return "Great job! Keep maintaining your healthy lifestyle.";
      case "Overweight":
        return "Exercise regularly and avoid high-calorie food.";
      case "Obese":
        return "Consult a nutritionist and focus on a healthy weight-loss plan.";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    if (status == "Underweight")
      bgColor = Colors.blueAccent;
    else if (status == "Normal")
      bgColor = Colors.green;
    else if (status == "Overweight")
      bgColor = Colors.orangeAccent;
    else
      bgColor = Colors.redAccent;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your BMI Result"),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Text("BMI: $bmi\nStatus: $status\nAdvice: $advice"),
      ),
      bottomSheet: GestureDetector(
        onTap: () {
          Get.offAll(HomePage());
        },
        child: Container(
          height: 60.h,
          width: double.infinity,
          decoration: const BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12), topRight: Radius.circular(12))),
          child: Center(
            child: Text(
              "Calculate Again",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
