/// One student: ID, name, age and major.
class Student {
  final int? id;
  final String firstName;
  final String lastName;
  final int age;
  final String major;

  const Student({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.major,
  });

  factory Student.fromMap(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as int?,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      age: json['age'] as int,
      major: json['major'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'age': age,
      'major': major,
    };
  }
}
