import 'package:app_recetas/api/api_service.dart';
import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final TextEditingController controller = TextEditingController();
  List resultados = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: "Buscar"),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              resultados = await ApiService.getSearch(controller.text);
              setState(() {
                
              });
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Padding(padding: EdgeInsets.all(20), 
      child: Card(child: Column(
        children: [
          
        ],
      ),)
      ,)
    );
  }
}
