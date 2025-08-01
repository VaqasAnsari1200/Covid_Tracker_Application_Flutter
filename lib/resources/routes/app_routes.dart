

import 'package:covid_19_tracker/resources/routes/routes_name.dart';
import 'package:covid_19_tracker/view/screens/countries_list_screen.dart';
import 'package:covid_19_tracker/view/screens/detail_screen.dart';
import 'package:covid_19_tracker/view/screens/splash_screen.dart';
import 'package:covid_19_tracker/view/screens/world_states_screen.dart';
import 'package:get/get.dart';

class AppRoutes{


  static appRoutes()=>[
    GetPage(
        name: RoutesName.splashScreen,
        page: ()=>SplashScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.leftToRightWithFade,
    ),
    GetPage(
        name: RoutesName.worldStatesScreen,
        page: ()=>WorldStatesScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.leftToRightWithFade,
    ),
    GetPage(
        name: RoutesName.countriesListScreen,
        page: ()=>CountriesListScreen(),
        transitionDuration: Duration(milliseconds: 200),
        transition: Transition.leftToRightWithFade,
    ),
    GetPage(
      name: RoutesName.detailScreen,

      page: (){
        final index = Get.arguments as int;
       return DetailScreen(index: index);
  },
      transitionDuration: Duration(milliseconds: 200),
      transition: Transition.leftToRightWithFade,
    ),

  ];
}