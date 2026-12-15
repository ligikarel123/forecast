
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:forecast/common/header.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _Homestate();
    }

class _Homestate extends State<Home> {
  Future _getData(String latitude, String longitude) async {
   debugPrint('Vajutati nuppu');
   final response = await http.get(
    Uri.https('api.met.no', 'weatherapi/locationforecast/2.0/compact', {
    'lat': latitude,
    'lon': longitude,
   }),
   headers: {
    'User-Agent': 'Forecast/1.0 (ligi.karel@gmail.com)'
   }
   );
   final data = jsonDecode(response.body);
   debugPrint(data.toString());
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(),
      body: Center(child: IconButton(
        onPressed: () async {
           _getData('59.350653707168966', '24.62139615128975');
           },
           icon: Icon(Icons.thermostat),
       ),
      ),
    );        
  }
}