// ignore_for_file: must_be_immutable

import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'package:text_field_validation/email_name_date_sereen/controllerEmail.dart';

class EmailNameScreen extends StatelessWidget {
  EmailNameScreen({super.key});
  ControllerEmail controller = Get.put<ControllerEmail>(ControllerEmail());
  Duration duration = Duration(milliseconds: 500);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20.sp),
        child: Form(
          child: Obx(() {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DelayedDisplay(
                  delay: duration,
                  child: Container(
                    padding: EdgeInsets.all(10.sp),
                    height: controller.expandBox.value.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xFF0D1164),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black,
                          offset: Offset(0, 5),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                    child: Form(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Gap(10.h),
                          Center(
                            child: DelayedDisplay(
                              delay: Duration(
                                milliseconds: duration.inMilliseconds + 300,
                              ),
                              slidingBeginOffset: Offset(0.5, 0.0),
                              child: Text("Create Account"),
                            ),
                          ),
                          Gap(15.h),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              DelayedDisplay(
                                delay: Duration(
                                  milliseconds: duration.inMilliseconds + 600,
                                ),
                                slidingBeginOffset: Offset(0.5, 0.0),
                                child: TextFormField(
                                  controller: controller.nameController,
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                    errorText: controller.nameValid.value
                                        ? null
                                        : "invalit name",

                                    labelText: "Name",
                                    hintText: "Enter Full Name",
                                    prefixIcon: Icon(
                                      Icons.perm_identity,
                                      size: 30.sp,
                                    ),
                                  ),
                                ),
                              ),
                              Gap(18.h),
                              DelayedDisplay(
                                delay: Duration(
                                  milliseconds: duration.inMilliseconds + 900,
                                ),
                                slidingBeginOffset: Offset(0.5, 0.0),
                                child: TextFormField(
                                  controller: controller.emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: InputDecoration(
                                    errorText: controller.emailValidation.value
                                        ? null
                                        : "invalid email",
                                    labelText: "Email",
                                    hintText: "Enter Valide email",
                                    prefixIcon: Icon(Icons.email, size: 30.sp),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Gap(18.h),
                          DelayedDisplay(
                            delay: Duration(
                              milliseconds: duration.inMilliseconds + 1200,
                            ),
                            slidingBeginOffset: Offset(0.5, 0.0),
                            child: TextFormField(
                              controller: controller.birthdayController,
                              keyboardType: TextInputType.none,
                              decoration: InputDecoration(
                                labelText: "Brith Day",
                                hintText: "Select Day →",
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    controller.birthDatyPic(context);
                                  },
                                  icon: Icon(
                                    Icons.date_range_outlined,
                                    size: 30.sp,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Gap(18.h),
                          if (controller.emailValidation.value &&
                              controller.nameValid.value &&
                              controller.birthdayController.text.isNotEmpty &&
                              controller.nameController.text.isNotEmpty &&
                              controller.emailController.text.isNotEmpty)
                            SizedBox(
                              width: 200.w,
                              child: DelayedDisplay(
                                delay: Duration(
                                  milliseconds: duration.inMilliseconds,
                                ),

                                child: IconButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      "passwordC",
                                      arguments: {
                                        "name": controller.nameController.text,
                                        "email":
                                            controller.emailController.text,
                                        "brithday":
                                            controller.birthdayController.text,
                                      },
                                    );
                                  },
                                  icon: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 20.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          Gap(10.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
