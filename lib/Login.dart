
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
  var _mediaQuery =  MediaQuery.of(context);

    return SafeArea(child:
    Scaffold(
      appBar: AppBar(title: Row(
        children: <Widget>[
          SvgPicture.asset("assets/images/icon.svg"),
        ],
      ),
          SizedBox(
            width: _mediaQuery.size.width * 0.2,
            height: _mediaQuery.size.height *100,

          ),
      
        ]
      ),


      body:
      SingleChildScrollView(
        child: Column(
        children: [
          SizedBox(
            child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.withOpacity(0.6)
        ),
            ),
          child: Center(child: SvgPicture.asset("assets/images/user-01.svg",width: 24,height: 24, ),
          ),
            ),
        
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Login To your Account",style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500,),),
          ),
         Text('Enter your Details to Login',style: TextStyle(fontSize: 16),),
          Container(
            height: _mediaQuery.size.height*0.5,
            width: _mediaQuery.size.width *1,
            child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(child:
           Column(
         children: [
           Container(
             child: Padding(
               padding: const EdgeInsets.all(6.0),
               child: Row(
                 children: [
                   Text("Username"),
                 ],
               ),
             ),
           ),
        
           Padding(
             padding: const EdgeInsets.all(8.0),
             child:
             TextFormField(
               decoration:InputDecoration(
                   labelText: "Username",
                 border: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(10.0)
                 )
        
               ) ,
             ),
           ),
           Column(
             children: [
               Container(
                 child: Row(
                   children: [
                     Text("Password")
                   ],
                 ),
               ),
             ],
           ),
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: TextFormField(
               decoration:InputDecoration(
                   labelText: "Password",
                   border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(10.0)
                   )
        
               ) ,
             ),
           ),
           Container(
             child: Padding(
               padding: const EdgeInsets.all(8.0),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
        
                   Text("Logged me " ,style: TextStyle(color: Colors.green),),
                   Text("Forget Password?",style: TextStyle(color: Colors.green),)
                 ],
               ),
             ),
           ),
           Padding(
             padding: const EdgeInsets.all(16.0),
             child: SizedBox(
               height: 50,
               width: double.infinity,
               child: ElevatedButton(onPressed: () {},style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey), child:Text("Sign in",style: TextStyle(color: Colors.white),
               ),
               ),
             ),
           ),
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text("Don't have an sign Account?"),
                Text("SignUp",style: TextStyle(color: Colors.green,fontWeight: FontWeight.w600),)
              ],
            ),
          ),
           Container(
             child: Padding(
               padding: const EdgeInsets.all(8.0),
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children: [
                   Text("@2025 Clario"),
                 ],
               ),
             ),
           ),
         ],
           ) ),
            ),
          )
        
        ],
        ),
      ),

    )
    );
  }
}
