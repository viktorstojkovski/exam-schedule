import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamScreen extends StatelessWidget{
  final Exam exam;

  const ExamScreen({
    super.key,
    required this.exam,
  });

  String getRemainingTime(){
    final now = DateTime.now();
    final diff = exam.time.difference(now);

    if(diff.isNegative){
      final over = now.difference(exam.time);
      return 'Испитот е поминат пред ''${over.inDays} дена, ''${over.inHours % 24} часа';
    }

    final days = diff.inDays;
    final hours = diff.inHours % 24;

    return '$days дена, $hours часа';
  }

  bool isItOver(){
    final now = DateTime.now();
    final diff = exam.time.difference(now);

    if(diff.isNegative){
      return true;
    }
    return false;
  }

  String formatDate(DateTime date){
    return '${date.day.toString().padLeft(2, '0')}.''${date.month.toString().padLeft(2, '0')}.''${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Детали за испит'),
        backgroundColor: isItOver() ?  Colors.red : const Color.fromARGB(255, 223, 165, 79),
        foregroundColor:isItOver() ?  Colors.white : Colors.black,
        centerTitle: true,
      ),

      body: Padding(padding: const EdgeInsets.all(20),
      
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Icon(Icons.school,
          size: 100,
          color: isItOver() ?  Colors.red : const Color.fromARGB(255, 223, 165, 79),),),

          const SizedBox(height: 15),

          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isItOver() ? Colors.red : const Color.fromARGB(255, 223, 165, 79),
                borderRadius: BorderRadius.circular(16)
              ),
              child: Text(exam.subject,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isItOver() ? Colors.white : Colors.black),)
            ),
          ),

          const SizedBox(height: 20),

          const Divider(),


          ListTile(
            leading: Icon(
              Icons.calendar_month,
              color: isItOver() ? Colors.red : const Color.fromARGB(255, 223, 165, 79),
            ),
            title: const Text('Ден на испит'),
            subtitle: Text(formatDate(exam.time),),
          ),
          
          ListTile(
            leading: Icon(
              Icons.access_time,
              color: isItOver() ? Colors.red : const Color.fromARGB(255, 223, 165, 79),
            ),
            title: const Text('Време на испит'),
            subtitle: Text('${exam.time.hour.toString().padLeft(2, '0')}:''${exam.time.minute.toString().padLeft(2, '0')}'),
          ),

          ListTile(
            leading: Icon(
              Icons.location_on,
              color: isItOver() ? Colors.red : const Color.fromARGB(255, 223, 165, 79),
            ),
            title: const Text('Простории'),
            subtitle: Text(exam.rooms.join(', ')),
          ),

          const Divider(),

          const SizedBox(height: 20),

          Card(
            color: isItOver() ? Colors.red : const Color.fromARGB(255, 223, 165, 79),
            child: Padding(padding: const EdgeInsets.all(20),
            child: Row(
              children: [Icon(isItOver() ? Icons.hourglass_disabled : Icons.hourglass_top, color: isItOver() ? Colors.white : Colors.black,size: 35,),
              const SizedBox(width: 15),
              
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Останато време',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isItOver() ? Colors.white : Colors.black),),
                  const SizedBox(height: 8),
                  Text(getRemainingTime(),style: TextStyle(fontSize: 17, color: isItOver() ? Colors.white : Colors.black),),
                ],
              ),),
              ],
            ),),
          ),

        ],
      ),),
    );
  }

}