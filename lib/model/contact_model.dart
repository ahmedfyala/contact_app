import 'dart:io';

class ContactModel {
  final String name;
  final String phoneNumber;
  final String email;
  final File? imageFile;

  ContactModel({
    required this.name,
    required this.phoneNumber,
    required this.email,
    this.imageFile,
  });

  static List<ContactModel> contacts = [];
}
