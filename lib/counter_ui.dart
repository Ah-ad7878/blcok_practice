import 'package:blcok_practice/Bloc/counter_bloc.dart';
import 'package:blcok_practice/Bloc/counter_events.dart';
import 'package:blcok_practice/Bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CounterUi extends StatelessWidget {
  const CounterUi({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.read<CounterBloc>();
    return Scaffold(
      appBar: AppBar(title: const Text("BLoC Counter App"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                return Text(
                  '${state.counter}',
                  style: TextStyle(fontSize: 50, fontWeight: .bold),
                );
              },
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    counter.add(IncrementEvents());
                  },
                  child: Text('Increment +'),
                ),

                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    counter.add(DecrementEvents());
                  },
                  child: Text('Decrement -'),
                ),

                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    counter.add(ResetEvents());
                  },
                  child: Text('Reset Board'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
