//internet sa jaha sa data a rha ha vo wala kam is ma kry ga

import 'dart:convert';
 import 'package:http/http.dart' as http;

class Network{
 static  Future<Map<String , dynamic>> getPrayerApi(String url )async{
    var res = await http.get(Uri.parse(url));
    Map<String , dynamic> serverData = jsonDecode(res.body);
    // print(serverData['data'][4]['timings']['Isha']);
    return serverData;
  }
 }