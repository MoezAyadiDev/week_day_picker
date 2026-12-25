import 'package:material_ui/material_ui.dart';
// import 'package:logging/logging.dart';
import 'package:week_day_picker/src/helpers/extensions.dart';

class BottonsWidget extends StatelessWidget {
  const BottonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // final log = Logger('BottonsWidget');
    // log.fine('build');
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ValueListenableBuilder<DateTime?>(
            valueListenable: context.appState.selectedDate,
            builder: (context, value, _) {
              return _FooterButton(
                label: MaterialLocalizations.of(context).okButtonLabel,
                onPressed: value != null
                    ? () => Navigator.of(context).pop(value)
                    : null,
              );
            },
          ),
          const SizedBox(width: 10.0),
          Flexible(
            child: _FooterButton(
              label: MaterialLocalizations.of(context).cancelButtonLabel,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const _FooterButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: Size(72.0, 40.0 * context.widgetSize.scale),
        // Keep the same size on desktop, the default density is compact
        visualDensity: VisualDensity.standard,
      ),
      // Scale down the long translations instead of overflow
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge!.copyWith(
            fontSize: 16.0,
            color: onPressed != null
                ? context.color.iconColor
                : context.color.disableColor,
          ),
        ),
      ),
    );
  }
}
