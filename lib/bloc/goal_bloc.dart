import 'package:basicgoaltracker/bloc/goal_event.dart';
import 'package:basicgoaltracker/bloc/goal_state.dart';
import 'package:basicgoaltracker/models/goalModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class GoalBloc extends Bloc<GoalEvent,GoalState> {
  GoalBloc():super(GoalInitial()){
    on<AddGoalEvent>((event,emit){
      _addGoal(event,emit);
    });
       on<RemoveGoalEvent>((event,emit){
      _removeGoal(event,emit);
    });
        on<ToggleGoalEvent>((event,emit){
      _toggleGoal(event,emit);
    });
         on<UpdateGoalEvent>((event,emit){
      _updateGoal(event,emit);
    });
  }
  
  void _addGoal(AddGoalEvent event,emit) {

  final goalModel = GoalModel(id: Uuid().v4(), goalTitle: event.goalTitle, goalDiscription: event.goalDiscription, isCompleted: false);
      emit(UpdateGoal([...state.goalList,goalModel]));
  }
  void _removeGoal(RemoveGoalEvent event,emit) {
    final List<GoalModel> newGoalList = state.goalList.where((goal)=> goal.id != event.id).toList();

    emit(UpdateGoal(newGoalList));
  }
  
  void _toggleGoal(ToggleGoalEvent event, Emitter<GoalState> emit) {
        final List<GoalModel> newGoalModel = state.goalList.map((goal){
      return goal.id == event.id ? goal.copyWith(isCompleted: !goal.isCompleted) : goal;
    }).toList();
    emit(UpdateGoal(newGoalModel));
  }
  
  void _updateGoal(UpdateGoalEvent event, Emitter<GoalState> emit) {
     final List<GoalModel> goalList = state.goalList.map((goal){
      return goal.id == event.id ? goal.copyWith(goalTitle: event.newGoalTitle,goalDiscription: event.newGoalDisc): goal;
    }).toList();
        emit(UpdateGoal(goalList));
  }

}