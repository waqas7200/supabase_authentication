import 'dart:ui';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_project/screens/signUp_Screen.dart';

import 'homeSreen.dart';
class LoginScreens extends StatefulWidget {
  const LoginScreens({super.key});

  @override
  State<LoginScreens> createState() => _LoginScreensState();
}
class _LoginScreensState extends State<LoginScreens> {
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  bool loading=false;
  final supabase=Supabase.instance.client;
  Login()async{
    setState(() {
      loading=true;
    });
    try{
    final result=  await supabase.auth.signInWithPassword(
        email: email.text,
          password: password.text
      );
      if(result.user!=null && result.session!=null){
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context)=>Homesreen()));
      }
    }
    catch(e){
      print(e.toString());
        }
        finally{
          setState(() {
            loading=false;
          });
        }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Login_Screen'),
        centerTitle: true,
      ),

      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/img.png'),fit: BoxFit.cover,
          ),
        ),child: ListView(
        padding: EdgeInsets.only(
          left: 30,right: 30,top:MediaQuery.of(context).size.height*0.35,),
        children: [

          // TextFormField(
          //   controller: email,
          //   decoration: InputDecoration(
          //       hintText: 'email'
          //   ),
          // ),

          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1), // Glass ki opacity
              borderRadius: BorderRadius.circular(12),
              border: Border.all(width: 0.6,color: Colors.white.withOpacity(0.9)),
            ),
            child: TextFormField(
              controller: email,
              style: TextStyle(color: Colors.white), // Likhne wale text ka color
              decoration: InputDecoration(
                hintText: 'Email',
                hintStyle: TextStyle(color: Colors.white60), // Hint ka color thoda fika
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                border: InputBorder.none, // Default border hata di kyunke Container ki border hai
              ),
            ),
          ),
          SizedBox(height: 25,),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1), // Glass ki opacity
              borderRadius: BorderRadius.circular(12),
              border: Border.all(width: 0.6,color: Colors.white.withOpacity(0.9)),
            ),
            child: TextFormField(
              controller: password,
              style: TextStyle(color: Colors.white), // Likhne wale text ka color
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: TextStyle(color: Colors.white60), // Hint ka color thoda fika
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                border: InputBorder.none, // Default border hata di kyunke Container ki border hai
              ),
            ),
          ),
          SizedBox(height: 150,),
          // ElevatedButton(
          //   onPressed: (){
          //
          //     Login();
          //   },
          //   style: ElevatedButton.styleFrom(
          //     backgroundColor: Colors.white.withOpacity(0.1), // 10% safed rang (Black par water effect dega)
          //     foregroundColor: Colors.white, // Text ka rang
          //     elevation: 0, // Shadow hatane ke liye
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(15),
          //       side: BorderSide(color: Colors.white.withOpacity(0.1)), // Halki si outline
          //     ),),
          //   child:  Text('login',
          //       style: TextStyle(color: Colors.white,
          //           fontWeight: FontWeight.bold,fontSize: 20
          //       )),
          // ),
          ElevatedButton(
            onPressed: (){
              loading?Center(child: CircularProgressIndicator(),):Login();

            },style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white.withOpacity(0.1), // 10% safed rang (Black par water effect dega)
            foregroundColor: Colors.white, // Text ka rang
            elevation: 0, // Shadow hatane ke liye
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(color: Colors.white.withOpacity(0.9)), // Halki si outline
            ),),
            child:  Text('Login',style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold,fontSize: 20
            )),
          ),

          SizedBox(height: MediaQuery.of(context).size.height*0.02,),
          TextButton(onPressed: (){
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context)=>signUpScreens()));
          },
              child:  Text("Don't have an account? SignUp",
                style: TextStyle(color: Colors.white,
                    fontWeight: FontWeight.bold
                ),
              )
          )

        ],

      ),
      )
    );
  }
}
