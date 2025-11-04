import 'package:flutter/material.dart';
import 'package:flutter_pf2/screens/PersonalPage.dart';
import 'package:flutter_pf2/screens/WidgetPage.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, String>? persona;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PF2"),
      ),
      body: Column(
        children: [
          Text("Bienvenido a mi aplicación"),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              //Boto de la Personal Page
              ElevatedButton(
                onPressed: () async {
                  final data = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => Personalpage()),
                  );

                  if (data != null && data["nom"].toString().isNotEmpty) {
                    setState(() {
                      persona = data;
                    });
                  }
                },
                child: Text("Personal"),
              ),

              //boto fins a widget Page
              ElevatedButton(
                onPressed: () async {
                  final DataCell = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => Widgetpage())
                  );
                },
                child: Text("Widget Page"),
              ),
            ],
          ),

          const SizedBox(height: 20),

          //Persona que es mostra
          (persona != null && persona!["nom"]!.isNotEmpty)
              ? Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text("Nom i cognoms: ${persona!['nom']} ${persona!["cognoms"]}"),
                    subtitle: Text("Email: ${persona!['email']}"),
                    trailing: Text("Extras: ${persona!['data']},${persona!["pais"]}"),
                  ),
                )
                //en cas de que no hagi ninguna persona creada
              : Text("No hay persona creada aún")
        ],
      ),
    );
  }
}

