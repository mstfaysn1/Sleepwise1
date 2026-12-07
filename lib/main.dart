import 'package:flutter/material.dart';

void main() => runApp(const SleepWise());

class SleepWise extends StatelessWidget {
  const SleepWise({super.key});

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFFB587EB);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SleepWise',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF151126),
        colorScheme: const ColorScheme.dark(
          primary: purple,
          surface: Color(0xFF29213F),
        ),
      ),
      home: const SleepPage(),
    );
  }
}

class SleepPage extends StatefulWidget {
  const SleepPage({super.key});

  @override
  State<SleepPage> createState() => _SleepPageState();
}

class _SleepPageState extends State<SleepPage> {
  bool wakeMode = true;
  TimeOfDay selectedTime = const TimeOfDay(hour: 7, minute: 0);
  List<TimeOfDay> results = [];

  final List<int> cycles = [6, 5, 4];
  static const Color purple = Color(0xFFB587EB);
  static const Color panel = Color(0xFF29213F);

  String formatTime(TimeOfDay time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour < 12 ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  TextStyle bold(double size) =>
      TextStyle(fontSize: size, fontWeight: FontWeight.bold);

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (time != null && mounted) {
      setState(() {
        selectedTime = time;
        results = [];
      });
    }
  }

  void changeMode(bool value) {
    setState(() {
      wakeMode = value;
      selectedTime = TimeOfDay(hour: value ? 7 : 22, minute: 0);
      results = [];
    });
  }

  DateTime _nextOccurrenceOfSelectedTime() {
    final now = DateTime.now();
    var target = DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    // Treat the selected time as the next upcoming occurrence.
    if (!target.isAfter(now)) {
      target = target.add(const Duration(days: 1));
    }
    return target;
  }

  void calculate() {
    final target = _nextOccurrenceOfSelectedTime();

    setState(() {
      results = cycles.map((count) {
        // 90-minute cycle estimate + 15 minutes to fall asleep.
        final duration = Duration(minutes: count * 90 + 15);
        final result = wakeMode
            ? target.subtract(duration)
            : target.add(duration);

        return TimeOfDay.fromDateTime(result);
      }).toList();
    });
  }

  Widget modeButton(String label, IconData icon, bool value) {
    final active = wakeMode == value;

    return Expanded(
      child: TextButton.icon(
        onPressed: () => changeMode(value),
        icon: Icon(icon, size: 19),
        label: Text(label, style: bold(14)),
        style: TextButton.styleFrom(
          backgroundColor: active ? purple : panel,
          foregroundColor: active ? const Color(0xFF151126) : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        ),
      ),
    );
  }

  Widget resultCard(int index) {
    final count = cycles[index];
    final cycleHours = (count * 1.5).toString().replaceAll('.0', '');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            wakeMode ? Icons.bed : Icons.wb_sunny_outlined,
            color: purple,
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(formatTime(results[index]), style: bold(23)),
          ),
          Container(width: 1, height: 38, color: Colors.white24),
          const SizedBox(width: 14),
          Column(
            children: [
              Text('$count cycles', style: bold(17)),
              Text(
                '($cycleHours hours)',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.nights_stay_rounded, color: purple, size: 72),
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      text: 'Sleep',
                      children: [
                        TextSpan(
                          text: 'Wise',
                          style: const TextStyle(color: purple),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: bold(40),
                  ),
                  const Text(
                    'Plan your perfect bedtime',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 17, color: Colors.white70),
                  ),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: panel,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Row(
                      children: [
                        modeButton(
                          'Wake-up time',
                          Icons.wb_sunny_outlined,
                          true,
                        ),
                        modeButton('Bedtime', Icons.bed, false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    wakeMode
                        ? 'I want to wake up at'
                        : 'I want to go to bed at',
                    textAlign: TextAlign.center,
                    style: bold(21),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton(
                    onPressed: pickTime,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: panel,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      side: const BorderSide(color: Color(0xFF51436D)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(formatTime(selectedTime), style: bold(30)),
                        const SizedBox(width: 14),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: calculate,
                    icon: const Icon(Icons.calculate_outlined),
                    label: Text('Calculate', style: bold(22)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA675DB),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(17),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    wakeMode
                        ? 'Suggested bedtimes'
                        : 'Suggested wake-up times',
                    style: bold(23),
                  ),
                  const SizedBox(height: 14),
                  if (results.isEmpty)
                    const Text(
                      'Select a time and press Calculate.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  for (int i = 0; i < results.length; i++) resultCard(i),
                  const SizedBox(height: 8),
                  const Text(
                    'Estimates based on 90-minute cycles and 15 minutes to fall asleep. Actual sleep cycles vary. Adults generally need 7–9 hours.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
