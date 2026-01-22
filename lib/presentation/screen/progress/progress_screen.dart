import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProgressScreen extends StatelessWidget {
  static const String name = 'progress_screen';
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress Indication'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: const ProgressView(),
    );
  }
}

class ProgressView extends StatelessWidget {
  const ProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        spacing: 30,
        children: [
          Text('Circular progress indication'),
          CircularProgressIndicator(strokeWidth: 2),
          Text('Circular y linear controlado'),
          _ControllerProgressIndication(),
        ],
      ),
    );
  }
}

class _ControllerProgressIndication extends StatelessWidget {
  const _ControllerProgressIndication();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Stream.periodic(const Duration(milliseconds: 100), (v) {
        return (v * 2) / 100;
      }).takeWhile((v) => v < 100),
      builder: (context, asyncSnapshot) {
        final progressValue = asyncSnapshot.data ?? 0;
        return Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                CircularProgressIndicator(
                  value: progressValue,
                  strokeWidth: 2,
                  backgroundColor: Colors.white12,
                ),
                Expanded(child: LinearProgressIndicator(value: progressValue)),
              ],
            ),
          ),
        );
      },
    );
  }
}
