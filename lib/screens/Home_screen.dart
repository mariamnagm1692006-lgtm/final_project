import 'package:final_project/screens/Profil.dart';
import 'package:final_project/screens/cart.dart';
import 'package:final_project/screens/catogory.dart';
import 'package:flutter/material.dart';
import 'home.dart';

class home extends StatefulWidget {
  const home({super.key});
  @override
  State<home> createState() => _homeState();
}
class _homeState extends State<home> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {

    List<Widget> ListItem = [
      /////////////////////////////////////////Home////////////////////////////////////////
          hs(),
      /////////////////////////////////////////Category////////////////////////////////////////
         catogory(),
      /////////////////////////////////////////Cart//////////////////////////////////////////////
         cart(),
      ////////////////////////////////////////////profile////////////////////////////////////
         profil(),
    ];
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ListView(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [ListItem[selectedIndex]],
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        currentIndex: selectedIndex,
        onTap: (val) {
          setState(() {
            selectedIndex = val;
          });
        },
        selectedLabelStyle: TextStyle(fontSize: 20, fontWeight: .bold),
        selectedItemColor: Color(0xff54408C),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
      ),
    );
  }
}
