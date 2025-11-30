
import 'package:flutter/material.dart';
import 'package:flutter_application_1/basedatos/basedatoshelper.dart';
import 'package:flutter_application_1/widget/pagina1.dart';

class Lista extends StatefulWidget{
  const Lista({super.key});
  @override
  State<StatefulWidget> createState(){
    return datosLista();
  }
}

class datosLista extends State<Lista>{

  List<Map<String, dynamic>> usuarios = [];
  String nombre = "";

  void initState(){
    super.initState();
    cargarDatos();
  }

  void cargarDatos() async{
    List<Map<String, dynamic>> datos = await Basedatoshelper().obtenerUsuario();
    if(!mounted) return;
    setState(() {
      usuarios = datos; //aqui la variable usuarios recibe el total de usuarios
      print('La lista tiene: ${usuarios}');
    });
  }

  void _eliminar(int id){
    eliminar(id);
  }

  void eliminar(int id) async {
    await Basedatoshelper().eliminar(id);
    cargarDatos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("Lista de usuarios"),
        backgroundColor: Colors.blue,
        centerTitle: true,       
      ),

      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: usuarios.isEmpty ? Center(child:Text("Aun no hay usuarios registrados por aquí"))
            : ListView.builder(
              itemCount: usuarios.length,
              itemBuilder: (context, index){
                nombre = usuarios[index]['usuario'][0];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(nombre.toUpperCase(),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                    ),
                    ),
                  ),
                  title: Text(usuarios[index]['usuario']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Password: ${usuarios[index]['password']}'),
                      Text('Fecha de registro: ${usuarios[index]['fechaRegistro']}'),
                    ],
                  ),
                  trailing: IconButton(
                    onPressed: (){
                      showDialog(
                        context: context,
                        builder: (BuildContext context){
                          return AlertDialog(
                            title: Text("ALERTA"),
                            content: Text("Esta seguro de eliminar el usuario?"),
                            actions:[
                              TextButton(
                                child: Text("Cancelar"),
                                onPressed: (){
                                  Navigator.of(context).pop(); //aqui cierra el cuadro de dialogo
                                },
                              ),
                              TextButton(
                                child: Text("Eliminar"),
                                onPressed: (){
                                  _eliminar(usuarios[index]['id']);
                                  Navigator.of(context).pop(); //aqui cierra el cuadro de dialogo
                                },
                              ),
                            ],
                          );
                        }
                      );
                    },
                    icon:Icon(Icons.delete),
                  ),
                );
              }
            )
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: ElevatedButton.icon(
                onPressed: (){
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Pagina1()),
                  );
                },
                icon: Icon(Icons.arrow_back),
                label: Text("Regresar"),
              ),
            ),
          )
        ],
      ),
      
      
    );
  }
}