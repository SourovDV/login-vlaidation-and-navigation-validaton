import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:navigator_project/Routers/router.dart';
import 'package:navigator_project/Routers/routerPage.dart';
import 'package:navigator_project/authservice.dart';

class loginScreen extends StatefulWidget {
   loginScreen({super.key});

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  final formkey = GlobalKey<FormState>();

  TextEditingController gmailController = TextEditingController();

   TextEditingController passwordController = TextEditingController();

   final reserveGmail = "sourov";

   final reservepassword = "700790";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Login",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              TextFormField(
                controller:gmailController ,
                validator: (text){
                  if(text==null || text.isEmpty){
                    return "you must provide value";
                  }
                },
                decoration: InputDecoration(
                  label: Text("Email"),
                  hintText: "Enter your email",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(
                        color: Colors.black26,
                        width: 3
                    )
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Colors.black26,
                          width: 3
                      )
                  ),
                ),


              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: passwordController,
                validator: (text){
                  if(text==null || text.isEmpty){
                    return "you must provide value";
                  }
                },
                decoration: InputDecoration(
                  label: Text("password"),
                  hintText: "Enter your password",
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Colors.black26,
                          width: 3
                      )
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Colors.black26,
                          width: 3
                      )
                  ),
                ),


              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                if(formkey.currentState!.validate()){
                  print("it's working");
                  if(gmailController.text==reserveGmail && passwordController.text == reservepassword){
                    AuthService.isLoggedIn =true;
                    context.goNamed(AppRouter.home);
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Wrong Email or Password")),
                    );
                  }
                }else{
                  print("not good");
                }
              }, child: Text("Login"))
            ],
          )
      ),
    );
  }
}
