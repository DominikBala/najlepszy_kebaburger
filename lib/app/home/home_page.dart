import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:najlepszy_kebaburger/app/home/add_opinion/add_opinion_page_content.dart';
import 'package:najlepszy_kebaburger/app/home/my_account/my_account_page_content.dart';
import 'package:najlepszy_kebaburger/app/home/restaurants/restaurants_page_content.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.user});

  final User user;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Najlepszy Kebaburger w Busku'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Builder(
        builder: (context) {
          if (currentIndex == 0) {
            return RestaurantsPageContent();
          }

          if (currentIndex == 1) {
            return AddOpinionPageContent(
              onSave: () {
                setState(() {
                  currentIndex = 0;
                });
              },
            );
          }

          return MyAccountPageContent(email: widget.user.email);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (newIndex) {
          setState(() {
            currentIndex = newIndex;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.reviews), label: 'Opinie'),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Dodaj'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Moje konto',
          ),
        ],
      ),
    );
  }
}
