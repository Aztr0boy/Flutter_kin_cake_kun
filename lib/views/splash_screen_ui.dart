import 'package:flutter/material.dart';
import 'package:flutter_kin_cake_kun/views/cake_shop_list_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    //ทำ Splash หน่วงเวลา 3 วินาที
    Future.delayed(Duration(seconds: 3), () {
      //หลังจากหน่วงเวลาแล้วให้ไปหน้า HomeScreen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => CakeShopListUi()),
      );
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg_welcome.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 50),
              Text(
                'Life Without Cake Is A LIE',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(221, 255, 0, 0),
                ),
              ),
              SizedBox(height: 25),
              Text(
                'Eat Cake With me',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(221, 255, 0, 0),
                ),
              ),
              SizedBox(height: 10),
              CircularProgressIndicator(
                color: const Color.fromARGB(221, 255, 0, 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
