import 'package:flutter/material.dart';

class ScreenLogin extends StatefulWidget {
  const ScreenLogin({Key? key}) : super(key: key);

  @override
  State<ScreenLogin> createState() => _ScreenLoginState();
}

class _ScreenLoginState extends State<ScreenLogin> {
  late final TextEditingController _usernameController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(height: 60),
            TextFormField(
              controller: _usernameController,
              decoration: const InputDecoration(
                hintText: 'Username',
                border: OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 15,),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15,),
            ElevatedButton.icon(onPressed: (){
              checkLogin(context);
            },
            icon: const Icon(Icons.login),
            label: const Text('Login'))
          ],
        ),
      )
    );
  }

  void checkLogin(BuildContext ctx)
  {
    final _username = _usernameController.text;
    final _password = _passwordController.text;
    if(_username==_password){
      // Goto Home Screen
    }
    else{
      // Show Error
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(content: Text('Invalid Credentials'))
      );
    }
  }
}