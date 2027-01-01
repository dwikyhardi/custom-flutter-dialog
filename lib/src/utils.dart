import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:d_dialog/src/dismiss_scope.dart';
import 'package:d_dialog/src/transition.dart';
import 'package:material_ui/material_ui.dart';

class DialogUtils {
  ///Whether the user can close the dialog with the barrier or the Back button.
  final bool? dismissable;

  ///Whether tapping the barrier closes the dialog, without affecting Back.
  ///Defaults to [dismissable].
  final bool? barrierDismissible;
  final Widget child;
  final DialogTransitionType? dialogTransitionType;
  final Color? barrierColor;
  final RouteSettings? routeSettings;
  final bool? useRootNavigator;
  final bool? useSafeArea;
  final Duration? transitionDuration;

  DialogUtils({
    required this.child,
    this.useSafeArea,
    this.barrierColor,
    this.dismissable,
    this.barrierDismissible,
    this.dialogTransitionType,
    this.routeSettings,
    this.transitionDuration,
    this.useRootNavigator,
  });

  ///Show dialog directly
  Future<T?> show<T>(BuildContext context) => showGeneralDialog<T>(
    context: context,
    routeSettings: routeSettings,
    pageBuilder: (context, animation, secondaryAnimation) => PopScope(
      canPop: dismissable ?? true,
      child: DialogDismissScope(
        dismissable: dismissable ?? true,
        child: (useSafeArea ?? true) ? SafeArea(child: child) : child,
      ),
    ),
    barrierColor: barrierColor ?? const Color(0x00ffffff),
    barrierDismissible: barrierDismissible ?? dismissable ?? true,
    barrierLabel:
        Localizations.of<MaterialLocalizations>(
          context,
          MaterialLocalizations,
        )?.modalBarrierDismissLabel ??
        Localizations.of<CupertinoLocalizations>(
          context,
          CupertinoLocalizations,
        )?.modalBarrierDismissLabel ??
        const DefaultMaterialLocalizations().modalBarrierDismissLabel,
    transitionDuration: transitionDuration ?? const Duration(milliseconds: 500),
    transitionBuilder: (context, animation, secondaryAnimation, child) =>
        _animationWidget(animation, child),
    useRootNavigator: useRootNavigator ?? false,
  );

  Widget _animationWidget(Animation<double> animation, Widget child) {
    switch (dialogTransitionType ?? DialogTransitionType.none) {
      case DialogTransitionType.bubble:
        return DialogTransition.bubble(animation, child);
      case DialogTransitionType.leftToRight:
        return DialogTransition.transitionFromLeft(animation, child);
      case DialogTransitionType.rightToLeft:
        return DialogTransition.transitionFromRight(animation, child);
      case DialogTransitionType.topToBottom:
        return DialogTransition.transitionFromTop(animation, child);
      case DialogTransitionType.bottomToTop:
        return DialogTransition.transitionFromBottom(animation, child);
      case DialogTransitionType.shrink:
        return DialogTransition.shrink(animation, child);
      default:
    }
    return child;
  }
}
