
import 'package:flutter/material.dart';
import 'package:flutter_application_1/basedatos/basedatoshelper.dart';
import 'package:flutter_application_1/widget/lista.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState(){
    return Login();
  }
}

class Login extends State<Pagina1>{

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usuario = TextEditingController();
  final TextEditingController _password = TextEditingController();

  String? _validarUsuario(String? value){
    if(value == null || value.isEmpty){
      return "El usuario no puede estar vacio";
    }
    List<String> espacios = value.split(" ");
    if(espacios.length > 1){
      return "El usuario no puede tener espacios";
    }
    if(value.length < 4){
      return "El usuario debe tener al menos 4 caracteres";
    }
    return null;
  }

  String? _validarPassword(String? value){
    int contadorMay = 0, contadorNum = 0;
    String password = _password.text.trim();

    if(value == null || value.isEmpty){
      return "La contraseña no puede estar vacia";
    }
    List<String> espacios = value.split(" ");
    if(espacios.length > 1){
      return "La contraseña no puede tener espacios";
    }
    if(value.length < 6){
      return "La contraseña debe tener al menos 6 caracteres";
    }
    /*if(password.contains(RegExp(r'[A-Z]'))){
      contador++;
    }
    print(contador);*/
    for(int i = 0; i  < password.length; i++){
      int ascii = password.codeUnitAt(i);
      if(ascii >= 65 && ascii <= 90){
        contadorMay++;
      }
    }
    if(contadorMay < 1){
      return "La contraseña debe tener al menos una letra mayuscula";
    }
    for(int i = 0; i  < password.length; i++){
      int ascii = password.codeUnitAt(i);
      if(ascii >= 48 && ascii <= 57){
        contadorNum++;
      }
    }
    if(contadorNum < 1){
      return "La contraseña debe tener al menos un numero";
    }
    return null;
  }

  void _validar()async{
    String u = _usuario.text; //se podria usar .trim() pero ya no es necesario
    String p = _password.text;
    DateTime fecha = DateTime.now();
    if(_formKey.currentState!.validate()){
       await Basedatoshelper().insertar(u, p, fecha.toString());
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Usuario agregado"),
        backgroundColor: Colors.green,
      ));
      _usuario.clear();
      _password.clear();
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("El formulario no es valido"),
        backgroundColor: Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    TextFormField(
                      controller: _usuario,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Usuario",
                        border: OutlineInputBorder()
                      ),
                      validator: _validarUsuario,
                    ),
                    SizedBox(height: 10,),
                    TextFormField(
                      controller: _password,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder()
                      ),
                      validator: _validarPassword,
                    ),
                    SizedBox(height: 20,),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _validar,
                        child: Text("Aceptar"),
                      ),
                    ),
                    SizedBox(height: 10,),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: (){
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Lista()),
                          );
                        },
                        icon: Icon(Icons.list),
                        label: Text("Ver Usuarios"),
                      ),
                    )
                    
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}