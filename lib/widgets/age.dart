
// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../get_fuction/function.dart';

class AgeWidgets extends StatelessWidget {
  final MyFunction controller = Get.put(MyFunction());
  final TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160.h,
     
      width: 160.w,
      child: Obx(() {
        // controller থেকে TextField এ value সেট করা
        textController.text = controller.age.value.toStringAsFixed(0);

        return Card(
          color: Colors.purple,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "AGE/ Years",
                style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 20.sp),
              ),
        
              // TextField
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: TextField(
                    controller: textController,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 25.sp,
                        fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        int? newValue = int.tryParse(value);
                        if (newValue != null) {
                          controller.age.value = newValue;
                        }
                      }
                    }),
              ),
        
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FloatingActionButton(
                    heroTag: "btn1",
                    mini: true,
                    onPressed: () {
                      if (controller.age.value > 1) {
                        controller.age.value--;
                      }
                    },
                    child: Icon(Icons.remove),
                  ),
                  FloatingActionButton(
                    heroTag: "btn2",
                    mini: true,
                    onPressed: () {
                      controller.age.value++;
                    },
                    child: Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}