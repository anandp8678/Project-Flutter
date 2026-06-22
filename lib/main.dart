// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return  MaterialApp(
//       theme: ThemeData(
//         primaryColor: Colors.blue,
//       ),
//       home:  HomeScreen(),
//     );
//   }
// }


// class HomeScreen extends StatelessWidget {
//    HomeScreen({Key? key}) : super(key: key);

//   final _textController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 96, 226, 233),
//       appBar: AppBar(
//         title: const Text('Brototype'),
//       ),
//       body: SafeArea(
//         child: ListView.separated(
//           itemBuilder: (ctx, index) {
//             return ListTile(
//               title: Text("PERSON ${index + 1}"),
//               subtitle: Text("Message from person ${index + 1}"),
//               leading: CircleAvatar(
//                 radius: 30,
//                 backgroundColor: const Color.fromARGB(255, 192, 55, 243),
//               ),
//               trailing:Text("10:00 AM")
//             );
//           },
//           separatorBuilder: (ctx, index)
//           {
//             return Divider();
//           },
//           itemCount: 30,
//         ),
//       ),
//     );
//   }
// }

// import 'screens/screen_one.dart';

// Splash Screen -> Login Screen -> Home Screen

// import 'screens/splash.dart';
// import 'package:flutter/material.dart';

// const SAVE_KEY_NAME = 'UserLoggedIn';

// void main() {
//   runApp(const myApp());
// }

// class myApp extends StatelessWidget {
//   const myApp({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
    
//     return MaterialApp(
//       theme: ThemeData(
//         primaryColor: Colors.blue,
//       ),
//       home: ScreenSplash(),
//       // routes: {
//       //   'screen_1': (ctx) => ScreenOne(),
//       //   'screen_2': (ctx) => ScreenTwo(),
//       // }
//     );
//   }
// } 



import 'package:brototype/screen_home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const myApp());
}

class myApp extends StatelessWidget {
  const myApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Colors.blue,
      ),
      home: ScreenHome(),
    );
  }
} 