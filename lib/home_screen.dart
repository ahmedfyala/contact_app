import 'package:contact_app/core/assets.dart';
import 'package:contact_app/core/colors.dart';
import 'package:contact_app/widgets/empty_list_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
      backgroundColor: AppColors.baseColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Image.asset(AppImages.routeLogo, width: 117, height: 39),
      ),

      body: Column(children: []),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            // shape: RoundedRectangleBorder(),
            backgroundColor: Colors.red,
            onPressed: () {},
            child: Icon(Icons.delete, color: Colors.white),
          ),
          SizedBox(height: 15),
          FloatingActionButton(
            // shape: RoundedRectangleBorder(),
            backgroundColor: AppColors.secoundColor,
            onPressed: () {},
            child: Icon(Icons.add, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
