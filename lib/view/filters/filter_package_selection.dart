import 'package:flag/flag_widget.dart';
import 'package:flutter/material.dart';
import 'package:property_change_notifier/property_change_notifier.dart';
import 'package:universities_map/l10n/app_localizations.dart';
import 'package:universities_map/model/editor.dart';
import 'package:universities_map/model/universities_package_enum.dart';
import 'package:universities_map/purchase/purchase.dart';

class FilterPackageSelection extends StatefulWidget {
  const FilterPackageSelection({super.key});

  @override
  State<FilterPackageSelection> createState() => _FilterPackageSelectionState();
}

class _FilterPackageSelectionState extends State<FilterPackageSelection> {
  late final List<DropdownMenuItem<int>> _packages;

  @override
  void initState() {
    super.initState();
    _packages = _getPackageDropdownItems();
  }

  List<DropdownMenuItem<int>> _getPackageDropdownItems() {
    final packages = [
      DropdownMenuItem(
        value: 0,
        child: Builder(
          builder: (context) => Row(
            spacing: 8,
            children: [
              Flag.fromString('un', width: 24, height: 24),
              Text(AppLocalizations.of(context)!.packageWorld),
            ],
          ),
        ),
      ),
    ];
    if (hasUserPurchasedAllInOnePack() || hasUserPurchasedFrancePack()) {
      packages.add(
        DropdownMenuItem(
          value: 1,
          child: Builder(
            builder: (context) => Row(
              spacing: 8,
              children: [
                Flag.fromString('fr', width: 24, height: 24),
                Text(AppLocalizations.of(context)!.packageFrance),
              ],
            ),
          ),
        ),
      );
    }
    if (hasUserPurchasedAllInOnePack() || hasUserPurchasedGermanPack()) {
      packages.add(
        DropdownMenuItem(
          value: 2,
          child: Builder(
            builder: (context) => Row(
              spacing: 8,
              children: [
                Flag.fromString('de', width: 24, height: 24),
                Text(AppLocalizations.of(context)!.packageGermany),
              ],
            ),
          ),
        ),
      );
    }
    if (hasUserPurchasedAllInOnePack() || hasUserPurchasedItalyPack()) {
      packages.add(
        DropdownMenuItem(
          value: 3,
          child: Builder(
            builder: (context) => Row(
              spacing: 8,
              children: [
                Flag.fromString('it', width: 24, height: 24),
                Text(AppLocalizations.of(context)!.packageItaly),
              ],
            ),
          ),
        ),
      );
    }

    if (hasUserPurchasedAllInOnePack() ||
        hasUserPurchasedPortugalAndSpainPack()) {
      packages.add(
        DropdownMenuItem(
          value: 5,
          child: Builder(
            builder: (context) => Row(
              spacing: 8,
              children: [
                Flag.fromString('pt', width: 24, height: 24),
                Text(AppLocalizations.of(context)!.packagePortugal),
              ],
            ),
          ),
        ),
      );
    }
    if (hasUserPurchasedAllInOnePack() ||
        hasUserPurchasedPortugalAndSpainPack()) {
      packages.add(
        DropdownMenuItem(
          value: 4,
          child: Builder(
            builder: (context) => Row(
              spacing: 8,
              children: [
                Flag.fromString('es', width: 24, height: 24),
                Text(AppLocalizations.of(context)!.packageSpain),
              ],
            ),
          ),
        ),
      );
    }
    if (hasUserPurchasedAllInOnePack() || hasUserPurchasedUKPack()) {
      packages.add(
        DropdownMenuItem(
          value: 6,
          child: Builder(
            builder: (context) => Row(
              spacing: 8,
              children: [
                Flag.fromString('gb', width: 24, height: 24),
                Text(AppLocalizations.of(context)!.packageUK),
              ],
            ),
          ),
        ),
      );
    }
    return packages;
  }

  @override
  Widget build(BuildContext context) {
    final editor = StringPropertyChangeProvider.of<Editor, String>(
      context,
      listen: false,
    )!.value;
    return _packages.length > 1
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AppLocalizations.of(context)!.filterArea),
              DropdownButton<int>(
                value: editor.selectedPackage.index,
                items: _packages,
                onChanged: (value) async {
                  if (value != null) {
                    final newPackage = UniversitiesPackage.values[value];
                    await editor.loadDataPackage(newPackage);
                    setState(() {
                      editor.selectedPackage = newPackage;
                    });
                  }
                },
              ),
            ],
          )
        : const SizedBox.shrink();
  }
}
