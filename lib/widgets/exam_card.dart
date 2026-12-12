import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_utils.dart';
import 'info_row.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  const ExamCard({super.key, required this.exam});
  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final mainColor = isPast ? Colors.grey.shade700 : Colors.blue.shade800;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/details', arguments: exam);
      },
      child: Card(
        color: isPast ? Colors.grey.shade200 : Colors.blue.shade50,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: isPast ? Colors.grey.shade400 : Colors.blue.shade300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),
                  ),
                  Chip(
                    label: Text(isPast ? 'Поминат' : 'Претстои'),
                    backgroundColor: isPast
                        ? Colors.grey.shade300
                        : Colors.green.shade100,
                  ),
                ],
              ),
              const Divider(),
              InfoRow(
                icon: Icons.calendar_today,
                text: formatDate(exam.dateTime),
                color: mainColor,
              ),
              InfoRow(
                icon: Icons.access_time,
                text: formatTime(exam.dateTime),
                color: mainColor,
              ),
              InfoRow(
                icon: Icons.meeting_room,
                text: exam.rooms.join(', '),
                color: mainColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
