import 'package:basicgoaltracker/cubit/goal_state.dart';
import 'package:basicgoaltracker/models/goalModel.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class GoalCubit extends Cubit<GoalState> {
  GoalCubit():super(GoalInitial());


  addGoal(String title,String goalDiscription){
    print(state.goalList);
    final goalModel = GoalModel(id: Uuid().v4()
    , goalTitle: title,goalDiscription:goalDiscription, isCompleted: false);
    emit(UpdateGoal([...state.goalList,goalModel]));
    print(state.goalList);

  }
  removeGoal(String id){
    final List<GoalModel> newGoalList = state.goalList.where((goal)=> goal.id != id).toList();

    emit(UpdateGoal(newGoalList));

  }
  toggleGoal(String id){
    final List<GoalModel> newGoalModel = state.goalList.map((goal){
      return goal.id == id ? goal.copyWith(isCompleted: !goal.isCompleted) : goal;
    }).toList();
    emit(UpdateGoal(newGoalModel));
  }
  updateGoal(String id,String newGoalTitle, String newGoalDisc){
    final List<GoalModel> goalList = state.goalList.map((goal){
      return goal.id == id ? goal.copyWith(goalTitle: newGoalTitle,goalDiscription: newGoalDisc): goal;
    }).toList();
        emit(UpdateGoal(goalList));

  }
}