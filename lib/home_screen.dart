import 'package:contact_app/core/assets.dart';
import 'package:contact_app/core/colors.dart';
import 'package:contact_app/model/contact_model.dart';
import 'package:contact_app/widgets/card_item.dart';
import 'package:contact_app/widgets/custom_buttom_sheet.dart';
import 'package:contact_app/widgets/empty_list_widget.dart';
import 'package:contact_app/widgets/grid_list_items.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.endContained,
      backgroundColor: AppColors.baseColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Image.asset(AppImages.routeLogo, width: 117, height: 39),
      ),

      body: ContactModel.contacts.isEmpty ? EmptyListWidget() : GridListItems(),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ContactModel.contacts.isEmpty
              ? SizedBox.shrink()
              : FloatingActionButton(
                  backgroundColor: Colors.red,
                  onPressed: () {
                    setState(() {
                      ContactModel.contacts.clear();
                    });
                  },
                  child: Icon(Icons.delete, color: Colors.white),
                ),
          SizedBox(height: 15),
          ContactModel.contacts.length == 3
              ? SizedBox()
              : FloatingActionButton(
                  // shape: RoundedRectangleBorder(),
                  backgroundColor: AppColors.secoundColor,
                  onPressed: () {
                    _showModalBottomSheet(context);
                    setState(() {});
                  },
                  child: Icon(Icons.add, color: Colors.white),
                ),
        ],
      ),
    );
  }

  void _showModalBottomSheet(BuildContext context) async {
    await showModalBottomSheet(
      isScrollControlled: true,

      backgroundColor: AppColors.baseColor,
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: CustomButtomSheet(),
        );
      },
    );
    setState(() {});
  }
}
