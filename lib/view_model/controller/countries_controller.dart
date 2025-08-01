import 'package:covid_19_tracker/model/country_list_model.dart';
import 'package:covid_19_tracker/services/states_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CountriesController extends GetxController{
  final StatesServices _statesServices = StatesServices();

  var searchController = TextEditingController();
  var searchText = ''.obs;
  final RxList<CountryListModel> countryList = <CountryListModel>[].obs;
  var isLoading = true.obs;
  void setCountryList(List<CountryListModel> _value) => countryList.value = _value;

  Future<void> getCountryListApi() async {
   try{
     isLoading.value=true;
    final data = await _statesServices.getCountriesListApi();
    countryList.value = data;
   }catch(e){
  print('Error $e');
   }finally{
        isLoading.value = false;
   }
  }


  // var countriesList =[].obs;
  // //var isLoading = true.obs;
  // // var searchController = TextEditingController();
  // @override
  // void onInit() {
  //   super.onInit();
  //   fetchCountries();
  // }
  //
  // void fetchCountries() async {
  //   try {
  //     isLoading(true);
  //     var result = await _statesServices.getCountriesListApi();
  //     countriesList.value = result;
  //   } finally {
  //     isLoading(false);
  //   }
  // }
  //
  // List<dynamic> get filteredCountries {
  //
  //   if (searchController.text.isEmpty) {
  //     return countriesList;
  //   } else {
  //     return countriesList.where((country) {
  //       final name = country['country'].toString().toLowerCase();
  //       final search = searchController.text.toLowerCase();
  //       return name.contains(search);
  //     }).toList();
  //   }
  // }

}