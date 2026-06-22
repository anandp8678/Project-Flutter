// import 'package:brototype/screens/login.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ScreenHome extends StatelessWidget {
//   const ScreenHome({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Home Screen'),
//         backgroundColor: Colors.green,
//         actions: [
//           IconButton(onPressed: (){
//             signOut(context);
//           }, icon: const Icon(Icons.logout))
//         ],
//       ),
//       body: Center(
//         child: SafeArea(child: Text('Welcome to Home Screen')),
//       ),
//     );
//   }
//   signOut(BuildContext ctx) async{
//     // Sign Out Logic
//       final _sharedPrefs = await SharedPreferences.getInstance();
//       await _sharedPrefs.clear();
//     Navigator.of(ctx).pushAndRemoveUntil(MaterialPageRoute(builder: (ctx1) => const ScreenLogin()), (route) => false);
//   }
// }