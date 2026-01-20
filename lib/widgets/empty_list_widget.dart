import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../core/app_strings.dart';
import '../core/assets.dart';

class EmptyListWidget extends StatelessWidget {
  const EmptyListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(AppImages.emptyList),

        Text(
          AppStrings.emptyListTitle,

          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
      ],
    );
  }
}
