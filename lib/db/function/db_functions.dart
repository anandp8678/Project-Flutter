import 'package:brototype/db/model/data_model.dart';
import 'package:flutter/material.dart';

ValueNotifier<List<StudentModel>> studentListNotifier =ValueNotifier([]);

void addStudent(StudentModel value){
   studentListNotifier.value.add(value);
   studentListNotifier.notifyListeners();
}