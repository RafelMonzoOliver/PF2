import 'package:flutter/material.dart';

class Personalpage extends StatefulWidget {


  @override
  _PersonalPage createState() => _PersonalPage();
}

class _PersonalPage extends State<Personalpage> {

//Els valors de l'objecte
  String _nom = "";
  String _cognoms = "";
  String _email ="";
  String _password ="";
  String _data = "";
  String _pais = "Espanya";
  
  TextEditingController _inputFieldDataController = TextEditingController();

//la llista de paisos
  List<String> _paisos = ["Andorra","Anglaterra","Espanya","França","Estats units","China"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Monzó Oliver"),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 20.0),
        //la llista de inputs
        children: [
          _crearInput(),
          _crearCognom(),
          Divider(),
          _crearEmail(),
          _crearPassword(),
          //Divider(),
          //_crearData(context),
          Divider(),
          _crearDropdown(),

          SizedBox(height: 20),

          //el boto que crea l'objecte
          FloatingActionButton(
            heroTag: "btnCrear",
            onPressed: () {
              Navigator.pop(context, {
                "nom": _nom,
                "cognoms": _cognoms,
                "email": _email,
                //"data": _data,
                "pais": _pais
              });
            },
            child: Text("Crear"),
          )
        ],
      ),
    );
  }

  //input del nom
  Widget _crearInput() {
    return TextField(
      decoration: InputDecoration(
        labelText: "Nom",
        helperText: "Posi el nom complet",
        icon: Icon(Icons.account_circle),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
      ),
      onChanged: (v) => setState(() => _nom = v),
    );
  }

  //input dels cognoms
  Widget _crearCognom() {
    return TextField(
      decoration: InputDecoration(
        labelText: "Cognoms",
        icon: Icon(Icons.abc),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
      ),
      onChanged: (v) => setState(() => _cognoms = v),
    );
  }


  //input del correu electronic
  Widget _crearEmail() {
    return TextField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: "Correu electronic",
        icon: Icon(Icons.email),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
      ),
      onChanged: (v) => setState(() => _email = v),
    );
  }

  //input de la contrasenya
  Widget _crearPassword(){
    return TextField(
      obscureText: true,
      decoration: InputDecoration(
        labelText: "Password",
        icon: Icon(Icons.lock),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
      ),
      onChanged: (v) => setState(() => _password = v),
    );
  }

  //input de la data de naixament 
  Widget _crearData(BuildContext context){
    return TextField(
      controller: _inputFieldDataController,
      decoration: InputDecoration(
        labelText: "Data naixament",
        icon: Icon(Icons.calendar_today),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20.0)),
      ),
      onTap: () async {
        FocusScope.of(context).requestFocus(FocusNode());
        DateTime? picked = await showDatePicker(
          context: context,
          locale: Locale("es", "ES"),
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2030),
        );

        if (picked != null) {
          setState(() {
            _data = picked.toString().split(" ")[0];
            _inputFieldDataController.text = _data;
          });
        }
      },
    );
  }

  //input dels idiomes seleccionables
  Widget _crearDropdown() {
    return Row(
      children: [
        Icon(Icons.language),
        SizedBox(width: 30.0),
        Expanded(
          child: DropdownButton(
            value: _pais,
            items: _paisos.map((p) {
              return DropdownMenuItem(
                child: Text(p),
                value: p,
              );
            }).toList(),
            onChanged: (v) {
              setState(() {
                _pais = v as String;
              });
            },
          ),
        )
      ],
    );
  }
}
