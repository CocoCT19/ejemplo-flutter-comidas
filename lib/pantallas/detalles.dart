import 'package:flutter/material.dart';

class Detalles extends StatelessWidget {
  final Map detalles;

  const Detalles({super.key, required this.detalles});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      
      appBar: AppBar(title: Text("${detalles["name"]}")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              detalles["image"],
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),SizedBox(height: 20,),
            Text(
              "${detalles["name"]}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          
            Padding(padding: EdgeInsets.all(20), child: Column(children: [
              Text("${detalles["ingredients"]}"),
            SizedBox(height: 20,),
            Text("${detalles["instructions"]}"),
            Padding(
              padding: EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(Icons.star, color: Colors.yellow),
                  Text("${detalles["rating"]}"),
                  
                  
                  
                ],
              ),
            ),
            ListTile(leading: Icon(Icons.timelapse,color: Colors.deepOrange,),title: Text("${detalles["cookTimeMinutes"]} min"), ),
            ListTile(leading: Icon(Icons.area_chart_sharp, color: Colors.red,), title: Text("${detalles["difficulty"]}"),)
            
            ],
            ),
            )
            
          ],
        ),
      ),
    );
  }
}
