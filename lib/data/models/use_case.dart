import 'package:flutter/material.dart';
import 'tool.dart'; // For LocalizedString typedef

class UseCase {
  final String id;
  final LocalizedString title;
  final String targetAudience;
  final String toolId;
  final LocalizedString problemStatement;
  final Map<String, List<String>> solutionSteps;
  final LocalizedString promptText;
  final bool isAutomationWorkflow;

  UseCase({
    required this.id,
    required this.title,
    required this.targetAudience,
    required this.toolId,
    required this.problemStatement,
    required this.solutionSteps,
    required this.promptText,
    required this.isAutomationWorkflow,
  });

  factory UseCase.fromJson(Map<String, dynamic> json) {
    return UseCase(
      id: json['id'],
      title: Map<String, String>.from(json['title']),
      targetAudience: json['target_audience'],
      toolId: json['tool_id'],
      problemStatement: Map<String, String>.from(json['problem_statement']),
      solutionSteps: (json['solution_steps'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, List<String>.from(value)),
      ),
      promptText: Map<String, String>.from(json['prompt_text']),
      isAutomationWorkflow: json['is_automation_workflow'] ?? false,
    );
  }

  List<String> getSteps(Locale locale) {
    return solutionSteps[locale.languageCode] ?? solutionSteps['en'] ?? [];
  }
}
