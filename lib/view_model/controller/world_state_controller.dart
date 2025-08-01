import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:covid_19_tracker/model/world_states_model.dart';
import 'package:covid_19_tracker/services/states_services.dart';

class WorldStatesController extends GetxController with GetTickerProviderStateMixin {
  final StatesServices _statesServices = StatesServices();

  var worldStats = WorldStatesModel().obs;
  var isLoading = true.obs;
  late final AnimationController animationController;


  void getAnimation (){
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }


  void getWorldStats() async {
    try {
      isLoading(true);
      var response = await _statesServices.getWorldStatesRecords();
      worldStats.value = response;
    } finally {
      isLoading(false);
    }
  }


}
// void onInit() {
//   super.onInit();
//   animationController = AnimationController(
//     vsync: this,
//     duration: const Duration(seconds: 3),
//   )..repeat();
//
//   //fetchWorldStats();
// }

// @override
// void onClose() {
//   animationController.dispose();
//   super.onClose();
// }