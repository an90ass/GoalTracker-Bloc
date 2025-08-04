import 'package:basicgoaltracker/models/goalModel.dart';
import 'package:equatable/equatable.dart';

sealed class GoalState extends Equatable {
final List<GoalModel> goalList;
const GoalState(this.goalList);
 @override
  List<Object?> get props => [goalList];
}
final class  GoalInitial extends GoalState{
  GoalInitial():super([]);

}
final class UpdateGoal extends GoalState{
  UpdateGoal(super.goalList);

}