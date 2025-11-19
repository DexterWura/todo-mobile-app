import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/theme/app_theme.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.systemBackground,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Consumer<TaskProvider>(
          builder: (context, provider, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle
                Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 20),
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppTheme.systemGray4,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text(
                        'Filter & Sort',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () {
                          provider.setFilterCategory('All');
                          provider.setSortBy('date');
                          provider.setShowCompleted(true);
                        },
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                // Show Completed
                ListTile(
                  title: const Text('Show Completed'),
                  trailing: Switch(
                    value: provider.showCompleted,
                    onChanged: provider.setShowCompleted,
                    activeColor: AppTheme.primaryBlue,
                  ),
                ),
                const Divider(),
                // Category Filter
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Text(
                    'Category',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.secondaryLabel,
                        ),
                  ),
                ),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: provider.categories.length,
                    itemBuilder: (context, index) {
                      final category = provider.categories[index];
                      final isSelected = provider.filterCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (_) {
                            provider.setFilterCategory(category);
                          },
                          selectedColor: AppTheme.primaryBlue.withOpacity(0.2),
                          checkmarkColor: AppTheme.primaryBlue,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                // Sort By
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Text(
                    'Sort By',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.secondaryLabel,
                        ),
                  ),
                ),
                RadioListTile<String>(
                  title: const Text('Date'),
                  value: 'date',
                  groupValue: provider.sortBy,
                  onChanged: (value) {
                    if (value != null) provider.setSortBy(value);
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Priority'),
                  value: 'priority',
                  groupValue: provider.sortBy,
                  onChanged: (value) {
                    if (value != null) provider.setSortBy(value);
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Title'),
                  value: 'title',
                  groupValue: provider.sortBy,
                  onChanged: (value) {
                    if (value != null) provider.setSortBy(value);
                  },
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}

