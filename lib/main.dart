import 'package:flutter/material.dart';
// import 'package:mvvm_flutter/res/color.dart';
import 'package:mvvm_flutter/utilis/routes/routes.dart';
import 'package:mvvm_flutter/utilis/routes/routes_name.dart';
import 'package:mvvm_flutter/view_model/auth_view_model.dart';
import 'package:mvvm_flutter/view_model/user_view_model.dart';
import 'package:provider/provider.dart';
// import 'package:mvvm_flutter/view/login_view.dart';
// import 'package:mvvm_flutter/view/home_screen.dart';
// import 'package:mvvm_flutter/view/login_view.dart';
// import 'package:mvvm_flutter/view/login_screen.dart';

void main() {
  runApp(const myApp());
}

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => AuthViewModel(),
        ),
        ChangeNotifierProvider(
          create: (context) => UserViewModel(),
        )
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          appBarTheme: AppBarTheme(color: Colors.blue),
        ),
        // home: LoginView(),
        initialRoute: RoutesName.splash,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}
