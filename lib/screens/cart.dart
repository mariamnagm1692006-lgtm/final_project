import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Notifilication.dart';
import 'SignIn.dart';

class cart extends StatefulWidget {
  const cart({super.key});

  @override
  State<cart> createState() => _cartState();
}

class _cartState extends State<cart> {
  int quantity1 = 1; // كمية المنتج الأول
  int quantity2 = 1; // كمية المنتج الثاني
  double price1 = 20.99; // سعر القطعة الواحدة للمنتج الأول
  double price2 = 27.12; // سعر القطعة الواحدة للمنتج الثاني
  double shippingFee = 30.0;
  @override
  Widget build(BuildContext context) {
    double subTotal = (quantity1 * price1) + (quantity2 * price2);
    double total = subTotal + shippingFee;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.search),
            Text("My Cart", style: TextStyle(fontWeight: .bold, fontSize: 25)),

            IconButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => notification()));
              },
              icon: Icon(Icons.notifications_outlined),
            ),
          ],
        ),
        SizedBox(height: 20),
        cartItem(
          image: "assets/images/image 26.png",
          title: "Regular Fit Slogan",
          price: price1,
          quantity: quantity1,
          onAdd: () => setState(() => quantity1++),
          onRemove: () => setState(() {if (quantity1 > 0) quantity1--;}),
        ),

        SizedBox(height: 14),
        cartItem(
          image: "assets/images/image27.png",
          title: "Where are you",
          price: price2,
          quantity: quantity2,
          onAdd: () => setState(() => quantity2++),
          onRemove: () => setState(() {if (quantity2 > 0) quantity2--;}),
        ),
        SizedBox(height: 20),

        Row(
          children: [
            Text(
              "Sub-total",
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
            Spacer(),
            Text(
              "\$ ${subTotal.toStringAsFixed(2)}",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        Row(
          children: [
            Text(
              "VAT (%)",
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
            Spacer(),
            Text(
              "\$ 0.00",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
          ],
        ),
        SizedBox(height: 5),
        Row(
          children: [
            Text(
              "Shipping fee",
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
            Spacer(),
            Text(
              "\$ 30",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
          ],
        ),
        SizedBox(height: 5),

        Divider(thickness: 3, color: Colors.grey[300]),
        SizedBox(height: 5),

        Row(
          children: [
            Text(
              "Total",
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
            Spacer(),
            Text(
              "\$ ${total.toStringAsFixed(2)}",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: .normal,
              ),
            ),
          ],
        ),
        SizedBox(height: 50),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            minimumSize: Size(double.infinity, 60),
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const signin()),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Go To Checkout",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: .bold,
                  fontSize: 25,
                ),
              ),
              Icon(Icons.arrow_forward, color: Colors.white, size: 30),
            ],
          ),
        ),
      ],
    );
  }
}

class cartItem extends StatelessWidget {
  final String image;
  final String title;
  final double price;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const cartItem({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      height: 107,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            Image.asset(image, width: 80, fit: BoxFit.cover),
            SizedBox(width: 20),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: .bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 20,),
                Text(
                  "\$ $price",
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
           Spacer(),
            Column(

              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
              const Icon(Icons.delete_sweep_outlined, color: Colors.red),
                SizedBox(height: 20,),
                Row(
                  children: [
                    QuantityButton(icon: Icons.remove, onTap: onRemove),
                    const SizedBox(width: 10),
                    Text("$quantity", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 10),

                    QuantityButton(icon: Icons.add, onTap: onAdd),
                  ],
                )



              ],
            )
          ],
        ),
      ),
    );
  }

}
class QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const QuantityButton({super.key, required this.icon, required this.onTap});
   
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xff54408C)),
          borderRadius: BorderRadius.circular(4),
          
        ),
        child: Icon(icon, size: 20, color: Colors.black),
        
      ),
    );
  }
}

