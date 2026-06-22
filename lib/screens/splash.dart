// import 'package:brototype/main.dart';
// import 'package:brototype/screens/home.dart';
// import 'package:brototype/screens/login.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ScreenSplash extends StatefulWidget {
//   const ScreenSplash({Key? key}) : super(key: key);

//   @override
//   State<ScreenSplash> createState() => _ScreenSplashState();
// }

// class _ScreenSplashState extends State<ScreenSplash> {

//   @override
//   void initState() {
//     super.initState();
//     checkUserLogin();
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//   }

//   Future<void> gotoLogin() async {
//     await Future.delayed(const Duration(seconds: 3));

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (ctx) =>  ScreenLogin(),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Scaffold(
//       body: Center(
//         child: Text(
//           'Splash Screen',
//           style: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
//   Future<void> checkUserLogin() async {
//     // Check Login Logic
//     final _sharedPrefs = await SharedPreferences.getInstance();
//     final _userLoggedIn = _sharedPrefs.getBool(SAVE_KEY_NAME);
//     if(_userLoggedIn == null || _userLoggedIn == false){
//       // Goto Login Screen
//       gotoLogin();
//     }
//     else{
//       // Goto Home Screen
//       Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx) => const ScreenHome()));
//     }
//   }
// }