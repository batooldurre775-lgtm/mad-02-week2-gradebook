import 'package:dart_exercises/grade_book.dart';
import 'package:test/test.dart';

void main() {
  test('Grade.forAverage maps an average to a grade', () {
    expect(Grade.forAverage(85), Grade.a);
    expect(Grade.forAverage(84.9), Grade.b);
    expect(Grade.forAverage(70), Grade.b);
    expect(Grade.forAverage(55), Grade.c);
    expect(Grade.forAverage(40), Grade.d);
    expect(Grade.forAverage(39.9), Grade.f);
    expect(Grade.forAverage(0), Grade.f);
  });

  test('addMark keeps marks from 0 to 100 and refuses others', () {
    var student = Student('Ali');
    expect(student.addMark(78), isTrue);
    expect(student.addMark(101), isFalse);
    expect(student.addMark(-1), isFalse);
    expect(student.marks, [78]);
  });

  test('average is null for a student with no marks', () {
    expect(Student('Ali').average, isNull);
  });

  test('average calculates correctly', () {
    var s = Student('Ali');
    s.addMark(80);
    s.addMark(90);
    expect(s.average, 85);
  });

  test('grade uses forAverage', () {
    var s = Student('Ali');
    s.addMark(85);
    expect(s.grade, Grade.a);
  });
}