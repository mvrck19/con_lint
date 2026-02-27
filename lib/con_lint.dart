import 'package:custom_lint_builder/custom_lint_builder.dart';
import 'src/rules/rules.dart';

PluginBase createPlugin() => _ConLinter();

class _ConLinter extends PluginBase {
  @override
  List<LintRule> getLintRules(CustomLintConfigs configs) => [
        UseBaseCardInsteadOfCard(),
        UseBaseCheckboxInsteadOfCheckbox(),
        UseBaseDividerInsteadOfDivider(),
        UseBaseDropDownInsteadOfDropdownMenu(),
        UseBaseIconButtonInsteadOfIconButton(),
        UseBaseIconInsteadOfIcon(),
        UseBaseTextInsteadOfText(),
        UseJAppBarInsteadOfAppBar(),
        UseJContainerInsteadOfScaffold(),
        UseLoadingInsteadOfCircularProgressIndicator(),
        UsePrimaryButtonInsteadOfFilledButton(),
        UseSecondaryButtonInsteadOfOutlinedButton(),
        UseTertiaryButtonInsteadOfTextButton(),
      ];
}