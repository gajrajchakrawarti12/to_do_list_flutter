import 'package:flutter/material.dart';
import 'package:to_do_list/providers/task_provider.dart';
import 'package:provider/provider.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>().tasks;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            
            _InfoNumber(title: "tasks", value: tasks.length.toString()),
            const _ProfileImage(),
            _InfoNumber(
              title: "progress",
              value:
                  tasks.length > 0 ? (tasks.where((task) => task.isCompleted).length /
                          tasks.length *
                          100)
                      .toStringAsFixed(0) +
                  '%'
                  : '0%',
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Gajraj Chakrawarti',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const Text('Flutter Developer', style: TextStyle(fontSize: 14)),
      ],
    );
  }
}

class _ProfileImage extends StatelessWidget {
  const _ProfileImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      margin: const EdgeInsets.only(left: 8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        image: const DecorationImage(
          image: AssetImage('assets/images/myImage.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _InfoNumber extends StatelessWidget {
  final String value;
  final String title;

  const _InfoNumber({required this.value, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
