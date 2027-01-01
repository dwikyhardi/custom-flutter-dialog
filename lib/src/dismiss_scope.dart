import 'package:flutter/widgets.dart';

///Passes the `dismissable` value of the dialog route to the dialog below it.
class DialogDismissScope extends InheritedWidget {
  final bool dismissable;

  const DialogDismissScope({
    super.key,
    required this.dismissable,
    required super.child,
  });

  ///Whether the dialog route can be dismissed, true outside of a scope.
  static bool of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<DialogDismissScope>()
          ?.dismissable ??
      true;

  @override
  bool updateShouldNotify(DialogDismissScope oldWidget) =>
      dismissable != oldWidget.dismissable;
}
