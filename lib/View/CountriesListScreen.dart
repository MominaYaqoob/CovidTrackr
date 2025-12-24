import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../Services/states_services.dart';
import 'detail_screen.dart';
class Countrieslistscreen extends StatefulWidget {
  const Countrieslistscreen({super.key});

  @override
  State<Countrieslistscreen> createState() => _CountrieslistscreenState();
}

class _CountrieslistscreenState extends State<Countrieslistscreen> {
  TextEditingController serachcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    StatesServices statesServices=StatesServices();
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: serachcontroller,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  hintText: 'Search with country name',
                  suffixIcon: serachcontroller.text.isEmpty ? const Icon(Icons.search) :
                  GestureDetector(
                      onTap: (){
                        serachcontroller.text = "" ;
                        setState(() {
                        });
                      },
                      child: Icon(Icons.clear)),

                ),
                onChanged: (value){
                  setState(() {

                  });
                },
              ),

            ),
            Expanded(
              child: FutureBuilder(
                  future: statesServices.Countriesstatesmodel(),
                  builder: (context,AsyncSnapshot<List<dynamic>>  snapshot){
                    print(snapshot);
                    if(!snapshot.hasData){
                      return ListView.builder(
                        itemCount: 4,
                        itemBuilder: (context, index){
                          return Shimmer.fromColors(
                            baseColor: Colors.grey.shade700,
                            highlightColor: Colors.grey.shade100,
                            enabled: true,
                            child: Column(
                              children: [
                                ListTile(
                                  leading:  Container(height: 50 , width: 50, color: Colors.white,),
                                  title:  Container(
                                    width: 100,
                                    height: 8.0,
                                    color: Colors.white,
                                  ),
                                  subtitle:  Container(
                                    width: double.infinity,
                                    height: 8.0,
                                    color: Colors.white,
                                  ),
                                ),

                              ],
                            ),
                          );
                        },

                      );
                    }else {
                      return ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index){
                            String name = snapshot.data![index]['country'];
                            if(serachcontroller.text.isEmpty){
                              return Column(
                                children: [
                                  InkWell(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context) =>  DetailScreen(
                                        image: snapshot.data![index]['countryInfo']['flag'],
                                        name: snapshot.data![index]['country'] ,
                                        totalCases:  snapshot.data![index]['cases'] ,
                                        totalRecovered: snapshot.data![index]['recovered'] ,
                                        totalDeaths: snapshot.data![index]['deaths'],
                                        active: snapshot.data![index]['active'],
                                        test: snapshot.data![index]['tests'],
                                        todayRecovered: snapshot.data![index]['todayRecovered'],
                                        critical: snapshot.data![index]['critical'] ,
                                      )));
                                    },
                                    child: ListTile(
                                      leading: Image(
                                        height: 50,
                                        width: 50,
                                        image: NetworkImage(snapshot.data![index]['countryInfo']['flag']),),
                                      title: Text(snapshot.data![index]['country']) ,
                                      subtitle:  Text("Effected: "+ snapshot.data![index]['cases'].toString()) ,
                                    ),
                                  ),
                                  Divider()
                                ],
                              );

                            }else if(name.toLowerCase().contains(serachcontroller.text.toLowerCase())){
                              return Column(
                                children: [
                                  ListTile(
                                    leading: Image(
                                      height: 50,
                                      width: 50,
                                      image: NetworkImage(snapshot.data![index]['countryInfo']['flag']),),
                                    title: Text(snapshot.data![index]['country']) ,
                                    subtitle:  Text("Effected: "+ snapshot.data![index]['cases'].toString()) ,
                                  ),
                                  Divider()
                                ],
                              );
                            }else {
                              return Container();
                            }
                          }
                      );
                    }
                  }),
            )
          ],
        ),
      ),
    );
  }
}