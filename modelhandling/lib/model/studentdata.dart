import 'package:modelhandling/model/studentmodel.dart';

class StudentService {
  Future<List<Student>> fetchStudents() async {
    await Future.delayed(const Duration(seconds: 2));

    final rawData = [
      {'id': '2', 'name': 'Jake Amiel', 'age': 18, 'gpa': 1.5},
      {'id': '3', 'name': 'Elkaye', 'age': 23, 'gpa': 1.6},
      {'id': '4', 'name': 'Cyrelle Vesh', 'age': 19, 'gpa': 1.7},
      {'id': '5', 'name': 'Harold', 'age': 22, 'gpa': 1.8},
    ];

    return rawData.map((data) => Student.fromMap(data)).toList();
  }
}