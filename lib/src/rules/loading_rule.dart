import 'package:analyzer/error/error.dart' as analyzer_error;
import 'package:analyzer/error/listener.dart' as analyzer_error;
import 'package:custom_lint_builder/custom_lint_builder.dart';

class UseLoadingInsteadOfCircularProgressIndicator extends DartLintRule {
  UseLoadingInsteadOfCircularProgressIndicator() : super(code: _code);

  static const _code = LintCode(
    name: 'loading_usage',
    problemMessage: 'Design System Violation: Use **Loading** instead of **CircularProgressIndicator** to maintain visual consistency.',
    errorSeverity: analyzer_error.DiagnosticSeverity.WARNING,
  );

  @override
  void run(CustomLintResolver resolver, analyzer_error.DiagnosticReporter reporter, CustomLintContext context) {
    context.registry.addInstanceCreationExpression((node) {
      if (node.staticType?.getDisplayString() == 'CircularProgressIndicator') {
        reporter.atNode(node, code);
      }
    });
  }
}
