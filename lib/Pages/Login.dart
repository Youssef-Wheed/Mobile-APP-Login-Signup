import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:login/Pages/Signup.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController Email = TextEditingController();
    TextEditingController CreatePassword = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Image.asset('assets/top.png'),
          SizedBox(height: 40),
          Text(
            'Welcome Back!',
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color(0xff64C3BF),
              ),
            ),
          ),
          Text(
            'Login',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color(0xff000000),
              ),
            ),
          ),
          SizedBox(height: 20),
          Image.asset('assets/welcome.png', width: 300),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: Email,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Email',
                hintStyle: TextStyle(
                  color: Color(0xffACA7A7),
                  fontWeight: FontWeight.bold,
                ),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff64C3BF), width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff64C3BF), width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: CreatePassword,
              obscureText: true,

              keyboardType: TextInputType.visiblePassword,
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.visibility, color: Color(0xffACA7A7)),
                filled: true,
                fillColor: Colors.white,
                hintText: 'Create Password',
                hintStyle: TextStyle(
                  color: Color(0xffACA7A7),
                  fontWeight: FontWeight.bold,
                ),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff64C3BF), width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff64C3BF), width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          SizedBox(height: 8,),
          Padding(
            padding: const EdgeInsets.only(left: 250),
            child: Text('Forget Password?',style: GoogleFonts.poppins(
              textStyle: TextStyle(
                color: Color(0xff64C3BF),
                decoration: TextDecoration.underline,
                decorationColor:Color(0xff64C3BF),
              ),
            ),),
          ),
          SizedBox(height: 20),
          Container(
            alignment: Alignment.center,
            // color: Color(0xff64C3BF),
            width: 199.6300048828125,
            height:38.211769104003906,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color(0xff64C3BF),
            ),

            child: Text('Login',style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Don’t Have Account?',style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  // fontSize: 7,
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (c)=>Signup()));
                },
                child: Text(' Signup',style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color:Color(0xff64C3BF),
                    fontWeight: FontWeight.w500,
                  ),
                ),),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
