import 'dart:async';
import 'dart:math' as math;

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:covid_19_tracker/resources/routes/routes_name.dart';
import 'package:covid_19_tracker/view/screens/world_states_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this,duration:const Duration(seconds: 3))..repeat();
  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
  @override
  void initState() {
    super.initState();
Timer(Duration(seconds: 5),(){
  Get.offNamed(RoutesName.worldStatesScreen);
});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Colors.black12,
      body: SafeArea(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
             AnimatedBuilder(
               animation: _controller,
               child: Container(height: 200,width: 200,child: Center(child:Image(image: AssetImage('assets/images/virusa.png'),
               ),),),
               builder: (BuildContext context, Widget? child) {
               return Transform.rotate(angle: _controller.value * 2.0 * math.pi,
                child: child,
               );
             },),
          SizedBox(height: MediaQuery.of(context).size.height *0.08,),
         const Align(alignment: Alignment.center,
              child: Text('Covid-19\nTracker App',textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25,
              color: Colors.white),))
      ],)),
    );
  }
}
