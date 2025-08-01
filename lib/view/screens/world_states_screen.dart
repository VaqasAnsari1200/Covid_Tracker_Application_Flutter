//import 'package:covid_19_tracker/controller/world_states_controller.dart';
import 'package:covid_19_tracker/resources/colors/app_color.dart';
import 'package:covid_19_tracker/resources/components/reuseable_row_widget.dart';
import 'package:covid_19_tracker/resources/routes/routes_name.dart';
import 'package:covid_19_tracker/view/screens/countries_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:pie_chart/pie_chart.dart';

import '../../view_model/controller/world_state_controller.dart';

class WorldStatesScreen extends StatefulWidget {
  const WorldStatesScreen({super.key});

  @override
  State<WorldStatesScreen> createState() => _WorldStatesScreenState();
}

class _WorldStatesScreenState extends State<WorldStatesScreen> {
  final  controller = Get.put(WorldStatesController());
  @override
  void initState() {
    super.initState();
    controller.getAnimation();
    controller.getWorldStats();
  }
  @override
  Widget build(BuildContext context) {
    //final WorldStatesController controller = Get.put(WorldStatesController());

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Obx(() {
            if (controller.isLoading.value) {
              return Center(
                child: SpinKitFadingCircle(
                  color: Colors.white,
                  size: 50.0,
                  controller: controller.animationController,
                ),
              );
            } else {
              final stats = controller.worldStats.value;
              return Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                  PieChart(
                    dataMap: {
                      'Total': double.parse(stats.cases!.toString()),
                      'Recovered': double.parse(stats.recovered!.toString()),
                      'Death': double.parse(stats.deaths!.toString()),
                    },
                    chartValuesOptions: const ChartValuesOptions(
                      showChartValuesInPercentage: true,
                    ),
                    chartRadius: MediaQuery.of(context).size.width / 3.2,
                    legendOptions: const LegendOptions(
                      legendPosition: LegendPosition.left,
                    ),
                    animationDuration: const Duration(seconds: 1),
                    chartType: ChartType.ring,
                    colorList: [
                      AppColor.blueColor,
                      AppColor.greenColor,
                      AppColor.redColor,
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: MediaQuery.of(context).size.height * 0.06),
                    child: Card(
                      child: Column(
                        children: [
                          ReUseableRowWidget(title: 'Total', value: stats.cases.toString()),
                          ReUseableRowWidget(title: 'Deaths', value: stats.deaths.toString()),
                          ReUseableRowWidget(title: 'Recovered', value: stats.recovered.toString()),
                          ReUseableRowWidget(title: 'Active', value: stats.active.toString()),
                          ReUseableRowWidget(title: 'Critical', value: stats.critical.toString()),
                          ReUseableRowWidget(title: 'Today Deaths', value: stats.todayDeaths.toString()),
                          ReUseableRowWidget(title: 'Today Recovered', value: stats.todayRecovered.toString()),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                    Get.toNamed(RoutesName.countriesListScreen);
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColor.greenColor,
                      ),
                      child: const Center(
                        child: Text('Track Countries'),
                      ),
                    ),
                  )
                ],
              );
            }
          }),
        ),
      ),
    );
  }
}



// ///***// same creen  without Getx StateManagement
// import 'package:covid_19_tracker/model/world_states_model.dart';
// import 'package:covid_19_tracker/resources/colors/app_color.dart';
// import 'package:covid_19_tracker/resources/components/reuseable_row_widget.dart';
// import 'package:covid_19_tracker/services/states_services.dart';
// import 'package:covid_19_tracker/view/screens/countries_list_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';
// import 'package:get/get.dart';
// import 'package:pie_chart/pie_chart.dart';
//
// class WorldStatesScreen extends StatefulWidget {
//   const WorldStatesScreen({super.key});
//
//   @override
//   State<WorldStatesScreen> createState() => _WorldStatesScreenState();
// }
//
// class _WorldStatesScreenState extends State<WorldStatesScreen>
//     with TickerProviderStateMixin {
//   late final AnimationController _controller = AnimationController(
//     vsync: this,
//     duration: const Duration(seconds: 3),
//   )..repeat();
//   @override
//   void dispose() {
//     super.dispose();
//     _controller.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     StatesServices statesServices = StatesServices();
//     return Scaffold(
//       // backgroundColor: Colors.black12,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(15.0),
//           child: Column(
//             children: [
//               SizedBox(height: MediaQuery.of(context).size.height * 0.01),
//               FutureBuilder(future: statesServices.getWorldStatesRecords(),
//                 builder: (context, AsyncSnapshot<WorldStatesModel>snapshot) {
//                 if(snapshot.hasData){
//                   return Column(children: [
//                     PieChart(
//                       dataMap: {'Total': double.parse(snapshot.data!.cases!.toString()),
//                         'Recovered': double.parse(snapshot.data!.recovered!.toString()),
//                         'death': double.parse(snapshot.data!.deaths!.toString()),
//                       },
//                       chartValuesOptions: ChartValuesOptions(
//                         showChartValuesInPercentage: true,
//                       ),
//                       chartRadius: MediaQuery.of(context).size.width / 3.2,
//                       legendOptions: LegendOptions(
//                         legendPosition: LegendPosition.left,
//                       ),
//                       animationDuration: Duration(seconds: 1),
//                       chartType: ChartType.ring,
//                       colorList: [
//                         AppColor.blueColor,
//                         AppColor.greenColor,
//                         AppColor.redColor,
//                       ],
//                     ),
//                     Padding(
//                       padding: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height*0.06),
//                       child: Card(
//                         child: Column(
//                           children: [
//                             ReUseableRowWidget(title: 'Total', value: snapshot.data!.cases.toString()),
//                             ReUseableRowWidget(title: 'Deaths', value: snapshot.data!.deaths.toString()),
//                             ReUseableRowWidget(title: 'recovered', value: snapshot.data!.recovered.toString()),
//                             ReUseableRowWidget(title: 'Active', value: snapshot.data!.active.toString()),
//                             ReUseableRowWidget(title: 'Critical', value: snapshot.data!.critical.toString()),
//                             ReUseableRowWidget(title: 'Today Deaths', value: snapshot.data!.todayDeaths.toString()),
//                             ReUseableRowWidget(title: 'Today recovered', value: snapshot.data!.todayRecovered.toString()),
//                           ],
//                         ),
//                       ),
//                     ),
//                     InkWell(
//                       onTap: (){
//                        Get.to(CountriesListScreen());
//                       },
//                       child: Container(height: 50,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(10),
//                           color: AppColor.greenColor,
//                         ),
//                         child: Center(child: Text('Track Countries'),),),
//                     )
//                   ],);
//                 }else{
//                   return Expanded(flex: 1,
//                       child: SpinKitFadingCircle(
//                         color: Colors.white,
//                         size: 50.0,
//                         controller: _controller,
//                       ));
//                 }
//               },),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
