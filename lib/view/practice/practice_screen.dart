// import 'package:covid_19_tracker/view_model/controller/countries_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:shimmer/shimmer.dart';
//
// class PracticeScreen extends StatefulWidget {
//    PracticeScreen({super.key});
//
//   @override
//   State<PracticeScreen> createState() => _PracticeScreenState();
// }
//
// class _PracticeScreenState extends State<PracticeScreen> {
//  CountriesController countriesController = Get.put(CountriesController());
// @override
//   void initState() {
//     super.initState();
//     countriesController.countryListApi();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(child: Column(children: [
//         TextFormField(
//           controller: countriesController.searchController,
//           onChanged: (value){
//             setState(() {
//
//             });
//             // countriesController.searchText.value = value;
//           },
//           decoration: InputDecoration(
//             hintText: 'Search with country name',
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(50)
//             )
//           ),
//         ),
//         Expanded(
//           child: Obx((){
//             if(countriesController.isLoading.value){
//               return ListView.builder(
//                 itemCount: 9,
//                 itemBuilder: (context, index) {
//                   return Shimmer.fromColors(
//                     baseColor: Colors.grey.shade700,
//                     highlightColor: Colors.grey.shade100,
//                     child: Column(
//                       children: [
//                         ListTile(
//                           title: Container(
//                             height: 10,
//                             width: 80,
//                             color: Colors.white,
//                           ),
//                           subtitle: Container(
//                             height: 10,
//                             width: 80,
//                             color: Colors.white,
//                           ),
//                           leading: Container(
//                             height: 50,
//                             width: 50,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               );
//             }else{
//               return  ListView.builder(itemCount: countriesController.countryList.length,
//                 itemBuilder: (context, index) {
//                   var data = countriesController.countryList[index];
//                   var name = data['country'];
//                   if(countriesController.searchController.text.isEmpty){
//                     return Column(
//                         children:[ ListTile(
//                           title: Text(countriesController.countryList[index]['country']),
//                           subtitle: Text(data['cases'].toString()),
//                           leading: Image(height: 50,width: 50,
//                             image: NetworkImage(
//                                 data['countryInfo']['flag']),),
//                         ),]
//                     );
//                   }else if(name.toLowerCase().contains(countriesController.searchController.text.toLowerCase())){
//                     return Column(
//                         children:[ ListTile(
//                           title: Text(countriesController.countryList[index]['country']),
//                           subtitle: Text(data['cases'].toString()),
//                           leading: Image(height: 50,width: 50,
//                             image: NetworkImage(
//                                 data['countryInfo']['flag']),),
//                         ),]
//                     );
//                   }else{
//                     return Container();
//                   }
//                 },);
//             }
//           }),
//         ),
//       ],)),
//
//     );
//   }
// }
