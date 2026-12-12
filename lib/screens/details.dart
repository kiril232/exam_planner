import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_utils.dart';
import '../widgets/info_row.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final isPast = exam.isPast;
    final mainColor = isPast ? Colors.grey.shade700 : Colors.blue.shade800;

    final Duration difference = exam.dateTime.difference(DateTime.now());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Детали за испит'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subjectName,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: mainColor,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Информации',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Divider(),
                    InfoRow(
                      icon: Icons.calendar_today,
                      text:
                          'Датум: ${formatDate(exam.dateTime)}(${weekdayName(exam.dateTime)})',
                    ),
                    InfoRow(
                      icon: Icons.access_time,
                      text: 'Време: ${formatTime(exam.dateTime)}',
                    ),
                    InfoRow(
                      icon: Icons.meeting_room,
                      text: 'Простории: ${exam.rooms.join(', ')}',
                    ),
                    InfoRow(
                      icon: isPast ? Icons.check_circle : Icons.schedule,
                      text: isPast ? 'Статус: Поминат' : 'Статус: Претстои',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isPast ? Colors.grey.shade300 : Colors.green.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Icon(
                    isPast ? Icons.history : Icons.hourglass_bottom,
                    size: 40,
                    color: mainColor,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isPast ? 'Испитот помина пред:' : 'Преостанува време:',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatDaysHours(difference.abs()),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: mainColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
