import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class notification extends StatefulWidget {
  const notification({super.key});

  @override
  State<notification> createState() => _notificationState();
}

class _notificationState extends State<notification> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Container(
            width: double.infinity,
            height: 900,
            child: Column(

              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 60,),
                Row(children: [

                  Align(alignment: .topLeft,child: IconButton(onPressed: (){
                    Navigator.pop(context);
                  }, icon: Icon(Icons.arrow_back,size: 40,))),
                  SizedBox(width: 65,),
            Text("Notification",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 30),),


                ],),
                SizedBox(height: 40,),

                Align(alignment: .topLeft,child: Text("Current",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 30),)),
                SizedBox(height: 10,),
                Container(
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: Color(0xFFE0E0E0),
                    )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(

                      children: [
                        Image.asset("assets/images/Frame4.png"),
                        SizedBox(width: 20,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Carrie Fisher",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),
                            Row(
                              children: [
                                Text("On the way",style: TextStyle(color: Colors.blue,fontSize: 15,fontWeight: .bold),),
                                SizedBox(width: 15,),
                                Text("1 items",style: TextStyle(color: Colors.grey,fontSize: 15,fontWeight: .bold),),

                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                Align(alignment: .topLeft,child: Text("October 2021",style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: .bold),)),
                SizedBox(height: 10,),
                Container(
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Color(0xFFE0E0E0),
                      )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Image.asset("assets/images/Frame5.png"),
                        SizedBox(width: 20,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("The Da vinci Code",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),
                            Row(
                              children: [
                                Text("Delivered",style: TextStyle(color: Colors.green,fontSize: 15,fontWeight: .bold),),
                                SizedBox(width: 15,),
                                Text("1 items",style: TextStyle(color: Colors.grey,fontSize: 15,fontWeight: .bold),),

                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                Container(
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Color(0xFFE0E0E0),
                      )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Image.asset("assets/images/Frame6.png"),
                        SizedBox(width: 20,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Carrie Fisher",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),
                            Row(
                              children: [
                                Text("Delivered",style: TextStyle(color: Colors.green,fontSize: 15,fontWeight: .bold),),
                                SizedBox(width: 15,),
                                Text("5 items",style: TextStyle(color: Colors.grey,fontSize: 15,fontWeight: .bold),),

                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10,),

                Container(
                  width: double.infinity,
                  height: 80,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Color(0xFFE0E0E0),
                      )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(

                      children: [
                        Image.asset("assets/images/Frame7.png"),
                        SizedBox(width: 20,),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text("The Waiting",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),),
                            Row(
                              children: [
                                Text("Cancelled",style: TextStyle(color: Colors.red,fontSize: 15,fontWeight: .bold),),
                                SizedBox(width: 15,),
                                Text("2 items",style: TextStyle(color: Colors.grey,fontSize: 15,fontWeight: .bold),),

                              ],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),

              ],),
          ),

        ),
      ),

    );
  }
}
