import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:signinsignup/Providers/Loginprovider.dart';
import 'package:signinsignup/Screens/Homeee.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController email = TextEditingController();
    TextEditingController pass = TextEditingController();
    return Scaffold(
      appBar: AppBar(),
      body: Consumer<Loginprovider>
        (builder: (context , value , child)
        {
          return Container(
             child: Padding(padding: const EdgeInsets.all(16),
             child: Column(
                 children: [
                   TextFormField(
                     decoration: InputDecoration(
                       hintText: "Email",
                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)
                         ,),
                     ),
                     controller: email,
                   ),
                   SizedBox(height: 20,),

                   TextFormField(
                     decoration: InputDecoration(
                       hintText: "passworrd",
                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                     ),
                     controller: pass,
                   ),
                   SizedBox(height: 20,),
                   OutlinedButton(onPressed: ()async
                   {
                     bool Signup = await Provider.of<Loginprovider>(context , listen: false).Login(email, pass);
                     if(Signup)
                       {
                         Navigator.push(context, MaterialPageRoute(builder: (context) => Homeee()));
                         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error")));
                       }
                   } , child: Text("Login")),
                 ],
             ),
             ),
          );
        },),
    );
  }
}
