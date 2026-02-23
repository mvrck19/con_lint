import 'package:analyzer/error/error.dart' as analyzer_error;
import 'package:analyzer/error/listener.dart' as analyzer_error;
import 'package:custom_lint_builder/custom_lint_builder.dart';

// Entrypoint for the custom linter
PluginBase createPlugin() => _ConLinter();

class _ConLinter extends PluginBase {
  @override
  List<LintRule> getLintRules(CustomLintConfigs configs) => [
        UseBaseTextInsteadOfText(),
      ];
}

class UseBaseTextInsteadOfText extends DartLintRule {
  UseBaseTextInsteadOfText() : super(code: _code);

  static const _code = LintCode(
    name: 'use_base_text',
    problemMessage: 'Avoid using the standard Text widget. Use BaseText instead for consistent styling.',
    errorSeverity: analyzer_error.DiagnosticSeverity.WARNING,
  );

  @override
  void run(
    CustomLintResolver resolver,
    analyzer_error.DiagnosticReporter reporter, // Modern naming
    CustomLintContext context,
  ) {
    // 1. Avoid linting the wrapper widget itself to prevent infinite loops
    if (resolver.path.endsWith('base_text.dart')) return;

    // 2. Listen for widget creations
    context.registry.addInstanceCreationExpression((node) {
      final type = node.staticType?.getDisplayString();
      
      // 3. Flag standard Text usage
      if (type == 'Text') {
        reporter.atNode(node, code);
      }
    });
  }
}