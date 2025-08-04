import 'package:basicgoaltracker/bloc/goal_bloc.dart';
import 'package:basicgoaltracker/bloc/goal_event.dart';
import 'package:basicgoaltracker/bloc/goal_state.dart';
import 'package:basicgoaltracker/models/goalModel.dart';
import 'package:basicgoaltracker/widgets/customTextField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ==> Cubit
/*
import 'package:basicgoaltracker/cubit/goal_cubit.dart';
import 'package:basicgoaltracker/cubit/goal_state.dart';
*/
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _goalTitleController = TextEditingController();
  final TextEditingController _goalDiscController = TextEditingController();

  Color _currentColor = Colors.amber.shade100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _currentColor,
      appBar: AppBar(
        backgroundColor: _currentColor,
        title: const Text(
          'GOAL TRACKER',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                'Track your goals easily. Add new goals, check them off when done, or edit them anytime!',
                style: TextStyle(fontSize: 16, color: Colors.black87),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),

            // Add Goal Card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create a New Goal',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Goal Title Field
                    CustomTextField(
                      goalController: _goalTitleController,
                      title: "Goal Title",
                      prefixIcon: Icons.flag_outlined,
                    ),
                    const SizedBox(height: 12),

                    // Goal Description Field
                    CustomTextField(
                      goalController: _goalDiscController,
                      title: "Goal Description",
                      prefixIcon: Icons.description_outlined,
                    ),

                    const SizedBox(height: 16),

                    // Add Goal Button
                    _buildAddGoalButton(),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Your Goals',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),

            // Goals List
            _buildGoalsState(),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context, GoalModel goal) {
    final titleController = TextEditingController(text: goal.goalTitle);
    final descController = TextEditingController(text: goal.goalDiscription);

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text(
              'Edit Goal',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Goal Title',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      hintText: 'Enter goal title',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Goal Description',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: descController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Enter goal description',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,

            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  if (titleController.text.trim().isNotEmpty) {
                    // ==> Cubit
                    /*  context.read<GoalCubit>().updateGoal(
                    goal.id,
                    titleController.text.trim(),
                    descController.text.trim(),
                  );
                  */

                    // ==> Bloc
                    context.read<GoalBloc>().add(
                      UpdateGoalEvent(
                        goal.id,
                        titleController.text.trim(),
                        descController.text.trim(),
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text('Save'),
              ),
            ],
          ),
    );
  }

  void _confirmDelete(BuildContext context, String goalId) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete Goal'),
            content: const Text('Are you sure you want to delete this goal?'),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red.shade700,
                ),
                onPressed: () {
                  // ==> Cubit
                  // context.read<GoalCubit>().removeGoal(goalId);
                  Navigator.pop(context);
                  // ==> Bloc
                  context.read<GoalBloc>().add(RemoveGoalEvent(goalId));
                },
                child: const Text('Delete'),
              ),
            ],
          ),
    );
  }

  Widget _buildAddGoalButton() {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        icon: const Icon(Icons.add),
        onPressed: () {
          if (_goalTitleController.text.trim().isEmpty) return;
          // ==> Cubit
          /*     context.read<GoalCubit>().addGoal(
                     _goalController.text.trim(),
                    _goalDiscController.text.trim(),
                  );
*/

          // ==> Bloc
          context.read<GoalBloc>().add(
            AddGoalEvent(
              _goalTitleController.text.trim(),
              _goalDiscController.text.trim(),
            ),
          );
          _goalTitleController.clear();
          _goalDiscController.clear();
        },
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        label: const Text(
          'Add Goal',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildGoalsState() {
    return Expanded(
      // GoalCubit ==> to use cubit
      child: BlocBuilder<GoalBloc, GoalState>(
        builder: (context, state) {
          if (state.goalList.isEmpty) {
            return Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.assignment_outlined,
                      size: 64,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No goals yet',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add your first goal above',
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            itemCount: state.goalList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final goal = state.goalList[index];
              return Dismissible(
                key: Key(goal.id),
                background: Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: Icon(Icons.delete_forever, color: Colors.red.shade400),
                ),
                onDismissed: (direction) {
                  // ==>  cubit
                  // context.read<GoalCubit>().removeGoal(goal.id);
                  context.read<GoalBloc>().add(RemoveGoalEvent(goal.id));
                },
                child: Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 4,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Checkbox
                        Checkbox(
                          value: goal.isCompleted,
                          onChanged: (value) {
                            // ==> Cubit
                            // context.read<GoalCubit>().toggleGoal(goal.id);

                            // ==> Bloc
                            context.read<GoalBloc>().add(
                              ToggleGoalEvent(goal.id),
                            );
                          },

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),

                        // Title + Description
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                goal.goalTitle,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  decoration:
                                      goal.isCompleted
                                          ? TextDecoration.lineThrough
                                          : TextDecoration.none,
                                  color:
                                      goal.isCompleted
                                          ? Colors.grey.shade600
                                          : Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                goal.goalDiscription,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  color:
                                      goal.isCompleted
                                          ? Colors.grey.shade400
                                          : Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Actions (Edit + Delete)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Tooltip(
                              message: 'Edit goal',
                              child: Material(
                                color: Colors.transparent,
                                child: Ink(
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(100),
                                    onTap: () => _showEditDialog(context, goal),
                                    child: const Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Icon(
                                        Icons.edit_rounded,
                                        size: 22,
                                        color: Color(0xFF1E88E5), // blue[600]
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Tooltip(
                              message: 'Delete goal',
                              child: Material(
                                color: Colors.transparent,
                                child: Ink(
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(100),
                                    onTap:
                                        () => _confirmDelete(context, goal.id),
                                    child: const Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Icon(
                                        Icons.delete_rounded,
                                        size: 22,
                                        color: Color(0xFFE53935), // red[600]
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
