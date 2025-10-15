import 'package:flutter/material.dart';

void main() {
  runApp(const login());
}

// ignore: camel_case_types
class login extends StatelessWidget {
  const login({super.key});
  void login_button() {}
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
       body: SafeArea(child:
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 30,),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 50,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                
                //logo & Random Company text
                children: [ Image(
                  image: AssetImage('random_logo.png',),height: 100, width: 150, color: Colors.blueGrey.shade900, ),
                Text('Random Company',style: 
                  TextStyle(fontSize: 30, fontFamily: 'rubik medium.ttf', fontWeight: FontWeight.bold,color: Colors.blueGrey.shade900),),
              ],),
          
            // LOGIN text on front
              SizedBox(height: 60,),
              Text('LOGIN',style:
                TextStyle(fontFamily: 'rubik medium.ttf', fontSize: 40, 
                fontWeight: FontWeight.bold, color: Colors.blueGrey.shade900),),
              Text('This is the random company login page. \nthis the practice of login page.', 
                textAlign: TextAlign.center,style: TextStyle(color: Colors.blueGrey.shade900),),
          
            // Email Textformfield
              SizedBox(height: 40,),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  labelStyle: TextStyle(color: Colors.blueGrey.shade700),
                  prefixIcon: Icon(Icons.email),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueGrey),
                    borderRadius: BorderRadius.circular(10,)
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blueGrey,),
                  )
                )
              ),
          
            // Password Textformfield
              SizedBox(height: 30,),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Password', 
                  labelStyle: TextStyle(color: Colors.blueGrey.shade700),
                  prefixIcon: Icon(Icons.lock_open),
                  suffixIcon: Icon(Icons.visibility_off),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blueGrey),
                    borderRadius: BorderRadius.circular(10,)
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.blueGrey,),
                  )
                )
              ),

            //Forget password text (pressable)
              SizedBox(height: 5.0,),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: (){
                    },
                    child: Text('Forget Password',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blueGrey.shade600,
                      fontWeight: FontWeight.bold
                    ),),
                  ),
                ],),

            // login Button ( Elevated button)
              SizedBox(height: 40,),  
              Row( mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                ElevatedButton(onPressed: login_button,
                 style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey.shade900, minimumSize: Size(150, 45) ), 
                 child: Text('Login', style: 
                  TextStyle(color: Colors.white, fontSize:18 ),),
                ),
              ],),

            // Don't have an account & sign in(pressable)
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Text("Don't have an account? ",style: TextStyle(color: Colors.blueGrey.shade800),),
                  InkWell(
                onTap:() { print('signin pressable (ripple affact)'); },
                child: Text('sign in',style: TextStyle(color: Colors.blueGrey.shade700,fontWeight: FontWeight.bold),),  
                ),
              ],),
          ],)  
         ),
        ),
       ),
    );
  }
}
