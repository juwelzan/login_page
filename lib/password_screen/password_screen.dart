// ignore_for_file: prefer_final_fields, must_be_immutable

import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'package:text_field_validation/password_screen/controllerPassword.dart';

import 'package:text_field_validation/password_screen/widget_helper.dart';

class PasswordScreen extends StatelessWidget {
  PasswordScreen({super.key});
  final controller = Get.put<ControllerPassword>(ControllerPassword());
  Duration duration = Duration(milliseconds: 500);

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as Map;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 20, right: 20),
        child: Form(
          key: controller.formKey,
          child: Obx(() {
            final btnShow =
                controller.confarmPassword.text ==
                    controller.passwordController.text &&
                controller.passwordController.text.isNotEmpty &&
                controller.confarmPassword.text.isNotEmpty &&
                controller.boderError.value;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DelayedDisplay(
                  delay: Duration(milliseconds: duration.inMilliseconds),

                  child: Container(
                    padding: EdgeInsets.all(10),
                    alignment: Alignment.center,
                    height: controller.epandBox.value.h,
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 30.h,
                          child: DelayedDisplay(
                            delay: Duration(
                              milliseconds: duration.inMilliseconds + 300,
                            ),
                            slidingBeginOffset: Offset(1.0, 0.0),
                            child: Text("Create Password"),
                          ),
                        ),
                        Gap(20.h),
                        DelayedDisplay(
                          delay: Duration(
                            milliseconds: duration.inMilliseconds + 600,
                          ),
                          slidingBeginOffset: Offset(1.0, 0.0),
                          child: TextFormField(
                            validator: (value) {
                              if (!controller.boderError.value) {
                                return "All required";
                              } else {
                                return null;
                              }
                            },
                            controller: controller.passwordController,
                            obscureText: controller.obscurePassword.value,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  controller.obscurePassword.value =
                                      !controller.obscurePassword.value;
                                },
                                icon: Icon(
                                  controller.obscurePassword.value
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                              ),
                              hintText: "Enter Password",
                              labelText: "password",
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        DelayedDisplay(
                          delay: Duration(
                            milliseconds: duration.inMilliseconds + 800,
                          ),
                          slidingBeginOffset: Offset(1.0, 0.0),
                          child: widgetHelper(
                            text: 'Lenght 8 required',
                            isOk: controller.lenght.value,
                          ),
                        ),
                        DelayedDisplay(
                          delay: Duration(
                            milliseconds: duration.inMilliseconds + 1000,
                          ),
                          slidingBeginOffset: Offset(1.0, 0.0),
                          child: widgetHelper(
                            text: '1 special simbol required',
                            isOk: controller.special.value,
                          ),
                        ),
                        DelayedDisplay(
                          delay: Duration(
                            milliseconds: duration.inMilliseconds + 1200,
                          ),
                          slidingBeginOffset: Offset(1.0, 0.0),
                          child: widgetHelper(
                            text: '1 lowercase required [a-z]',
                            isOk: controller.lowercase.value,
                          ),
                        ),
                        DelayedDisplay(
                          delay: Duration(
                            milliseconds: duration.inMilliseconds + 1400,
                          ),
                          slidingBeginOffset: Offset(1.0, 0.0),
                          child: widgetHelper(
                            text: '1 uppercase required [A-Z]',
                            isOk: controller.uppercase.value,
                          ),
                        ),
                        DelayedDisplay(
                          delay: Duration(
                            milliseconds: duration.inMilliseconds + 1600,
                          ),
                          slidingBeginOffset: Offset(1.0, 0.0),
                          child: widgetHelper(
                            text: '1 number required [0-9]',
                            isOk: controller.number.value,
                          ),
                        ),
                        SizedBox(height: 20),
                        DelayedDisplay(
                          delay: Duration(
                            milliseconds: duration.inMilliseconds + 1900,
                          ),
                          slidingBeginOffset: Offset(1.0, 0.0),
                          child: TextFormField(
                            obscureText: controller.obscureConformPass.value,
                            controller: controller.confarmPassword,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  controller.obscureConformPass.value =
                                      !controller.obscureConformPass.value;
                                },
                                icon: Icon(
                                  controller.obscureConformPass.value
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                              ),
                              errorText: controller.confarmPass.value
                                  ? null
                                  : "not match Password",

                              hintText: "Enter Conform Password",
                              labelText: "conform password",
                            ),
                          ),
                        ),
                        Gap(20.h),
                        if (btnShow)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.popAndPushNamed(
                                    context,
                                    "emailForm",
                                  );
                                },
                                icon: Icon(
                                  Icons.arrow_back_ios,
                                  fontWeight: FontWeight.bold,
                                  size: 20.sp,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  Navigator.pushNamed(
                                    context,
                                    "dashboard",
                                    arguments: {
                                      "name": data["name"],
                                      "email": data["email"],
                                      "brithday": data["brithday"],
                                      "password":
                                          controller.confarmPassword.text,
                                    },
                                  );
                                },
                                icon: Icon(
                                  Icons.arrow_forward_ios,
                                  size: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                      ],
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
