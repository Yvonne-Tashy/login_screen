import 'package:flutter/material.dart';
import 'package:login/components/my_button.dart';
import 'package:login/components/my_textfield.dart';
import 'package:login/components/square_tile.dart';

class LoginPage extends StatelessWidget {
LoginPage({super.key});
//Text editing controllers
final usernameController = TextEditingController();
final passwordController = TextEditingController();

//Sign user in method
void signUserIn(){}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 5),
              //logo
              Icon(
                Icons.lock,
                size: 100,
              ),
               const SizedBox(height: 50),

              //WELCOME BACK, YOU'VE BEEN MISSED
              Text("Welcome back, you've been missed",
              style: TextStyle(color: Colors.grey[700],
              fontSize: 16,
              ),
              ),
              const SizedBox(height: 25),

              //USERNAME textfield
              MyTextfield(
                controller: usernameController,
                hintText: "username",
                obscureText: false,
              ),
              const SizedBox(height: 25),
          
              //password textfield
              MyTextfield(
                controller: passwordController,
                hintText: "password",
                obscureText: true,
              ),
              const SizedBox(height: 25),
          
              //forgot password?
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("forgot password?",
                    style: TextStyle(color: Colors.grey[600]),),
                  ],
                ),
              ),
              const SizedBox(height: 25),
          
              //signin button
              MyButton(
                onTap: signUserIn,
              ),
              const SizedBox(height: 50),
          
              //or continue with
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  children: [
                    Expanded(child: 
                    Divider(
                      thickness: 0.5,
                      color: Colors.grey[400],
                    ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Text("or continue with",
                      style: TextStyle(color: Colors.grey[700]),
                      ),
                    ),
                    Expanded(child: 
                    Divider(
                      thickness: 0.5,
                      color: Colors.grey[400],
                    ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
          
              //google+apple buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const[
                  //google button
                  SquareTile(imagePath: "lib/images/google.jpg"),

                   SizedBox(width: 25),
                  //apple button
                  SquareTile(imagePath: "lib/images/Apple.jpg"),
                ],
              ),
              const SizedBox(height: 50),

                  //not a memeber?register now 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     
                      Text("Not a memeber? ",
                      style: TextStyle(color: Colors.black87),
                      ),
                      const SizedBox(width: 4,),
                      Text("Register now",
                      style: TextStyle(
                        color: Colors.blue, fontWeight: FontWeight.bold
                      ),)
                    ],
                  )
            ],
          ),
        ),
      ),
    );
  }
}