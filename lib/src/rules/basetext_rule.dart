import 'package:analyzer/error/error.dart' as analyzer_error;
import 'package:analyzer/error/listener.dart' as analyzer_error;
import 'package:custom_lint_builder/custom_lint_builder.dart';

class UseBaseTextInsteadOfText extends DartLintRule {
  UseBaseTextInsteadOfText() : super(code: _code);

  static const _code = LintCode(
    name: 'base_text_usage',
    problemMessage: 'Design System Violation: Use **BaseText** instead of **Text** to maintain visual consistency.',
    errorSeverity: analyzer_error.DiagnosticSeverity.WARNING,
  );

  @override
  void run(CustomLintResolver resolver, analyzer_error.DiagnosticReporter reporter, CustomLintContext context) {
    context.registry.addInstanceCreationExpression((node) {
      if (node.staticType?.getDisplayString() == 'Text') {
        reporter.atNode(node, code);
      }
    });
  }
}