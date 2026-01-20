import 'dart:io';

import 'package:contact_app/core/assets.dart';
import 'package:contact_app/core/colors.dart';
import 'package:contact_app/model/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

import 'custom_text_form_field.dart';

class CustomButtomSheet extends StatefulWidget {
  CustomButtomSheet({super.key});

  @override
  State<CustomButtomSheet> createState() => _CustomButtomSheetState();
}

class _CustomButtomSheetState extends State<CustomButtomSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();

  TextEditingController phoneController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  File? image;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () async {
                    ImagePicker picker = ImagePicker();
                    var imageFile = await picker.pickImage(
                      source: ImageSource.gallery,
                    );
                    if (imageFile != null) {
                      image = File(imageFile.path);
                    }

                    setState(() {});
                  },

                  child: ClipRRect(
                    child: image != null
                        ? Image.file(
                            image!,
                            width: 145,
                            height: 146,
                            fit: BoxFit.cover,
                          )
                        : Lottie.asset(AppImages.imagePicker, width: 140),
                    borderRadius: BorderRadiusGeometry.circular(22),
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ValueListenableBuilder(
                      valueListenable: nameController,
                      builder: (context, value, child) => Text(
                        nameController.text.isEmpty
                            ? '----------'
                            : nameController.text,
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Container(width: 200, child: Divider(color: Colors.white)),
                    SizedBox(height: 5),
                    ValueListenableBuilder(
                      valueListenable: phoneController,
                      builder: (context, value, child) => Text(
                        phoneController.text.isEmpty
                            ? '----------'
                            : phoneController.text,
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Container(width: 200, child: Divider(color: Colors.white)),
                    ValueListenableBuilder(
                      valueListenable: nameController,
                      builder: (context, value, child) => Text(
                        emailController.text.isEmpty
                            ? '----------'
                            : emailController.text,
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            CustomTextFormField(controller: nameController, labelText: 'Name'),

            SizedBox(height: 10),

            CustomTextFormField(
              controller: phoneController,
              labelText: 'Phone Number',
            ),

            SizedBox(height: 10),
            CustomTextFormField(
              controller: emailController,
              labelText: 'Email',
            ),

            SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                backgroundColor: AppColors.secoundColor,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  if (image == null) {
                    return;
                  }
                }
                ContactModel newContact = ContactModel(
                  name: nameController.text,
                  phoneNumber: phoneController.text,
                  email: emailController.text,
                  imageFile: image!,
                );

                ContactModel.contacts.add(newContact);
                Navigator.of(context).pop();
              },
              child: Text(
                'Add Contact',
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
