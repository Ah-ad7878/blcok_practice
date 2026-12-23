//Counter BloC ma hum apni app ka bussines logic define karta ha

import 'package:blcok_practice/Bloc/counter_events.dart';
import 'package:blcok_practice/Bloc/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvents, CounterState> {
  CounterBloc() : super(CounterState(counter: 0)) {
    on<IncrementEvents>((event, emit) {
      emit(CounterState(counter: state.counter + 1));
    });

    on<DecrementEvents>((event, emit) {
      emit(CounterState(counter: state.counter - 1));
    });

    on<ResetEvents>((event, emit) {
      emit(CounterState(counter: 0));
    });
  }
}
