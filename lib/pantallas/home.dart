import 'package:app_recetas/api/api_service.dart';
import 'package:app_recetas/pantallas/detalles.dart';
import 'package:app_recetas/pantallas/search.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List recetas = [];
  List filtrar = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("App Recetas"),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Search()),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: FutureBuilder(
        future: ApiService.getRecipes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          recetas = snapshot.data!['recipes'];
          final mostrar = filtrar.isEmpty ? recetas : filtrar;

          return ListView.builder(
            itemBuilder: (context, index) {
              final datas = mostrar[index];
              return Column(
                children: [
                  Card(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Detalles(detalles: datas),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Image.network(
                            datas['image'],
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          Row(
                            children: [
                              SizedBox(width: 10),
                              Text(
                                "${datas['name']}.",
                                style: TextStyle(fontWeight: FontWeight(600)),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              SizedBox(width: 10),
                              Icon(Icons.area_chart_sharp, color: Colors.red,),
                              Text("${datas['difficulty']}."),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(width: 10),
                              Icon(Icons.timelapse),
                              Text("${datas['prepTimeMinutes']}"),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(width: 10),
                              Icon(Icons.assistant_photo),
                              Text("${datas['cuisine']}"),
                            ],
                          ),
                          Row(
                            children: [
                              SizedBox(width: 10),
                              Icon(Icons.star, color: Colors.yellow),
                              Text("${datas['rating']}"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
            itemCount: mostrar.length,
          );
        },
      ),
    );
  }
}
