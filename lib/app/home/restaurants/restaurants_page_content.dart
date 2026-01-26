import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class RestaurantsPageContent extends StatelessWidget {
  const RestaurantsPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('restaurants')
          .orderBy('rating', descending: true)
          .snapshots(),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.hasError) {
          return Center(child: Text('Something went wrong'));
        }

        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return Center(child: Text('Loading'));
        }

        final documents = asyncSnapshot.data!.docs;

        return ListView(
          children: [
            for (final document in documents) ...[
              Padding(
                padding: const EdgeInsets.all(40.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(document['name']),
                        Text(document['burger']),
                      ],
                    ),
                    Text(document['rating'].toString()),
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
