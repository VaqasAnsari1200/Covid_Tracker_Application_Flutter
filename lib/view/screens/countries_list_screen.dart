import 'package:covid_19_tracker/resources/routes/routes_name.dart';
import 'package:covid_19_tracker/services/states_services.dart';
import 'package:covid_19_tracker/view/screens/detail_screen.dart';
import 'package:covid_19_tracker/view_model/controller/countries_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shimmer/shimmer.dart';

class CountriesListScreen extends StatefulWidget {
  const CountriesListScreen({super.key});

  @override
  State<CountriesListScreen> createState() => _CountriesListScreenState();
}

class _CountriesListScreenState extends State<CountriesListScreen> {
  CountriesController countriesController = Get.put(CountriesController());
  @override
  void initState() {
    super.initState();
    countriesController.getCountryListApi();
  }
  @override
  Widget build(BuildContext context) {
    //StatesServices statesServices = StatesServices();
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
          child: TextFormField(
            controller: countriesController.searchController,
            onChanged: (value){
              setState(() {

              });
              // countriesController.searchText.value = value;
            },
            decoration: InputDecoration(
                hintText: 'Search with country name',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50)
                )
            ),
          ),
        ),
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
              return  ListView.builder(itemCount: countriesController.countryList.length,
                itemBuilder: (context, index) {
                  var data = countriesController.countryList[index];
                  var name = data.country.toString();
                  if(countriesController.searchController.text.isEmpty){
                    return Column(
                        children:[
                          InkWell(
                            onTap: (){
                             // countriesController.countryList[index];
                             //  Get.to(DetailScreen(index: index,));
                              Get.toNamed(RoutesName.detailScreen,arguments: index);
                            },
                            child: ListTile(
                              title: Text(data.country.toString()),
                              subtitle: Text(data.cases.toString()),
                              leading: Image(height: 50,width: 50,
                                image: NetworkImage(
                                    data.countryInfo!.flag.toString()),),
                            ),
                          ),
                        ]
                    );
                  }else if(name.toLowerCase().contains(countriesController.searchController.text.toLowerCase())){
                    return Column(
                        children:[
                          InkWell(
                            onTap: (){
                              // countriesController.countryList[index];
                              //  Get.to(DetailScreen(index: index,));
                              Get.toNamed(RoutesName.detailScreen,arguments: index);
                            },
                            child: ListTile(
                            title: Text(data.country.toString()),
                            subtitle: Text(data.cases.toString()),
                            leading: Image(height: 50,width: 50,
                              image: NetworkImage(
                                  data.countryInfo!.flag.toString()),),
                                                    ),
                          ),]
                    );
                  }else{
                    return Container();
                  }
                },);
            }
          }),
        ),
      ],)),
    );
  }
}
