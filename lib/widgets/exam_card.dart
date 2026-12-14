import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget{
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  String formatDate(DateTime date){
    return '${date.day.toString().padLeft(2, '0')}.''${date.month.toString().padLeft(2, '0')}.''${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final bool examIsOver = exam.time.isBefore(DateTime.now());

    return Card(color: examIsOver ? Colors.redAccent.shade100 : Colors.lightGreen, 
    elevation: 3, 
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6,),
    child: ListTile(contentPadding: const EdgeInsets.all(12),
    leading: CircleAvatar(backgroundColor: examIsOver ? Colors.red : Colors.green,
    child: Icon(examIsOver ? Icons.alarm_off : Icons.alarm_on, color: Colors.white,),),
    title: Text(exam.subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.calendar_month, size: 16),
            const SizedBox(width: 6),
            Text(formatDate(exam.time),),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.access_time, size: 16),
            const SizedBox(width: 6),
            Text('${exam.time.hour.toString().padLeft(2, '0')}:''${exam.time.minute.toString().padLeft(2, '0')}',),
          ],
        ),
      ],
    ),
    trailing: const Icon(Icons.arrow_forward_ios, size: 32),
    onTap: onTap,
    ),
    );
  }
}