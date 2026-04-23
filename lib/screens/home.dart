import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Notifilication.dart';

class hs extends StatefulWidget {
  const hs({super.key});

  @override
  State<hs> createState() => _hsState();
}

class _hsState extends State<hs> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.search),
            Text("Home", style: TextStyle(fontWeight: .bold, fontSize: 25)),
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
        CarouselSlider(
          options: CarouselOptions(
            height: 150, // نفس الارتفاع اللي كنتِ عاملاه (146 تقريباً)
            autoPlay: true, // يشتغل لوحده
            autoPlayInterval: Duration(seconds: 3), // يتحرك كل 3 ثواني
            enlargeCenterPage:
            true, // يخلي الكارت اللي في النص أكبر شوية (شكل شيك)
            viewportFraction:
            1.0, // يخلي الكارت واخد مساحة الشاشة مع ظهور حواف الكروت التانية
            aspectRatio: 16 / 9,
            autoPlayCurve: Curves.fastOutSlowIn,
            enableInfiniteScroll: true, // يلف ويرجع للأول لوحده
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index; // هنا الربط بيحصل
              });
            },
          ),

          items: [1, 2, 3].map((i) {
            // بنكرر التصميم 3 مرات كمثال
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    color: Color(0xff979797),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Special Offer $i", // الرقم بيتغير حسب الصفحة
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Discount 25%",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 5),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xff54408C),
                                minimumSize: Size(100, 30),
                              ),
                              child: Text(
                                "Order Now",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Image.asset(
                        "assets/images/Image8.png",
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                );
              },
            );
          }).toList(),
        ),
        SizedBox(height: 4),
        new DotsIndicator(
          dotsCount: 3,
          position: currentIndex.toDouble(),
          decorator: DotsDecorator(
            activeColor: Color(0xff54408C),
            size: const Size.square(15.0),
            activeSize: const Size(30.0, 10.0),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
        ),
        SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Top of Week",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "See all",
                style: TextStyle(
                  color: Color(0xff54408C),
                  fontWeight: .bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 22),
        SizedBox(
          height: 200,

          child: ListView(
            scrollDirection: Axis.horizontal,

            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (BuildContext builderContext) {
                          return Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.8,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(25),
                              ),
                            ),
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 15),
                                    Image.asset("assets/images/Group1.png"),
                                    SizedBox(height: 16),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "The Kite Runner",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          Icons.favorite,
                                          color: Color(0xff54408C),
                                        ),
                                      ],
                                    ),
                                    Align(
                                      alignment: .centerLeft,
                                      child: Image.asset(
                                        "assets/images/Frame14.png",
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: .normal,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Align(
                                      alignment: .centerLeft,
                                      child: Text(
                                        "Review",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.grey,
                                          size: 30,
                                        ),
                                        Text(" (4.0)"),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundColor: Colors.grey[500],
                                          child: IconButton(
                                            onPressed: () {},
                                            icon: Icon(Icons.remove),
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(width: 14),
                                        Text(
                                          "1",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        CircleAvatar(
                                          radius: 20,

                                          backgroundColor: Color(0xff54408C),

                                          child: IconButton(
                                            onPressed: () {},
                                            icon: Icon(Icons.add),
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(width: 14),
                                        Text(
                                          "\$39.99",
                                          style: TextStyle(
                                            color: Color(0xff54408C),
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),

                                    Row(
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Color(
                                              0xff54408C,
                                            ),
                                            minimumSize: Size(90, 48),
                                          ),
                                          child: Text(
                                            "Continue shopping",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: .bold,
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            minimumSize: Size(90, 48),
                                          ),
                                          child: Text(
                                            "View cart",
                                            style: TextStyle(
                                              color: Color(0xff54408C),
                                              fontWeight: .bold,
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      height: 198,
                      width: 127,
                      child: Column(
                        children: [
                          Image.asset("assets/images/Frame9.png"),
                          const SizedBox(height: 8),
                          Text(
                            "The Kite Runner",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "\$14.99",
                            style: TextStyle(
                              color: Color(0xff54408C),
                              fontSize: 12,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (BuildContext builderContext) {
                          return Container(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.8,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(25),
                              ),
                            ),
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 15),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.asset(
                                        "assets/images/Frame10.png",
                                        width: 237,
                                        height: 313,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    SizedBox(height: 16),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "The Kite Runner",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Icon(
                                          Icons.favorite,
                                          color: Color(0xff54408C),
                                        ),
                                      ],
                                    ),
                                    Align(
                                      alignment: .centerLeft,
                                      child: Image.asset(
                                        "assets/images/Frame14.png",
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: .normal,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Align(
                                      alignment: .centerLeft,
                                      child: Text(
                                        "Review",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 30,
                                        ),
                                        Icon(
                                          Icons.star,
                                          color: Colors.grey,
                                          size: 30,
                                        ),
                                        Text(" (4.0)"),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundColor: Colors.grey[500],
                                          child: IconButton(
                                            onPressed: () {},
                                            icon: Icon(Icons.remove),
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(width: 14),
                                        Text(
                                          "1",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        CircleAvatar(
                                          radius: 20,

                                          backgroundColor: Color(0xff54408C),

                                          child: IconButton(
                                            onPressed: () {},
                                            icon: Icon(Icons.add),
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(width: 14),
                                        Text(
                                          "\$39.99",
                                          style: TextStyle(
                                            color: Color(0xff54408C),
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),

                                    Row(
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Color(
                                              0xff54408C,
                                            ),
                                            minimumSize: Size(90, 48),
                                          ),
                                          child: Text(
                                            "Continue shopping",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: .bold,
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        ElevatedButton(
                                          onPressed: () {},
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            minimumSize: Size(90, 48),
                                          ),
                                          child: Text(
                                            "View cart",
                                            style: TextStyle(
                                              color: Color(0xff54408C),
                                              fontWeight: .bold,
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      height: 198,
                      width: 127,
                      child: Column(
                        children: [
                          Image.asset("assets/images/Frame10.png"),
                          Text(
                            "The Kite Runner",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: .bold,
                            ),
                          ),
                          Text(
                            "\$20.99",
                            style: TextStyle(
                              color: Color(0xff54408C),
                              fontSize: 12,
                              fontWeight: .normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 198,
                    width: 127,
                    child: Column(
                      children: [
                        Image.asset("assets/images/Frame11.png"),
                        Text(
                          "The Kite Runner",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "\$14.99",
                          style: TextStyle(
                            color: Color(0xff54408C),
                            fontSize: 12,
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 198,
                    width: 127,
                    child: Column(
                      children: [
                        Image.asset("assets/images/Frame9.png"),
                        Text(
                          "The Kite Runner",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "\$14.99",
                          style: TextStyle(
                            color: Color(0xff54408C),
                            fontSize: 12,
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 198,
                    width: 127,
                    child: Column(
                      children: [
                        Image.asset("assets/images/Frame10.png"),
                        Text(
                          "The Kite Runner",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "\$20.99",
                          style: TextStyle(
                            color: Color(0xff54408C),
                            fontSize: 12,
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 198,
                    width: 127,
                    child: Column(
                      children: [
                        Image.asset("assets/images/Frame11.png"),
                        Text(
                          "The Kite Runner",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "\$14.99",
                          style: TextStyle(
                            color: Color(0xff54408C),
                            fontSize: 12,
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Best Vendors",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "See all",
                style: TextStyle(
                  color: Color(0xff54408C),
                  fontWeight: .bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 25),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Row(
                children: [
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame12.png"),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame13.png"),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame14.png"),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame15.png"),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame12.png"),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame13.png"),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame14.png"),
                  ),
                  SizedBox(width: 8),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset("assets/images/Frame15.png"),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 25),
        Align(
          alignment: .topLeft,
          child: Text(
            "Authors",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: .bold,
            ),
          ),
        ),
        SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Row(
                children: [
                  Container(
                    height: 183,
                    width: 150,
                    child: Column(
                      children: [
                        CircleAvatar(
                          child: Image.asset("assets/images/Image16.png"),
                        ),
                        Text(
                          "John Freeman",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "Writer",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 183,
                    width: 150,
                    child: Column(
                      children: [
                        CircleAvatar(
                          child: Image.asset("assets/images/Image17.png"),
                        ),
                        Text(
                          "Richard Perston",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "Writer",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 183,
                    width: 150,
                    child: Column(
                      children: [
                        CircleAvatar(
                          child: Image.asset("assets/images/Image18.png"),
                        ),
                        Text(
                          "Abraham verghese",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "Novelist",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 183,
                    width: 150,
                    child: Column(
                      children: [
                        CircleAvatar(
                          child: Image.asset("assets/images/Image16.png"),
                        ),
                        Text(
                          "John Freeman",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "Writer",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 183,
                    width: 150,
                    child: Column(
                      children: [
                        CircleAvatar(
                          child: Image.asset("assets/images/Image17.png"),
                        ),
                        Text(
                          "Richard Perston",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "Writer",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 183,
                    width: 150,
                    child: Column(
                      children: [
                        CircleAvatar(
                          child: Image.asset("assets/images/Image18.png"),
                        ),
                        Text(
                          "Abraham verghese",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: .bold,
                          ),
                        ),
                        Text(
                          "Novelist",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            fontWeight: .normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
