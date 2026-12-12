String _twoDigits(int n) => n.toString().padLeft(2, '0');

String formatDate(DateTime date) {
  return '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';
}

String formatTime(DateTime date) {
  return '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';
}

String weekdayName(DateTime date) {
  const names = [
    'Понеделник',
    'Вторник',
    'Среда',
    'Четврток',
    'Петок',
    'Сабота',
    'Недела',
  ];
  return names[date.weekday - 1];
}

String formatDaysHours(Duration duration) {
  final days = duration.inDays;
  final hours = duration.inHours % 24;
  return '$days дена, $hours часа';
}
