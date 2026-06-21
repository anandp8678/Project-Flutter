// import 'package:brototype/screen_two.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ScreenOne extends StatelessWidget {
//   ScreenOne({Key? key}) : super(key: key);

//   final _textController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     getSavedData(context);
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _textController,
//               ),
//               ElevatedButton(
//                 onPressed:(){
//                   saveDataToStorage();
//                 },
//                 child: Text('Save Value')
//               )
          
//             ]),
//         )
        
//       )
//     );
//   }

//   Future<void> saveDataToStorage() async{
//     print(_textController.text);

//     // shared prefrences
//     final sharedPref = await SharedPreferences.getInstance();

//     await sharedPref.setString('saved_value', _textController.text);

//   }
//   Future<void> getSavedData(BuildContext context) async {
//   final sharedPref = await SharedPreferences.getInstance();
//   final savedValue = await sharedPref.getString('saved_value');
//   if(savedValue != null){
//     Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => ScreenTwo()));
//   }
// }
// } 