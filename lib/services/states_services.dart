import 'dart:convert';

import 'package:covid_19_tracker/model/country_list_model.dart';
import 'package:covid_19_tracker/model/world_states_model.dart';
import 'package:covid_19_tracker/services/utilities/app_url.dart';
import 'package:http/http.dart' as http;

class StatesServices {
  Future<WorldStatesModel> getWorldStatesRecords() async {
    final response = await http.get(Uri.parse(AppUrl.worldStatesApi));
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      return WorldStatesModel.fromJson(data);
    } else {
      throw Exception('Error');
    }
  }

  Future<List<CountryListModel>> getCountriesListApi() async {
    var response = await http.get(Uri.parse(AppUrl.countriesList));
    if(response.statusCode==200){
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((e)=>CountryListModel.fromJson(e)).toList();
      //return response.map<CountryListModel>((modelData) => List<CountryListModel>.fromJson(modelData)).toList();
    }else{
      throw Exception('Error');
    }
  }

  // Future<List<Map<String, dynamic>>> getCountriesListApi() async {
  //   var data;
  //   final response = await http.get(Uri.parse(AppUrl.countriesList));
  //   if (response.statusCode == 200) {
  //     data = jsonDecode(response.body);
  //     return data;
  //   } else {
  //     throw Exception('Error');
  //   }
  // }
}
