import 'package:flutter/material.dart';

class PromoAppCard extends StatelessWidget {
  const PromoAppCard({
    super.key,
    required this.name,
    this.description,
    this.leading,
    this.onClick,
  });

  final String name;
  final String? description;
  final Widget? leading;
  final VoidCallback? onClick;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final borderRadius = BorderRadius.circular(16);
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: colorScheme.surfaceContainerLow,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: description != null
            ? Text(description!, maxLines: 2, overflow: TextOverflow.ellipsis)
            : null,
        leading: leading,
        trailing: const Icon(Icons.chevron_right),
        onTap: onClick,
      ),
    );
  }
}
