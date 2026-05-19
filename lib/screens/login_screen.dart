import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/screens/register_screen.dart';
import 'package:scholar_chat/widgets/custom_button.dart';
import 'package:scholar_chat/widgets/custom_text_field.dart';

import '../constants.dart';
import '../helper/show_snack_bar.dart';
import 'chat_page.dart';




class LoginScreen extends StatefulWidget {
  LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey();
  String? email, password;



  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor: kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                SizedBox(height: 75,),
                Image.asset('assets/images/scholar.png', height: 100,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Scholar Chat',
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.white,
                      fontFamily: 'pacifico',
                    ),
                    ),
                  ],
                ),

                SizedBox(height: 75,),



                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LOGIN',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20,),
                CustomFormTextField(
                  onChanged: (data){
                    email = data;
                  },
                  hintText: ('Email'),
                ),

                SizedBox(height: 10,),

                CustomFormTextField(
                  obscureText: true,
                  onChanged: (data)
                  {
                    password = data;
                  },
                  hintText: ('Password'),
                ),

                SizedBox(height: 40,),

                CustomButton(
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      isLoading = true;
                      setState(() {

                      });
                      try {
                        await loginUser();
                        Navigator.pushNamed(context, ChatPage.id, arguments: email);

                      } on FirebaseAuthException catch (ex) {
                        if (ex.code == 'user_not_found') {
                          showSnackBar(context, 'user not found');
                        } else if (ex.code == 'wrong_password') {
                          showSnackBar(context, 'wrong_password');
                        }
                      } catch (ex) {
                        print(ex);
                        showSnackBar(context, 'there was an error');
                      }
                      isLoading = false;
                      setState(() {

                      });

                    } else {

                    }
                  },

                  title: 'LOGIN',
                ),

                SizedBox(height: 10,),


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('do not have an account ?',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                    ),
                    GestureDetector(
                      onTap: ()
                      {
                        Navigator.pushNamed(context, RegisterScreen.id);
                      },
                      child: Text('    REGISTER',
                        style: TextStyle(
                          color: Color(0xffc7EDE6),
                        ),
                      ),
                    ),

                  ],
                ),

                Spacer(flex: 3,),


              ],
            ),
          ),

        )

      ),
    );
  }



  Future<void> loginUser() async {
    UserCredential user = await FirebaseAuth.instance.signInWithEmailAndPassword(email: email!, password: password!);
  }

}
