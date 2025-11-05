// ignore_for_file: must_be_immutable

import 'package:bmi/get_fuction/function.dart';
import 'package:bmi/widgets/age.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../widgets/weight.dart';
import 'bmi_result.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  MyFunction controller = Get.put(MyFunction());

  // ✅ Validation function
  bool _validateInputs() {
    if (controller.genderIndex.value == -1) {
      Get.snackbar("Validation Error", "Please select gender",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    }

    if (controller.currentValue.value <= 0) {
      Get.snackbar("Validation Error", "Please set your height",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    }

    if (controller.weight.value <= 0) {
      Get.snackbar("Validation Error", "Please set your weight",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    }

    if (controller.age.value <= 0) {
      Get.snackbar("Validation Error", "Please set your age",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "BMI CALCULATOR",
          style: TextStyle(
              color: Colors.white,
              fontSize: 24.sp,
              fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple,
      ),
      body: Column(children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(8),
            child: Column(
              spacing: 20.h,
              children: [
                SizedBox(
                  child: Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          buildButton(
                              'Male',
                              0,
                              Icon(
                                Icons.male,
                                size: 90.sp,
                              )),
                          buildButton(
                              "Female",
                              1,
                              Icon(
                                Icons.female,
                                size: 90.sp,
                              )),
                        ],
                      )),
                ),
                SizedBox(
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: const LinearGradient(
                          colors: [Colors.deepPurple, Colors.purple],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Height:",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 28.sp,
                                fontWeight: FontWeight.bold),
                          ),
                          Obx(() => Slider(
                              activeColor: Colors.yellow,
                              min: 0,
                              max: 300,
                              label: controller.currentValue.value
                                  .toStringAsFixed(0),
                              value: controller.currentValue.value,
                              onChanged: (value) {
                                controller.updateValue(value);
                                double totalInches = value / 2.54;
                                controller.feet.value = totalInches ~/ 12;
                                controller.inches.value =
                                    (totalInches % 12).round();
                              })),
                          Obx(() {
                            return Column(
                              children: [
                                Text(
                                  "${controller.currentValue.value.toInt()} cm",
                                  style: TextStyle(
                                      color: Colors.yellow,
                                      fontSize: 24.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  "${controller.feet.value} Feet ${controller.inches.value} Inch",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            );
                          }),
                          SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 80.w,
                                  child: TextField(
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                        filled: true,
                                        hintText: "Feet",
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10))),
                                    onChanged: (value) {
                                      int feet = int.tryParse(value) ?? 0;
                                      controller.updateFromFeetInch(
                                          feet, controller.inches.value);
                                    },
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                SizedBox(
                                  width: 80.w,
                                  child: TextField(
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                        hintText: "Inch",
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10))),
                                    onChanged: (value) {
                                      int inch = int.tryParse(value) ?? 0;
                                      controller.updateFromFeetInch(
                                          controller.feet.value, inch);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Weight(), AgeWidgets()],
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ]),
      bottomSheet: GestureDetector(
        onTap: () {
          // ✅ Validation Check before navigating
          if (_validateInputs()) {
            Get.to(BMIResult(
              weight: controller.weight,
              height: controller.currentValue,
            ));
          }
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
              "Calculate BMI",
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

  Widget buildButton(String text, int index, Icon icon) {
    bool isSelected = controller.genderIndex.value == index;

    return GestureDetector(
      onTap: () => controller.genderIndex.value = index,
      child: Container(
        height: 180.h,
        width: 150.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected ? Colors.blue : Colors.purple,
        ),
        child: Column(
          children: [
            Icon(
              icon.icon,
              size: 90.sp,
              color: isSelected ? Colors.white : Colors.black,
            ),
            Text(
              text,
              style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontSize: 30.sp),
            )
          ],
        ),
      ),
    );
  }
}
