import 'dart:io';
import 'package:flutter/material.dart';
import 'package:todo_app/models/task.dart';
import 'package:todo_app/theme/app_theme.dart';
import 'package:intl/intl.dart';

class TaskItem extends StatefulWidget {
  final Task task;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskItem({
    super.key,
    required this.task,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Color _getPriorityColor() {
    switch (widget.task.priority) {
      case 2:
        return AppTheme.red;
      case 1:
        return AppTheme.orange;
      default:
        return AppTheme.systemGray3;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCompleted = widget.task.isCompleted;
    final priorityColor = _getPriorityColor();

    return Dismissible(
      key: Key(widget.task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme.red,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white, size: 28),
      ),
      onDismissed: (_) => widget.onDelete(),
      child: GestureDetector(
        onTapDown: (_) => _animationController.forward(),
        onTapUp: (_) {
          _animationController.reverse();
          widget.onTap();
        },
        onTapCancel: () => _animationController.reverse(),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppTheme.systemBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isCompleted ? AppTheme.systemGray5 : priorityColor.withOpacity(0.3),
                width: isCompleted ? 1 : 2,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: widget.onTap,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Checkbox
                      GestureDetector(
                        onTap: widget.onToggle,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isCompleted ? AppTheme.green : Colors.transparent,
                            border: Border.all(
                              color: isCompleted ? AppTheme.green : AppTheme.systemGray3,
                              width: 2,
                            ),
                          ),
                          child: isCompleted
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.task.title,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          decoration: isCompleted
                                              ? TextDecoration.lineThrough
                                              : null,
                                          color: isCompleted
                                              ? AppTheme.systemGray2
                                              : AppTheme.label,
                                        ),
                                  ),
                                ),
                                if (widget.task.priority > 0)
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: priorityColor,
                                    ),
                                  ),
                              ],
                            ),
                            if (widget.task.description.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                widget.task.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: isCompleted
                                          ? AppTheme.systemGray3
                                          : AppTheme.secondaryLabel,
                                    ),
                              ),
                            ],
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                if (widget.task.category != 'General')
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppTheme.systemGray6,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      widget.task.category,
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ),
                                if (widget.task.category != 'General' &&
                                    widget.task.dueDate != null)
                                  const SizedBox(width: 8),
                                if (widget.task.dueDate != null)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.calendar_today,
                                        size: 12,
                                        color: AppTheme.systemGray2,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        DateFormat('MMM d').format(widget.task.dueDate!),
                                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                              color: widget.task.dueDate!.isBefore(
                                                    DateTime.now().subtract(
                                                      const Duration(days: 1),
                                                    ),
                                                  ) &&
                                                  !widget.task.isCompleted
                                                  ? AppTheme.red
                                                  : AppTheme.systemGray2,
                                            ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                            if (widget.task.imagePath != null) ...[
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: widget.task.imagePath!.startsWith('http')
                                    ? Image.network(
                                        widget.task.imagePath!,
                                        height: 80,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            height: 80,
                                            color: AppTheme.systemGray5,
                                            child: const Icon(Icons.broken_image),
                                          );
                                        },
                                      )
                                    : Image.file(
                                        File(widget.task.imagePath!),
                                        height: 80,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            height: 80,
                                            color: AppTheme.systemGray5,
                                            child: const Icon(Icons.broken_image),
                                          );
                                        },
                                      ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

