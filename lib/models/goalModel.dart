import 'package:equatable/equatable.dart';

class GoalModel extends Equatable {
  final String id;
  final String goalTitle;
  final String goalDiscription;
  final bool isCompleted;
  const GoalModel({
    required this.id,
    required this.goalTitle,
    required this.goalDiscription,
    required this.isCompleted,
    
  });

  GoalModel copyWith({String? id, String? goalTitle, bool? isCompleted , String? goalDiscription}) {
    return GoalModel(
      id: id ?? this.id,
      goalTitle: goalTitle ?? this.goalTitle,
      goalDiscription: goalDiscription ?? this.goalDiscription,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
  @override
  List<Object?> get props => [id, goalTitle,goalDiscription, isCompleted];

}
