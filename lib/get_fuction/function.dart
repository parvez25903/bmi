import 'package:get/get.dart';

class MyFunction extends GetxController {
  var genderIndex = 0.obs;

  // Height in cm
  RxDouble currentValue = 0.0.obs;

  // Weight and age
  RxDouble weight = 0.0.obs;
  RxInt age = 0.obs;

  // Height in feet & inches
  RxInt feet = 0.obs;
  RxInt inches = 0.obs;

  double get process => currentValue.value / 300;

  /// 👉 Update when user moves the cm slider
  void updateValue(double value) {
    currentValue.value = value;

    // convert cm → feet/inches
    double totalInches = value / 2.54;
    feet.value = (totalInches ~/ 12);
    inches.value = (totalInches % 12).round();
  }

  /// 👉 Update when user changes feet or inch manually
  void updateFromFeetInch(int newFeet, int newInch) {
    if (newFeet < 0) newFeet = 0;
    if (newInch < 0) newInch = 0;

    if (newInch >= 12) {
      newFeet += newInch ~/ 12;
      newInch = newInch % 12;
    }

    feet.value = newFeet;
    inches.value = newInch;

    // convert feet/inch → cm
    double totalInches = (newFeet * 12 + newInch).toDouble();
    double cm = totalInches * 2.54;
    currentValue.value = cm; // ✅ double to double (no type error)
  }
}
