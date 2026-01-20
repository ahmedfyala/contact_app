import 'package:contact_app/model/contact_model.dart';
import 'package:flutter/material.dart';

import '../core/colors.dart';

class CardItem extends StatelessWidget {
  CardItem({super.key, required this.contact, this.onDelete});
  final ContactModel contact;
  void Function()? onDelete;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(22),
        ),
        color: AppColors.secoundColor,
        child: Column(
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 1 / 1,
                  child: ClipRRect(
                    child: Image.file(contact.imageFile!, fit: BoxFit.cover),
                    borderRadius: BorderRadiusGeometry.only(
                      topLeft: Radius.circular(22),
                      topRight: Radius.circular(22),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 9,
                  child: Container(
                    margin: EdgeInsets.all(8),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.secoundColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(contact.name),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.mail),
                      SizedBox(width: 10),
                      Text(contact.email),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.phone),
                      SizedBox(width: 10),
                      Text(contact.phoneNumber),
                    ],
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(16),
                      ),
                      backgroundColor: Colors.red,
                    ),
                    onPressed: () {
                      onDelete!();
                    },
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.delete, color: Colors.white),
                          SizedBox(width: 5),
                          Text("Delete", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
