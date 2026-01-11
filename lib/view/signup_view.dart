import 'package:flutter/material.dart';
import 'package:mvvm_flutter/res/components/round_button.dart';
import 'package:mvvm_flutter/utilis/routes/routes_name.dart';
import 'package:mvvm_flutter/utilis/utils.dart';
import 'package:mvvm_flutter/view_model/auth_view_model.dart';
import 'package:provider/provider.dart';
import 'dart:developer' as dev;

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViwewState();
}

class _SignUpViwewState extends State<SignUpView> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  ValueNotifier<bool> obsecurePassowrd = ValueNotifier<bool>(true);

  @override
  void dispose() {
    super.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewMode = Provider.of<AuthViewModel>(context);
    final hight = MediaQuery.of(context).size.height * 1;
    return Scaffold(
        appBar: AppBar(
          title: const Text("Sign Up"),
          centerTitle: true,
        ),
        body: SafeArea(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailcontroller,
              focusNode: emailFocusNode,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: "Enter your Email",
                prefixIcon: Icon(Icons.email),
              ),
              onFieldSubmitted: (value) {
                Utils.fieldFocusChange(
                    context, emailFocusNode, passwordFocusNode);
              },
            ),
            ValueListenableBuilder(
                valueListenable: obsecurePassowrd,
                builder: (context, value, child) {
                  return TextFormField(
                    controller: passwordcontroller,
                    obscureText: obsecurePassowrd.value,
                    focusNode: passwordFocusNode,
                    decoration: InputDecoration(
                        hintText: "Enter your password",
                        prefixIcon: const Icon(Icons.lock_open_outlined),
                        suffixIcon: InkWell(
                            onTap: () {
                              obsecurePassowrd.value = !obsecurePassowrd.value;
                            },
                            child: obsecurePassowrd.value
                                ? const Icon(Icons.visibility_off)
                                : const Icon(Icons.visibility))),
                  );
                }),
            SizedBox(
              height: hight * .085,
            ),
            RoundButton(
              title: "Sign Up",
              loading: authViewMode.signUpLoading,
              onpress: () {
                dev.log("Api hit");

                if (emailcontroller.text.isEmpty) {
                  Utils.flushBarErrorMessage("Please Enter Email", context);
                } else if (passwordcontroller.text.isEmpty) {
                  Utils.flushBarErrorMessage("Please Enter Password", context);
                } else if (passwordcontroller.text.length < 6) {
                  Utils.flushBarErrorMessage(
                      "Please Enter 6 digit Password", context);
                } else {
                  Map<String, dynamic> data = {
                    'email': emailcontroller.text.toLowerCase().trim(),
                    'password': passwordcontroller.text.toLowerCase().trim()
                  };
                  authViewMode.signUpApi(data, context);
                  dev.log("Api hit");
                }
              },
            ),
            SizedBox(
              height: hight * 0.02,
            ),
            InkWell(
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.login);
                },
                child: const Text("already have an account?  Login"))
          ],
        )));
  }
}
