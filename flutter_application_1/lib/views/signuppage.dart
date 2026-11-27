

import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/customfield.dart';
import 'package:flutter_application_1/poviders/authprovider.dart';
import 'package:flutter_application_1/views/homepage.dart';
import 'package:flutter_application_1/views/login.dart';
import 'package:provider/provider.dart';

class Signuppage extends StatelessWidget {
   Signuppage({super.key});

   final formKey = GlobalKey<FormState>();
   final TextEditingController _emailcontroller= TextEditingController();
   final TextEditingController _namecontroller= TextEditingController();
   final TextEditingController _passwordcontroller= TextEditingController();
   final TextEditingController _phonecontroller= TextEditingController();   

  @override
  Widget build(BuildContext context) {
    Authprovider provider = Provider.of<Authprovider>(context,listen: false);
    return Scaffold(
      appBar: AppBar( centerTitle: true,title: Text("SignUp"),),
      body: SafeArea(
        child:Padding(
          padding:EdgeInsetsGeometry.all(8),
          child: Form(
            key:formKey,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 50,
                    child: Icon(Icons.person ,size: 50,),
                  ),
                  SizedBox(height: 15,),
                  
                  CustomField(
                    controller: _namecontroller,
                     ispassword: false,
                      valdate: (String? p1) {  
                        if(p1==null||p1.trim().isEmpty)
                        {
                          return "Cannot be empty";
                        }
                        else{
                          return null;
                        }
                      },
                       preffix: Icons.person, 
                       label: 'UserName',
                      ),

                       SizedBox(height: 15,),
                  
                      CustomField(
                      controller: _emailcontroller,
                      ispassword: false,
                        valdate: (String? p1) {  
                          if(p1==null||!p1.contains('@'))
                          {
                            return "email is not valid";
                          }
                          else{
                            return null;
                          }
                        },
                        preffix: Icons.email, 
                        label: 'Email',
                        ),
                         SizedBox(height: 15,),
                  
                      CustomField(
                      controller: _phonecontroller,
                      ispassword: false,
                        valdate: (String? p1) {  
                          if(p1==null||p1.trim().isEmpty)
                          {
                            return "Cannot be empty";
                          }
                          else{
                            return null;
                          }
                        },
                        preffix: Icons.phone, 
                        label: 'phone',
                        ),
                         SizedBox(height: 15,),
                  
                      CustomField(
                      controller: _passwordcontroller,
                      ispassword: true,
                        valdate: (String? p1) {  
                          if(p1==null||p1.length<6)
                          {
                            return "too short";
                          }
                          else{
                            return null;
                          }
                        },
                        preffix: Icons.person, 
                        label: 'password',
                        ),

                        SizedBox(height: 18,),

                       ElevatedButton(onPressed: ()async{
                          if(formKey.currentState!.validate())
                          {
                            await provider.register(name: _namecontroller.text, email: _emailcontroller.text, phone: _phonecontroller.text, password: _passwordcontroller.text);
                            if(!context.mounted)return;
                          if (provider.authmodel != null && provider.errormessage == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(provider.authmodel!.message),
                              backgroundColor: Colors.green,
                            ),
                            
                          );
                           Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                        } 
                          else{
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(provider.errormessage??"unknown error"),));
                          }
                          }
                       }, child: Text("SignUp")), 

                       SizedBox(height: 12,),

                       Row(
                        children: [Text("Already have an account"), SizedBox(width: 12,) ,TextButton(onPressed:(){Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => Login()),
                                    ); },
                                    child: Text("login"))],
                       )

                ],
            ),
          ), 
        )
       ),
    );
  }
}

