

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_project/screens/Login_screens.dart';
import 'package:supabase_project/screens/homeSreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  final supabase=Supabase.instance.client;
  nextScreen()async{
    await Future.delayed(Duration(seconds: 3));
    if(supabase.auth.currentSession==null){
      Navigator.pushReplacement(context, MaterialPageRoute(builder:
          (context)=>LoginScreens()));
    }else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder:
          (context)=>Homesreen()));
    }

  }
  @override
  void initState() {
  nextScreen();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/img_2.png'),
            fit: BoxFit.cover,
          ),
        ),child: Padding(
          padding: const EdgeInsets.only(top: 150,left: 50),
          child: Text("Your Daily \nDose of Tea",
            style: GoogleFonts.abyssinicaSil(color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold
            ),
          ),
        ),
      ),
    );
  }
}
