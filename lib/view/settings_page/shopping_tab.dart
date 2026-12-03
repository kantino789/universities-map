import 'package:flag/flag_widget.dart';
import 'package:flutter/material.dart';
import 'package:universities_map/purchase/purchase.dart';
import 'package:universities_map/view/settings_page/promo_app_card.dart';

class ShoppingTab extends StatelessWidget {
  const ShoppingTab({super.key});

  static const double _flagSize = 32;
  static const double _spacing = 12;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(24),
      child: ListView(
        shrinkWrap: true,
        children: [
          PromoAppCard(
            name: 'All in One Pack',
            description: 'All the countries in one pack.',
            leading: Flag.fromString('un', width: _flagSize, height: _flagSize),
            onClick: () async {
              await buyProduct(allInOnePackID);
            },
          ),
          SizedBox(height: _spacing),
          PromoAppCard(
            name: 'France Pack',
            description: 'All the universities in France.',
            leading: Flag.fromString('fr', width: _flagSize, height: _flagSize),
            onClick: () async {
              await buyProduct(francePackID);
            },
          ),
          SizedBox(height: _spacing),
          PromoAppCard(
            name: 'Germany Pack',
            description: 'All the universities in Germany.',
            leading: Flag.fromString('de', width: _flagSize, height: _flagSize),
            onClick: () async {
              await buyProduct(germanPackID);
            },
          ),
          SizedBox(height: _spacing),
          PromoAppCard(
            name: 'Spain and Portugal Pack',
            description: 'All the universities in Spain and Portugal.',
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
            name: 'Italy Pack',
            description: 'All the universities in Italy.',
            leading: Flag.fromString('it', width: _flagSize, height: _flagSize),
            onClick: () async {
              await buyProduct(italyPackID);
            },
          ),
          SizedBox(height: _spacing),
          PromoAppCard(
            name: 'UK Pack',
            description: 'All the universities in the UK.',
            leading: Flag.fromString('gb', width: _flagSize, height: _flagSize),
            onClick: () async {
              await buyProduct(ukPackID);
            },
          ),
        ],
      ),
    );
  }
}
