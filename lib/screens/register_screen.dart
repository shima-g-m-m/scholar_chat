import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/screens/chat_page.dart';
import '../constants.dart';
import '../helper/show_snack_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'login_screen.dart';


class RegisterScreen extends StatefulWidget {
   RegisterScreen({Key? key}) : super(key: key);

 static String id = 'RegisterScreen';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
String? email;

String? password;

bool isLoading = false;

GlobalKey<FormState> formKey = GlobalKey();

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
                      Text('REGISTER',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20,),
                  CustomFormTextField(
                    onChanged: (data)
                    {
                      email = data;
                    },
                    hintText: ('Email'),
                  ),

                  SizedBox(height: 10,),

                  CustomFormTextField(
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
                          await registerUser();
                          Navigator.pushNamed(context, ChatPage.id);
                        } on FirebaseAuthException catch (ex) {
                          if (ex.code == 'weak-password') {
                            showSnackBar(context, 'weak password');
                          } else if (ex.code == 'email-already-in-use') {
                            showSnackBar(context, 'email already exists');
                          }
                        } catch (ex) {
                          showSnackBar(context, 'there was an error');
                        }
                        isLoading = false;
                        setState(() {

                        });

                      } else {

                      }
                    },


                    title: 'REGISTER',
                  ),

                  SizedBox(height: 10,),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('already have an account ?',
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      GestureDetector(
                        onTap: ()
                        {
                          Navigator.pop(context);
                        },
                        child: Text('    LOGIN',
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
    )
    ;
  }


  Future<void> registerUser() async {
     var auth = FirebaseAuth.instance;
    UserCredential user = await auth.createUserWithEmailAndPassword(email: email!, password: password!);
  }
}
