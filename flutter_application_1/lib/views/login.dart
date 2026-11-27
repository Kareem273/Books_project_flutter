import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/customfield.dart';
import 'package:flutter_application_1/poviders/authprovider.dart';
import 'package:flutter_application_1/views/homepage.dart';
import 'package:flutter_application_1/views/signuppage.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
   Login({super.key});
  final formkey = GlobalKey<FormState>();
  final TextEditingController _emailcontroller= TextEditingController();
  final TextEditingController _passwordcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    Authprovider provider = Provider.of<Authprovider>(context,listen: false);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title : Text("Login"),),
      body: SafeArea(child: Padding(
        padding:EdgeInsetsGeometry.all(8),
        child: Form(
          key:  formkey,
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                child:Icon(Icons.person,size: 50,)

              ),
              SizedBox(height: 12,),
              CustomField(
                controller: _emailcontroller,
                ispassword: false, 
                valdate: (String ? p1){
                  if(p1==null||p1.trim().isEmpty)
                  {
                    return "not valied";
                  }
                  else{
                    return null;
                  }
                }, 
                preffix: Icons.email, 
                label: "Email"
              ),
              SizedBox(height: 12,),
              CustomField(
                controller: _passwordcontroller, 
                ispassword: true, 
                valdate: (String ?p1)
                {
                  if(p1==null||p1.length<6)
                  {
                      return "not valied";
                  }
                  else{
                    return null;
                  }
                }, 
                preffix: Icons.password, 
                label: "password"),

                SizedBox(height: 12,),

                ElevatedButton(onPressed: ()async{
                  if(formkey.currentState!.validate()){
                    await provider.login(email: _emailcontroller.text, password: _passwordcontroller.text);
                    if(!context.mounted) return;
                    if(provider.authmodel!=null&&provider.errormessage==null)
                    {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(provider.authmodel!.message)));
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(provider.errormessage??"unknown error")));
                    }
                  }
                }, child: Text("Login")),

                SizedBox(height: 12,),
                Row(
                        children: [Text("Already have an account"), SizedBox(width: 12,) ,TextButton(onPressed:(){Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => Signuppage()),
                                    ); },
                                    child: Text("signup"))],
                       )


            ],
          )
         ), 
      )
      ),
    );
  }
}