import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_screen.dart';

class HomeScreen extends StatelessWidget{
  HomeScreen({super.key});

  final List<Exam> exams = [
    Exam(subject: 'Дискретни Структури 1', time: DateTime(2027, 1, 20, 10,0), rooms: ['Б 2.2']),
    Exam(subject: 'Структурно програмирање', time: DateTime(2027, 1, 18, 15,0), rooms: ['Лаб. 2','Лаб. 117','Лаб. 13','Лаб. 215']),
    Exam(subject: 'Калкулус 1', time: DateTime(2026, 12, 12, 12,0), rooms: ['Б 3.2']),
    Exam(subject: 'Бази на податоци', time: DateTime(2027, 1, 12, 16,30), rooms: ['Лаб. 138','Лаб. 12']),
    Exam(subject: 'Математика 3', time: DateTime(2027, 1, 15, 16,0), rooms: ['Б 2.2','Б 1','Б 3.2','АМФ ФИНКИ Г']),
    Exam(subject: 'Бизнис и менаџмент', time: DateTime(2027, 1, 18, 18,0), rooms: ['Лаб. 117','Лаб. 13','Лаб. 138']),
    Exam(subject: 'Математика 1', time: DateTime(2026, 9, 12, 14,0), rooms: ['Б 3.2', 'Б 2.2']),
    Exam(subject: 'Веб Програмирање', time: DateTime(2027, 1, 11, 17,0), rooms: ['Лаб. 117','Лаб. 12', 'Лаб. 13']),
    Exam(subject: 'Интернет програмирање на клиентска страна', time: DateTime(2026, 12, 1, 17,0), rooms: ['Лаб. 138','Лаб. 215']),
    Exam(subject: 'Напреден веб дизајн', time: DateTime(2027, 1, 19, 13,30), rooms: ['Лаб. 12','Лаб. 3', 'Лаб. 2'])
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = List.of(exams);
    sortedExams.sort((a, b) => a.time.compareTo(b.time));

    return Scaffold(appBar: AppBar(
      title: const Text(
        'Распоред за испити - 236042',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      backgroundColor: const Color.fromARGB(255, 223, 165, 79),
      foregroundColor: Colors.black,
      centerTitle: true,
    ),
    
    body: ListView.builder(
      itemCount: sortedExams.length,
      itemBuilder: (context, index) {
        final exam = sortedExams[index];

        return ExamCard(exam: exam, onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => ExamScreen(exam: exam),),);
        },);
      },
      ),

      bottomNavigationBar: Container(
      padding: const EdgeInsets.all(16),
      color: const Color.fromARGB(255, 223, 165, 79),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Вкупен број на испити',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 5),
            Badge(
              label: Text('${exams.length}'),
              isLabelVisible: exams.isNotEmpty,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              child: const Icon(
                Icons.event_note,
                color: Colors.black,
                size: 28,
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}