
import 'package:flutter/material.dart';

//import 'package:http/http.dart' as http;
import 'package:json_fina_twoo/Network/network.dart';
import 'package:json_fina_twoo/Prayer/prayer.dart';


class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});


  @override
  HomeState createState()=> HomeState();

}

class HomeState extends State{
  List<Prayer> data = [];
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal[700],
        title: const Text(
          'Prayer Times',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () => test(),
            icon: const Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      // appBar: AppBar(
      //   backgroundColor: Colors.cyanAccent,
      //   title: const Text('API'),
      // actions: [
      //   IconButton(onPressed: ()=>test(), icon: const Icon(Icons.settings))
      // ],
      // ),
      // body: Container(
      //   color: Colors.amber,
      //   child: ListView(
      //     children: [
      //     //  ElevatedButton(onPressed: ()=> getData(), child: const Text('Fetch Data')),
      //       ListView.builder(
      //         shrinkWrap: true,
      //         physics: const NeverScrollableScrollPhysics(),
      //         itemCount: data.length,
      //         itemBuilder: (BuildContext context , int index){
      //           return Padding(padding: const EdgeInsets.all(22) , child :
      //           Card(
      //               elevation: 20,
      //               child : Container(
      //             color: Colors.grey.shade100,
      //             height: 177,
      //             width: double.infinity,
      //             padding: const EdgeInsets.all(15),
      //             child: Column(
      //               children: [
      //                 Text(data[index].date),
      //                 const Spacer(),
      //                 const Row(
      //                   children: [
      //                     Text("Fajr"),
      //                     Spacer(),
      //                     Text("Dhuhr"),
      //                     Spacer(),
      //                     Text("Isha")
      //                   ],
      //                 ),
      //                 const Spacer(),
      //                 Row(
      //                   children: [
      //                     Text(data[index].fajr),
      //                     const Spacer(),
      //                     Text(data[index].dhuhr),
      //                     const Spacer(),
      //                     Text(data[index].isha)
      //                   ],
      //                 ),
      //                 const Spacer(),
      //               ],
      //             )
      //           ) ));
      //         },
      //       )
      //     ],
      //   ),
      // ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal[100]!, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
             Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Daily Prayer Schedule',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal[900],
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: data.length,
                itemBuilder: (BuildContext context, int index) {
                  return Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white.withOpacity(0.9),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16.0),
                      title: Text(
                        data[index].date,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.teal[800],
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text("Fajr", style: TextStyle(fontWeight: FontWeight.bold)),
                              Text("Dhuhr", style: TextStyle(fontWeight: FontWeight.bold)),
                              Text("Isha", style: TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(data[index].fajr, style: const TextStyle(color: Colors.green)),
                              Text(data[index].dhuhr, style: const TextStyle(color: Colors.green)),
                              Text(data[index].isha, style: const TextStyle(color: Colors.green)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

   fetchData() async{
    String url = 'http://api.aladhan.com/v1/calendarByCity/2025/8?city=Lahore&country=Pakistan&method=2';

    Map<String , dynamic> serverData =await Network.getPrayerApi(url);
setState(() {
  data = Prayer.getMonthData(serverData);

});
   // data = Prayer.getMonthData(serverData);

   }



  test(){
    Map<String , dynamic> data = {
      "age" : 100 ,
      "Id" : "Ali" ,
      };

    data['age'];
  }

}

//
/// 2 waly ko constant cass ma da dia our os ko dobara caLL kr lia network ka ander mA YANI Uri parse ka na ander url call ho gia vo url ha network a ander ok
/// is ki 3 4 go to network class  ka fun ma or dobara os ka isi class ka fun ka yaha call kr lia or os ko Map<String , dynamic> serverData variable ma store kr lia
/// phr is varible ki agay access krna hota ha for wala fun ma to vo to ak prayer model ma os ko rakha ha to os class ko for wala fun call kr ka os ma serverData da ga our vo agay chala jy ga jaha ssa ak ak kr ka sara data nikal la ga vaha sa vo array return krta ha os ko arr ko home ki arr ma dal kr is ko lstview buider ma variable ko access kr la ga
///
///

//1 Future<Map<String , dynamic>> fetchData() async{
// 2  String url = 'http://api.aladhan.com/v1/calendarByCity/2023/8?city=Lahore&country=Pakistan&method=2';
//  3  var res = await http.get(Uri.parse(url));
//   4  Map<String , dynamic> serverData = jsonDecode(res.body);
//     // print(serverData['data'][4]['timings']['Isha']);
//   5  return serverData;
// }
//


/// 3 11 prayer model ka nichay fun bna kr os ka ander proper har jaha data ko fun ma daly ga os ka paramaters ma jo data hamy os fun ka lia need ha os ko parameter ma daly ga ka call kr ka kahi our sa os ka ander vo serverdata wala variable full of data sa os ka ander dall da ga
///
//1 getData() async{
// 2  Map<String , dynamic> serverData = await fetchData();
// 3  for(final day in serverData['data']){
//  4   String fajr = day['timings']['Fajr'];
//   5  String dhuhr = day['timings']['Dhuhr'];
//    6 String asr = day['timings']['Asr'];
//  7   String maghrib = day['timings']['Maghrib'];
//  8   String isha = day['timings']['Isha'];
//   9  String date = day['date']['readable'];
//  10  Prayer p = Prayer(fajr, dhuhr, asr, maghrib, isha, date);
//  11   data.add(p);
//   }
//  12   setState(() {
//   });
// }