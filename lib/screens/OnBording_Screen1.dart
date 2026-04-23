import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'SignIn.dart';

class DataModel {
  String imageUrl;
  String title;
  String description;
  String text;
  DataModel({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.text,
  });
}

class onbording1 extends StatefulWidget {
  const onbording1({super.key});

  @override
  State<onbording1> createState() => _onbording1State();
}

class _onbording1State extends State<onbording1> {
  List<DataModel> onboardingContents = [
    DataModel(
      imageUrl: "assets/images/Frame1.png",
      title: "Now reading books will be easier",
      description:
          " Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.",
      text: "Continue",
    ),
    DataModel(
      imageUrl: "assets/images/Frame2.png",
      title: "Your Bookish Soulmate Awaits",
      description:
          "Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.",
      text: "Continue",
    ),
    DataModel(
      imageUrl: "assets/images/Frame3.png",
      title: "Start Your Adventure",
      description:
          "Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!",
      text: "Get Started",
    ),
  ];
  int currentIndex = 0;
  PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: .centerLeft,
              child: SizedBox(
                height: 50,
                child: TextButton(
                  onPressed: () {},
                  style: ButtonStyle(),
                  child: TextButton(onPressed: (){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const signin()),
                    );
                  }, child: Text(
                    "Skip",
                    style: TextStyle(color: Color(0xff54408C)),
                  ),)
                ),
              ),
            ),

            SizedBox(
              height: 300,
              child: PageView.builder(
                controller: _controller,

                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                itemCount: onboardingContents.length,
                itemBuilder: (context, index) {
                  final item = onboardingContents[index];
                  return Image.asset(item.imageUrl);
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                onboardingContents[currentIndex].title,
                style: TextStyle(fontSize: 35, fontWeight: .bold),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  onboardingContents[currentIndex].description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontWeight: .normal,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            new DotsIndicator(
              dotsCount: onboardingContents.length,
              position: currentIndex.toDouble(),
              decorator: DotsDecorator(
                size: const Size.square(9.0),
                activeSize: const Size(18.0, 9.0),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (currentIndex < onboardingContents.length - 1) {
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                }

                else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const signin()),
                  );
                }


              },


              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),

                backgroundColor: Color(0xff54408C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
              ),

              child: Text(
                onboardingContents[currentIndex].text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: .bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
