import 'package:flag/flag_widget.dart';
import 'package:flutter/material.dart';
import 'package:universities_map/purchase/purchase.dart';
import 'package:universities_map/view/settings_page/promo_app_card.dart';

class ShoppingTab extends StatelessWidget {
  const ShoppingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        PromoAppCard(
          name: 'All in One Pack',
          description: 'All the countries in one pack.',
          leading: Flag.fromString('un', width: 72, height: 72),
          onClick: () async {
            await buyProduct(allInOnePackID);
          },
        ),
        PromoAppCard(
          name: 'France Pack',
          description: 'All the universities in France.',
          leading: Flag.fromString('fr', width: 72, height: 72),
          onClick: () async {
            await buyProduct(francePackID);
          },
        ),
        PromoAppCard(
          name: 'Germany Pack',
          description: 'All the universities in Germany.',
          leading: Flag.fromString('de', width: 72, height: 72),
          onClick: () async {
            await buyProduct(germanPackID);
          },
        ),
        PromoAppCard(
          name: 'Portugal and Spain Pack',
          description: 'All the universities in Portugal and Spain.',
          leading: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flag.fromString('es', width: 72, height: 72),
              Flag.fromString('pt', width: 72, height: 72),
            ],
          ),
          onClick: () async {
            await buyProduct(portugalAndSpainPackID);
          },
        ),
        PromoAppCard(
          name: 'Italy Pack',
          description: 'All the universities in Italy.',
          leading: Flag.fromString('it', width: 72, height: 72),
          onClick: () async {
            await buyProduct(italyPackID);
          },
        ),
        PromoAppCard(
          name: 'UK Pack',
          description: 'All the universities in the UK.',
          leading: Flag.fromString('gb', width: 72, height: 72),
          onClick: () async {
            await buyProduct(ukPackID);
          },
        ),
      ],
    );
  }
}
