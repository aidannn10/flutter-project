import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_basics/boredapi/activity_model.dart';
import 'package:riverpod_basics/boredapi/bored_provider.dart';
class ActivityPage extends ConsumerWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final AsyncValue<ActivityModel> activity = ref.watch(activityProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            ref.invalidate(activityProvider);
          },
        child: const Icon(Icons.navigate_next),
      ),
      appBar: AppBar(title: const Text('Activity Log'),),
      body:Center(
        child: switch(activity){
          AsyncData(:final value)=> Text('Activity: ${value.activity}',style: const TextStyle(fontSize: 20.0),),
          AsyncError() =>const Text('Failed to load data'),
        _=> const CircularProgressIndicator(),
        },
      ),
    );
  }
}

