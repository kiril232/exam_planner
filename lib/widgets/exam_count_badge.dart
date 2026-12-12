import 'package:material_ui/material_ui.dart';

class ExamCountBadge extends StatelessWidget {
  final int count;
  const ExamCountBadge({super.key, required this.count});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.blue.shade700,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Badge.count(
                    count: count,
                    backgroundColor: Colors.red,
                    child: const Icon(Icons.event_note, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Вкупно испити: $count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
