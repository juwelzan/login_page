import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget widgetHelper({required String text, required bool isOk}) {
  return Row(
    children: [
      Icon(
        isOk ? Icons.check_box : Icons.check_box_outline_blank_rounded,
        color: isOk ? Colors.green : Colors.red,
      ),
      Text(
        text,
        style: TextStyle(
          color: isOk ? Colors.green : Colors.red,
          fontSize: 15.sp,
        ),
      ),
    ],
  );
}
