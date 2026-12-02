import 'package:flutter/material.dart';
import 'package:universities_map/l10n/app_localizations.dart';
import 'package:universities_map/view/settings_page/about_settings_tab_widget.dart';
import 'package:universities_map/view/settings_page/shopping_tab.dart';
import 'package:universities_map/view/settings_page/switchs_settings_tab_widget.dart';
import 'package:universities_map/view/settings_page/view_settings.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsPage();
}

class _SettingsPage extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: DefaultTabController(
        length: 3,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TabBar(
              labelColor: Theme.of(context).iconTheme.color,
              tabs: [
                Tab(
                  text: AppLocalizations.of(context)!.generalTab,
                  icon: const Icon(Icons.toggle_on),
                ),
                Tab(
                  text: AppLocalizations.of(context)!.shopTab,
                  icon: const Icon(Icons.shopping_cart),
                ),
                Tab(
                  text: AppLocalizations.of(context)!.aboutTab,
                  icon: const Icon(Icons.info),
                ),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Flex(
                    direction: Axis.vertical,
                    children: [
                      SwitchsSettingsTabWidget(
                        settingsCategory: ViewSettings.globalSettingsCategory,
                      ),
                    ],
                  ),
                  Flex(direction: Axis.vertical, children: [ShoppingTab()]),
                  AboutSettingsTabWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
