import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Home_screen.dart';
import 'Notifilication.dart';

class catogory extends StatefulWidget {
  const catogory({super.key});
  static const List<String> category = [
    "All",
    "Novels",
    "Self Love",
    "Science",
    "Romantic",
  ];

  @override
  State<catogory> createState() => _catogoryState();
}

class _catogoryState extends State<catogory> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.search),
            Text(
              "Category",
              style: TextStyle(fontWeight: .bold, fontSize: 25),
            ),

            IconButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => notification()),
                );
              },
              icon: Icon(Icons.notifications_outlined),
            ),
          ],
        ),
        SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: catogory.category.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {},
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 8),
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),

                  child: Center(
                    child: Text(
                      catogory.category[index],
                      style: TextStyle(fontWeight: .bold, fontSize: 15),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
    Row(
      children: [
        BookCard(image: "assets/images/Frame19.png", title: "The Da vinci Code", price: "19.99"),
        BookCard(image: "assets/images/Frame20.png", title: "Carrie Fisher", price: "27.12"),
      ],
    ),

    Row(
      children: [
        BookCard(image: "assets/images/Frame21.png", title: "The Good Sister", price: "27.12"),
        BookCard(image: "assets/images/Frame22.png", title: "The Waiting", price: "27.12"),
      ],
    ),
        Row(
          children: [
            BookCard(image: "assets/images/Frame19.png", title: "The Da vinci Code", price: "19.99"),
            BookCard(image: "assets/images/Frame20.png", title: "Carrie Fisher", price: "27.12"),
          ],
        ),

        Row(
          children: [
            BookCard(image: "assets/images/Frame21.png", title: "The Good Sister", price: "27.12"),
            BookCard(image: "assets/images/Frame22.png", title: "The Waiting", price: "27.12"),
          ],
        ),

      ],
    );
  }
}

class BookCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;

  const BookCard({super.key, required this.image, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 214,
      width: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFFE0E0E0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image),
            Text(
              title,
              style: TextStyle(fontWeight: .bold, fontSize: 15),
            ),
            Text(
              "\$$price",
              style: TextStyle(
                color: Color(0xff54408C),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
