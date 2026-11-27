enum Grade {
  a(85),
  b(70),
  c(55),
  d(40),
  f(0);

  const Grade(this.minAverage);
  final double minAverage;

  // TODO 3 — Grade ka faisla karna
  static Grade forAverage(double average) {
    for (var grade in Grade.values) {
      if (grade.minAverage <= average) {
        return grade;
      }
    }
    return Grade.f;
  }
}

class Student {
  Student(this.name);
  final String name;
  final List<int> _marks = [];

  List<int> get marks => List.unmodifiable(_marks);
  List<int> get grades => List.unmodifiable(_marks);

  bool addMark(int mark) {
    if (mark < 0 || mark > 100) return false;
    _marks.add(mark);
    return true;
  }

  bool addGrade(int grade) => addMark(grade);

  // TODO 4 — Average nikalna
  double? get average {
    if (_marks.isEmpty) {
      return null;
    }
    var total = _marks.reduce((a, b) => a + b);
    return total / _marks.length;
  }

  Grade? get grade {
    final avg = average;
    if (avg == null) return null;
    return Grade.forAverage(avg);
  }
}

class GradeBook {
  final Map<String, Student> _students = {};

  List<Student> get students => _students.values.toList();

  bool addStudent(String name) {
    if (_students.containsKey(name)) return false;
    _students[name] = Student(name);
    return true;
  }

  bool addMark(String name, int mark) {
    final s = _students[name];
    if (s == null) return false;
    return s.addMark(mark);
  }

  bool addGrade(String name, int grade) => addMark(name, grade);

  // TODO 5 — Naam se student dhoondhna
  Student? find(String name) {
    return _students[name];
  }

  Student? getStudent(String name) => _students[name];

  // TODO 6 — Sab se achay marks wala student
  Student? get topStudent {
    Student? top;
    for (var student in _students.values) {
      var currentAverage = student.average;
      if (currentAverage == null) {
        continue;
      }
      if (top == null || currentAverage > top.average!) {
        top = student;
      }
    }
    return top;
  }

  String report() {
    var lines = <String>[];
    for (var s in _students.values) {
      final avg = s.average;
      if (avg == null) {
        lines.add('${s.name}: no marks yet');
      } else {
        final g = Grade.forAverage(avg);
        lines.add('${s.name}: ${avg.toStringAsFixed(1)} (${g.name.toUpperCase()})');
      }
    }
    final top = topStudent;
    if (top != null) {
      lines.add('Top student: ${top.name}');
    }
    return lines.join('\n');
  }
}