import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'SignIn.dart';

class profil extends StatefulWidget {
  const profil({super.key});

  @override
  State<profil> createState() => _profilState();
}

class _profilState extends State<profil> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Profile", style: TextStyle(fontWeight: .bold, fontSize: 25)),
        SizedBox(height: 24),
        Container(
          height: 88,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xFFE0E0E0)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),

            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  child: Image.asset("assets/images/Image25.png"),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "John Doe",
                      style: TextStyle(fontWeight: .bold, fontSize: 25),
                    ),
                    Text(
                      "(+1) 234 567 890",
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontWeight: .bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const signin()),
                    );
                  },
                  child: Align(
                    alignment: .centerRight,
                    child: Text(
                      "Logout",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: .bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 24),
        profileOption(icon: Icons.person, title: "My Account", onTap: () {}),
        SizedBox(height: 16),
        profileOption(icon: Icons.location_on, title: "Address", onTap: () {}),
        SizedBox(height: 16),
        profileOption(
          icon: Icons.local_offer,
          title: "Offers & Promos",
          onTap: () {},
        ),
        SizedBox(height: 16),
        profileOption(
          icon: Icons.favorite,
          title: "Your Favorites",
          onTap: () {},
        ),
        SizedBox(height: 16),
        profileOption(
          icon: Icons.receipt_long,
          title: "Order History",
          onTap: () {},
        ),
        SizedBox(height: 16),
        profileOption(icon: Icons.chat, title: "Help Center", onTap: () {}),
        SizedBox(height: 16),
      ],
    );
  }
}

class profileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const profileOption({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: Colors.deepPurple.withOpacity(0.1),
        child: Icon(icon, color: const Color(0xff54408C)),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
        color: Colors.grey,
      ),
    );
  }
}
