import 'package:flutter/material.dart';
import 'package:to_do_list/widgets/profile_header.dart';
import 'package:to_do_list/widgets/task_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: const [
          SizedBox(height: 40),
          ProfileHeader(),
          SizedBox(height: 40),
          Expanded(child: TaskSection()), // <-- THIS FIXES THE BOTTOM GAP
        ],
      ),
    );
  }
}
