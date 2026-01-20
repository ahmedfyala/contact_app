import 'package:flutter/material.dart';

import '../model/contact_model.dart';
import 'card_item.dart';

class GridListItems extends StatefulWidget {
  const GridListItems({super.key});

  @override
  State<GridListItems> createState() => _GridListItemsState();
}

class _GridListItemsState extends State<GridListItems> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.59,
        ),
        itemCount: ContactModel.contacts.length,
        itemBuilder: (context, index) {
          final contact = ContactModel.contacts[index];
          return CardItem(
            contact: contact,
            onDelete: () {
              setState(() {
                ContactModel.contacts.removeAt(index);
              });
            },
          );
        },
      ),
    );
  }
}
