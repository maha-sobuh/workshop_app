import 'package:flutter/material.dart';
class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        child: Column(
          children: [
            Image.asset("images/signup1.png"),
            SizedBox(height: 10,),
            Text("Unlock the Future of",
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.bold),
            ),
            Text("Workshop Booking App",
              style: TextStyle(
                  color: Colors.deepPurpleAccent,
                  fontSize: 30,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30,),
            Text("Discover, book and explore unforgettable moments effortlessly",
              textAlign:TextAlign.center ,
              style: TextStyle(
                color: Colors.black45,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 50,),
            Container(
              height: 70,
              margin: EdgeInsets.only(left: 30,right: 30),
              decoration: BoxDecoration(color:Colors.deepPurpleAccent,borderRadius: BorderRadius.circular(40)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("images/google.png",
                    width: 30,
                    height: 30,
                    fit: BoxFit.cover,),
                  SizedBox(width: 20,),
                  Text("Sign in with Google",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          ],

        ),

      ),
    );
  }
}