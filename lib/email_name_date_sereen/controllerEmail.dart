// ignore_for_file: file_names, non_constant_identifier_names, avoid_types_as_parameter_names, deprecated_member_use, unnecessary_import

import 'package:bottom_picker/bottom_picker.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ControllerEmail extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController birthdayController = TextEditingController();
  RxBool nameValid = true.obs;
  RxBool emailValidation = true.obs;
  late RxString birthday = "".obs;
  late String bir = "";
  late DateTime date;
  late DateTime te;
  RxString yer = "".obs;
  RxDouble expandBox = 290.0.obs;

  @override
  void onInit() {
    emailController.addListener(emailChack);
    nameController.addListener(nameValidation);
    birthdayController.addListener(birth);
    super.onInit();
  }

  @override
  void dispose() {
    emailController.removeListener(emailChack);
    emailController.dispose();
    nameController.removeListener(nameValidation);
    birthdayController.removeListener(birth);
    nameController.dispose();
    super.dispose();
  }

  void emailChack() {
    emailValidation.value = EmailValidator.validate(emailController.text);
    if (nameValid.value &&
        emailValidation.value &&
        birthdayController.text.isNotEmpty &&
        nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty) {
      expandBox.value = 330.0;
      print(expandBox.value);
    } else if (!nameValid.value && !emailValidation.value) {
      expandBox.value = 330.0;
      print(expandBox.value);
    } else if (!nameValid.value) {
      expandBox.value = 313.0;
      print(expandBox.value);
    } else if (!emailValidation.value) {
      expandBox.value = 313.0;
      print(expandBox.value);
    } else {
      expandBox.value = 290.0;
      print(expandBox.value);
    }
  }

  void birth() {
    if (nameValid.value &&
        emailValidation.value &&
        birthdayController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        nameController.text.isNotEmpty) {
      expandBox.value = 330.0;
      print(expandBox.value);
    } else if (!nameValid.value && !emailValidation.value) {
      expandBox.value = 330.0;
      print(expandBox.value);
    } else if (!nameValid.value) {
      expandBox.value = 313.0;
      print(expandBox.value);
    } else if (!emailValidation.value) {
      expandBox.value = 313.0;
      print(expandBox.value);
    } else {
      expandBox.value = 290.0;
      print(expandBox.value);
    }
  }

  void nameValidation() {
    if (nameController.text.length <= 3) {
      nameValid.value = false;
    } else {
      nameValid.value = true;
    }
    if (nameValid.value &&
        emailValidation.value &&
        birthdayController.text.isNotEmpty &&
        nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty) {
      expandBox.value = 330.0;
    } else if (!nameValid.value && !emailValidation.value) {
      expandBox.value = 330.0;
    } else if (!nameValid.value) {
      expandBox.value = 313.0;
    } else if (!emailValidation.value) {
      expandBox.value = 313.0;
    } else {
      expandBox.value = 290.0;
    }
  }

  void birthDatyPic(BuildContext context) {
    BottomPicker.date(
      initialDateTime: bir.isEmpty ? DateTime.now() : date,
      titleAlignment: Alignment.center,
      pickerTitle: Text(
        "Select Your BrithDay",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
      ),
      pickerTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18.sp,
        color: Colors.white,
      ),
      titlePadding: EdgeInsets.all(10),
      backgroundColor: Color(0xFF0D1164),
      buttonSingleColor: Colors.black54,
      buttonContent: Center(
        child: Text("Selects", style: TextStyle(fontSize: 15.sp)),
      ),

      onChange: (Value) {
        date = Value;

        bir = "${date.year}-${date.month}-${date.day}";
        yer.value = "";
        birthday.value = bir;
        birthdayController.text = bir;
      },
    ).show(context);
  }
}
