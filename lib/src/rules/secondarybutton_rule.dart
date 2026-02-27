import 'package:analyzer/error/error.dart' as analyzer_error;
import 'package:analyzer/error/listener.dart' as analyzer_error;
import 'package:custom_lint_builder/custom_lint_builder.dart';

class UseSecondaryButtonInsteadOfOutlinedButton extends DartLintRule {
  UseSecondaryButtonInsteadOfOutlinedButton() : super(code: _code);

  static const _code = LintCode(
    name: 'secondarybutton_usage',
    problemMessage: 'Design System Violation: Use **SecondaryButton** instead of **OutlinedButton** to maintain visual consistency.',
    errorSeverity: analyzer_error.DiagnosticSeverity.WARNING,
  );

  @override
  void run(CustomLintResolver resolver, analyzer_error.DiagnosticReporter reporter, CustomLintContext context) {
    context.registry.addInstanceCreationExpression((node) {
      if (node.staticType?.getDisplayString() == 'OutlinedButton') {
        reporter.atNode(node, code);
      }
    });
  }
}
