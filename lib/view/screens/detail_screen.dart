import 'package:covid_19_tracker/resources/components/reuseable_row_widget.dart';
import 'package:covid_19_tracker/view_model/controller/countries_controller.dart';
import 'package:covid_19_tracker/view_model/controller/detail_screen_controller.dart';
import 'package:covid_19_tracker/view_model/controller/world_state_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shimmer/shimmer.dart';

class DetailScreen extends StatelessWidget {
  final int index;

  DetailScreen({required this.index});
  // WorldStatesController worldStatesController = Get.put(WorldStatesController());

  CountriesController countriesController = Get.put(CountriesController());
  DetailScreenController controller =Get.put(DetailScreenController());

  @override
  Widget build(BuildContext context) {
    //final states = worldStatesController.worldStats.value;
    final country = countriesController.countryList[index];
    return Scaffold(
      appBar: AppBar(
        title: Text(country.country.toString()),

        centerTitle: true,
      ),
     body:
         Expanded(
           child: Obx((){
             if(countriesController.isLoading.value){
               return ListView.builder(
                 itemCount: 9,
                 itemBuilder: (context, index) {
                   return Shimmer.fromColors(
                     baseColor: Colors.grey.shade700,
                     highlightColor: Colors.grey.shade100,
                     child: Column(
                       children: [
                         ListTile(
                           title: Container(
                             height: 10,
                             width: 80,
                             color: Colors.white,
                           ),
                           subtitle: Container(
                             height: 10,
                             width: 80,
                             color: Colors.white,
                           ),
                           leading: Container(
                             height: 50,
                             width: 50,
                             color: Colors.white,
                           ),
                         ),
                       ],
                     ),
                   );
                 },
               );
             }else{
               return Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children: [
                   Stack(
                     alignment: Alignment.topCenter,
                     children: [
                       Padding(padding: EdgeInsets.only(top: MediaQuery.of(context).size.height*0.067),
                         child: Card(
                             child: Column(
                               children: [
                                 SizedBox(height: MediaQuery.of(context).size.height*0.06,),
                                 ReUseableRowWidget(title: 'Cases', value: country.cases.toString()),
                                 ReUseableRowWidget(title: 'Active', value: country.active.toString()),
                                 ReUseableRowWidget(title: 'Recovered', value: country.recovered.toString()),
                                 ReUseableRowWidget(title: 'Deaths', value: country.deaths.toString()),
                                 ReUseableRowWidget(title: 'Critical', value: country.critical.toString()),
                                 ReUseableRowWidget(title: 'Today Recovered', value: country.todayRecovered.toString()),
                               ],
                             )
                         ),
                       ),
                       CircleAvatar(radius: 50,
                         backgroundImage: NetworkImage(countriesController.countryList[index].countryInfo!.flag.toString()),),
                     ],
                   ),
                 ],);
             }
           }),
         )
    );
  }
}
