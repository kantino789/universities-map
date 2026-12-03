import 'package:flag/flag_widget.dart';
import 'package:flutter/material.dart';
import 'package:universities_map/l10n/app_localizations.dart';
import 'package:universities_map/purchase/purchase.dart';
import 'package:universities_map/view/settings_page/promo_app_card.dart';

class ShoppingTab extends StatelessWidget {
  const ShoppingTab({super.key});

  static const double _flagSize = 32;
  static const double _spacing = 12;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(AppLocalizations.of(context)!.shopIntro),
          Text(
            AppLocalizations.of(context)!.shopPacksInFilters,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: _spacing),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              children: [
                PromoAppCard(
                  name: AppLocalizations.of(context)!.packAllInOne,
                  description: AppLocalizations.of(context)!
                      .shopAllInOneDescription,
                  leading: Flag.fromString(
                    'un',
                    width: _flagSize,
                    height: _flagSize,
                  ),
                  onClick: () async {
                    await buyProduct(allInOnePackID);
                  },
                ),
                SizedBox(height: _spacing),
                PromoAppCard(
                  name: AppLocalizations.of(context)!.packFrance,
                  leading: Flag.fromString(
                    'fr',
                    width: _flagSize,
                    height: _flagSize,
                  ),
                  onClick: () async {
                    await buyProduct(francePackID);
                  },
                ),
                SizedBox(height: _spacing),
                PromoAppCard(
                  name: AppLocalizations.of(context)!.packGermany,
                  leading: Flag.fromString(
                    'de',
                    width: _flagSize,
                    height: _flagSize,
                  ),
                  onClick: () async {
                    await buyProduct(germanPackID);
                  },
                ),
                SizedBox(height: _spacing),
                PromoAppCard(
                  name: AppLocalizations.of(context)!.packSpainPortugal,
                  leading: Column(
                    children: [
                      Flag.fromString('es', width: 24, height: 24),
                      Flag.fromString('pt', width: 24, height: 24),
                    ],
                  ),
                  onClick: () async {
                    await buyProduct(portugalAndSpainPackID);
                  },
                ),
                SizedBox(height: _spacing),
                PromoAppCard(
                  name: AppLocalizations.of(context)!.packItaly,
                  leading: Flag.fromString(
                    'it',
                    width: _flagSize,
                    height: _flagSize,
                  ),
                  onClick: () async {
                    await buyProduct(italyPackID);
                  },
                ),
                SizedBox(height: _spacing),
                PromoAppCard(
                  name: AppLocalizations.of(context)!.packUK,
                  leading: Flag.fromString(
                    'gb',
                    width: _flagSize,
                    height: _flagSize,
                  ),
                  onClick: () async {
                    await buyProduct(ukPackID);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
