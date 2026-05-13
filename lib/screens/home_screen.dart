import 'package:flutter/material.dart';
import '../models/subject.dart';
import '../models/grade.dart';
import '../models/grade_type.dart';
import '../widgets/subject_card.dart';
import 'subject_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Subject> _subjects = [];

  @override
  void initState() {
    super.initState();
    _subjects.addAll([
      Subject(
        id: 1,
        name: 'Mathematics',
        icon: '📘',
        grades: [
          Grade(id: 1, score: 95, type: GradeType.exam, description: 'Midterm Exam', date: DateTime(2026, 1, 12)),
          Grade(id: 2, score: 90, type: GradeType.quiz, description: 'Quiz 5', date: DateTime(2026, 1, 10)),
          Grade(id: 3, score: 92, type: GradeType.homework, description: 'Homework 7', date: DateTime(2026, 1, 8)),
          Grade(id: 4, score: 88, type: GradeType.project, description: 'Project 1', date: DateTime(2026, 1, 5)),
          Grade(id: 5, score: 96, type: GradeType.exam, description: 'Final Exam', date: DateTime(2026, 1, 20)),
        ],
      ),
      Subject(
        id: 2,
        name: 'Programming',
        icon: '💻',
        grades: [
          Grade(id: 6, score: 88, type: GradeType.project, description: 'Flutter App', date: DateTime(2026, 1, 15)),
          Grade(id: 7, score: 84, type: GradeType.exam, description: 'Midterm', date: DateTime(2026, 1, 11)),
          Grade(id: 8, score: 91, type: GradeType.homework, description: 'Homework 5', date: DateTime(2026, 1, 9)),
          Grade(id: 9, score: 79, type: GradeType.quiz, description: 'Quiz 3', date: DateTime(2026, 1, 6)),
          Grade(id: 10, score: 95, type: GradeType.project, description: 'Final Project', date: DateTime(2026, 1, 22)),
          Grade(id: 11, score: 82, type: GradeType.exam, description: 'Final Exam', date: DateTime(2026, 1, 25)),
          Grade(id: 12, score: 90, type: GradeType.homework, description: 'Homework 9', date: DateTime(2026, 1, 18)),
        ],
      ),
      Subject(
        id: 3,
        name: 'Physics',
        icon: '📗',
        grades: [
          Grade(id: 13, score: 75, type: GradeType.exam, description: 'Midterm', date: DateTime(2026, 1, 13)),
          Grade(id: 14, score: 68, type: GradeType.quiz, description: 'Quiz 2', date: DateTime(2026, 1, 7)),
          Grade(id: 15, score: 80, type: GradeType.homework, description: 'Lab Report', date: DateTime(2026, 1, 4)),
          Grade(id: 16, score: 77, type: GradeType.project, description: 'Research Paper', date: DateTime(2026, 1, 19)),
        ],
      ),
      Subject(
        id: 4,
        name: 'History',
        icon: '📜',
        grades: [
          Grade(id: 17, score: 55, type: GradeType.exam, description: 'Chapter Test', date: DateTime(2026, 1, 14)),
          Grade(id: 18, score: 62, type: GradeType.homework, description: 'Essay', date: DateTime(2026, 1, 8)),
          Grade(id: 19, score: 58, type: GradeType.quiz, description: 'Quiz 4', date: DateTime(2026, 1, 3)),
        ],
      ),
    ]);
  }

  double get _overallAverage {
    if (_subjects.isEmpty) return 0.0;
    final sum = _subjects.fold(0.0, (sum, s) => sum + s.average);
    return sum / _subjects.length;
  }

  Map<String, int> get _statistics {
    final stats = {'Excellent': 0, 'Good': 0, 'Satisfactory': 0, 'Poor': 0};
    for (final subject in _subjects) {
      for (final grade in subject.grades) {
        stats[grade.status] = (stats[grade.status] ?? 0) + 1;
      }
    }
    return stats;
  }

  int _overallStars() {
    final avg = _overallAverage;
    if (avg >= 90) return 5;
    if (avg >= 80) return 4;
    if (avg >= 70) return 3;
    if (avg >= 60) return 2;
    return 1;
  }

  String _overallStatus() {
    final avg = _overallAverage;
    if (avg >= 90) return 'Excellent';
    if (avg >= 75) return 'Good';
    if (avg >= 60) return 'Satisfactory';
    return 'Poor';
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Excellent':
        return Colors.green;
      case 'Good':
        return Colors.blue;
      case 'Satisfactory':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'Excellent':
        return Icons.star;
      case 'Good':
        return Icons.thumb_up;
      case 'Satisfactory':
        return Icons.check;
      default:
        return Icons.warning;
    }
  }

  void _showAddGradeDialog() {
    if (_subjects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No subjects available')),
      );
      return;
    }

    Subject? selectedSubject = _subjects.first;
    final scoreController = TextEditingController();
    final descController = TextEditingController();
    GradeType selectedType = GradeType.exam;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Add Grade'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButton<Subject>(
                    value: selectedSubject,
                    isExpanded: true,
                    hint: const Text('Select Subject'),
                    items: _subjects.map((s) {
                      return DropdownMenuItem(
                        value: s,
                        child: Text('${s.icon} ${s.name}'),
                      );
                    }).toList(),
                    onChanged: (value) =>
                        setDialogState(() => selectedSubject = value),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: scoreController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Grade (0-100)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButton<GradeType>(
                    value: selectedType,
                    isExpanded: true,
                    items: GradeType.values.map((t) {
                      return DropdownMenuItem(
                        value: t,
                        child: Row(children: [
                          Icon(t.icon),
                          const SizedBox(width: 8),
                          Text(t.name),
                        ]),
                      );
                    }).toList(),
                    onChanged: (value) =>
                        setDialogState(() => selectedType = value!),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: descController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  if (selectedSubject == null) return;
                  final scoreText = scoreController.text.trim();
                  final desc = descController.text.trim();
                  if (scoreText.isEmpty || desc.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please fill in all fields')),
                    );
                    return;
                  }
                  final score = double.tryParse(scoreText);
                  if (score == null || score < 0 || score > 100) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Grade must be between 0 and 100')),
                    );
                    return;
                  }
                  setState(() {
                    selectedSubject!.addGrade(Grade(
                      id: DateTime.now().millisecondsSinceEpoch,
                      score: score,
                      type: selectedType,
                      description: desc,
                      date: DateTime.now(),
                    ));
                  });
                  Navigator.pop(context);
                },
                child: const Text('Add'),
              ),
            ],
          );
        });
      },
    );
  }

  void _navigateToSubjectDetails(Subject subject) {
    Navigator.of(context)
        .push(MaterialPageRoute(
      builder: (context) => SubjectDetailsScreen(subject: subject),
    ))
        .then((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final stats = _statistics;
    final overallAvg = _overallAverage;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Grades'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.blue[50],
            child: Column(
              children: [
                const Text('Overall Average',
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
                Text(
                  overallAvg.toStringAsFixed(1),
                  style: const TextStyle(
                      fontSize: 32, fontWeight: FontWeight.bold),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < 5; i++)
                      Icon(
                        i < _overallStars() ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 20,
                      ),
                  ],
                ),
                Text(
                  _overallStatus(),
                  style: TextStyle(
                    color: _statusColor(_overallStatus()),
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // Statistics Section
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: ['Excellent', 'Good', 'Satisfactory', 'Poor']
                  .map((status) => Expanded(
                        child: Column(
                          children: [
                            Text(
                              status,
                              style: TextStyle(
                                fontSize: 11,
                                color: _statusColor(status),
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              '${stats[status] ?? 0}',
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            Icon(
                              _statusIcon(status),
                              color: _statusColor(status),
                              size: 16,
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),

          const Divider(height: 1),
          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Subjects',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          _subjects.isEmpty
              ? const Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inbox, size: 80, color: Colors.grey),
                        SizedBox(height: 16),
                        Text('No subjects yet',
                            style:
                                TextStyle(fontSize: 20, color: Colors.grey)),
                        SizedBox(height: 8),
                        Text('Tap + to add a grade',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                )
              : Expanded(
                  child: ListView.builder(
                    itemCount: _subjects.length,
                    itemBuilder: (context, index) {
                      return SubjectCard(
                        subject: _subjects[index],
                        onTap: () =>
                            _navigateToSubjectDetails(_subjects[index]),
                      );
                    },
                  ),
                ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddGradeDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}