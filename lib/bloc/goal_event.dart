sealed class GoalEvent {}

class AddGoalEvent extends GoalEvent {
  final String goalTitle;
  final String goalDiscription;
  AddGoalEvent(this.goalTitle, this.goalDiscription);
}

class RemoveGoalEvent extends GoalEvent {
  final String id;
  RemoveGoalEvent(this.id);
}

class ToggleGoalEvent extends GoalEvent {
  final String id;
  ToggleGoalEvent(this.id);
}

class UpdateGoalEvent extends GoalEvent {
  final String id;
  final String newGoalTitle;
  final String newGoalDisc;

  UpdateGoalEvent(this.id, this.newGoalTitle, this.newGoalDisc);
}
