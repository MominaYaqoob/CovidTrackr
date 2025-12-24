import 'dart:convert';

import 'package:http/http.dart'as http;

import '../Model/WorldStatesModel.dart';
import 'Utilities/app_url.dart';
class StatesServices{
  Future<WorldStatesModel>fecthWorldStateRecords()async{
final response=await http.get(Uri.parse(AppUrl.worldstatesApi));
if(response.statusCode==200){

  var data=jsonDecode(response.body);
  return WorldStatesModel.fromJson(data);

}else{
  throw Exception('error');
}
  }


  Future<List<dynamic>>Countriesstatesmodel()async{
  final response=await http.get(Uri.parse(AppUrl.worldstatesApi));
  if(response.statusCode==200){
var data;
  data=jsonDecode(response.body);
  return data;

  }else{
  throw Exception('error');
  }
  }
}
