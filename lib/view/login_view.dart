import 'package:flutter/material.dart';
import 'package:mvvm_flutter/res/components/round_button.dart';
import 'package:mvvm_flutter/utilis/routes/routes_name.dart';
import 'package:mvvm_flutter/utilis/utils.dart';
import 'package:mvvm_flutter/view_model/auth_view_model.dart';
import 'package:mvvm_flutter/view_model/user_view_model.dart';
import 'dart:developer' as dev;
import 'package:provider/provider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController _emailcontroller = TextEditingController();
  TextEditingController _passwordcontroller = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  ValueNotifier<bool> _obsecurePassowrd = ValueNotifier<bool>(true);

  @override
  void dispose() {
    super.dispose();
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewMode = Provider.of<AuthViewModel>(context);
    // final saveUser = Provider.of<UserViewModel>(context);
    final hight = MediaQuery.of(context).size.height * 1;
    return Scaffold(
        appBar: AppBar(
          title: const Text("Login"),
          centerTitle: true,
        ),
        body: SafeArea(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: _emailcontroller,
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
                valueListenable: _obsecurePassowrd,
                builder: (context, value, child) {
                  return TextFormField(
                    controller: _passwordcontroller,
                    obscureText: _obsecurePassowrd.value,
                    focusNode: passwordFocusNode,
                    decoration: InputDecoration(
                        hintText: "Enter your password",
                        prefixIcon: const Icon(Icons.lock_open_outlined),
                        suffixIcon: InkWell(
                            onTap: () {
                              _obsecurePassowrd.value =
                                  !_obsecurePassowrd.value;
                            },
                            child: _obsecurePassowrd.value
                                ? const Icon(Icons.visibility_off)
                                : const Icon(Icons.visibility))),
                  );
                }),
            SizedBox(
              height: hight * .085,
            ),
            RoundButton(
              title: "Login",
              loading: authViewMode.loading,
              onpress: () {
                dev.log("Api hit");

                if (_emailcontroller.text.isEmpty) {
                  Utils.flushBarErrorMessage("Please Enter Email", context);
                } else if (_passwordcontroller.text.isEmpty) {
                  Utils.flushBarErrorMessage("Please Enter Password", context);
                } else if (_passwordcontroller.text.length < 6) {
                  Utils.flushBarErrorMessage(
                      "Please Enter 6 digit Password", context);
                } else {
                  Map<String, String> data = {
                    'email': _emailcontroller.text.toLowerCase().trim(),
                    'password': _passwordcontroller.text.toLowerCase().trim()
                  };
                  authViewMode.loginApi(data, context);
                  dev.log("Api hit");
                }
              },
            ),
            SizedBox(
              height: hight * 0.02,
            ),
            InkWell(
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.signUp);
                },
                child: const Text("Don't have an account?  Sign Up")),
          ],
        )));
  }
}
