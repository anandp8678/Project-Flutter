import 'package:brototype/db/function/db_functions.dart';
import 'package:brototype/db/model/data_model.dart';
import 'package:flutter/material.dart';

class AddStudentWidget extends StatelessWidget {
  AddStudentWidget({Key? key}) : super(key: key);

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(height: 60),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                hintText: 'Name',
                border: OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 15,),
            TextFormField(
              controller: _ageController,
              decoration: const InputDecoration(
                hintText: 'Age',
                border: OutlineInputBorder()
              ),
            ),
            const SizedBox(height: 15,),
            const SizedBox(height: 15,),
            ElevatedButton.icon(onPressed: (){
              onAddStudentBottonClicked(context);
            },
            icon: const Icon(Icons.add),
            label: const Text('Add Student'))
          ],
        ),
      );
    
  }

  Future<void> onAddStudentBottonClicked(BuildContext context) async {
    final _name = _nameController.text.trim();
    final _age = _ageController.text.trim();

    if(_name.isEmpty || _age.isEmpty)
    {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please fill all the fields")));
      return;
    }

    //print('$_name $_age');

    final _student = StudentModel(name: _name,age: _age);
    addStudent(_student);
  }
}