import 'package:property_change_notifier/property_change_notifier.dart';
import 'package:universities_map/data/data_provider_interface.dart';
import 'package:universities_map/model/poi.dart';

import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:universities_map/model/poi_note.dart';
import 'package:universities_map/model/universities_package_enum.dart';

class Editor extends StringPropertyChangeNotifier {
  final IDataProvider _dataProvider;

  final Map<String, Poi> _poisById = {};
  final Map<String, Poi> _frenchPoisById = {};
  final Map<String, Poi> _germanPoisById = {};
  final Map<String, Poi> _italianPoisById = {};
  final Map<String, Poi> _spanishPoisById = {};
  final Map<String, Poi> _portuguesePoisById = {};
  final Map<String, Poi> _ukPoisById = {};
  Iterable<Poi> get displayedPois => _filteredPois();

  UniversitiesPackage _selectedPackage = UniversitiesPackage.general;
  UniversitiesPackage get selectedPackage => _selectedPackage;
  set selectedPackage(UniversitiesPackage package) {
    _selectedPackage = package;
    _selectedPackageCategory = "All";
    notifyListeners(selectedPackageChanged);
  }

  String _selectedPackageCategory = "All";
  String get selectedPackageCategory => _selectedPackageCategory;
  set selectedPackageCategory(String value) {
    if (value != _selectedPackageCategory) {
      _selectedPackageCategory = value;
      notifyListeners(selectedPackageCategoryChanged);
    }
  }

  final Map<String, Poi> _favoritesById = {};
  Iterable<Poi> get favoritePois => _favoritesById.values;

  final Map<String, Poi> _poiWithNotesById = {};

  final Map<String, PoiNote> _poiNotesById = {};
  Iterable<PoiNote> get poiNotes => _poiNotesById.values;

  final List<String> _filters = [];
  Iterable<String> get filters => _filters;
  int get filtersCount => _filters.length;

  static const String poisFavoriteChanged = 'poisFavoriteChanged';
  static const String selectedPackageChanged = "selectedPackageChanged";
  static const String selectedPackageCategoryChanged =
      "selectedPackageCategoryChanged";
  static const String filtersChanged = 'filtersChanged';
  static const String filtersReseted = 'filtersReseted';
  static const String poiNotesChanged = 'poiNotesChanged';

  Editor(this._dataProvider);

  Future<bool> initializeData() async {
    try {
      await Future.wait([
        loadDataPackage(_selectedPackage),
        _populateFavorites(),
        _populateNotes(),
      ]);
      return true;
    } catch (e) {
      return false;
    }
  }

  void _clearAllDataPackages() {
    _poisById.clear();
    _frenchPoisById.clear();
    _germanPoisById.clear();
    _italianPoisById.clear();
    _spanishPoisById.clear();
    _portuguesePoisById.clear();
    _ukPoisById.clear();
  }

  String _getAssetPath(UniversitiesPackage package) {
    switch (package) {
      case UniversitiesPackage.general:
        return 'assets/universities.json';
      case UniversitiesPackage.french:
        return 'assets/french_universities.json';
      case UniversitiesPackage.german:
        return 'assets/german_universities.json';
      case UniversitiesPackage.italian:
        return 'assets/italian_universities.json';
      case UniversitiesPackage.spanish:
        return 'assets/spanish_universities.json';
      case UniversitiesPackage.portuguese:
        return 'assets/portuguese_universities.json';
      case UniversitiesPackage.uk:
        return 'assets/uk_universities.json';
    }
  }

  Future<void> loadDataPackage(UniversitiesPackage package) async {
    _clearAllDataPackages();
    final String assetPath;
    final Map<String, Poi> targetMap;
    switch (package) {
      case UniversitiesPackage.general:
        assetPath = 'assets/universities.json';
        targetMap = _poisById;
        break;
      case UniversitiesPackage.french:
        assetPath = 'assets/french_universities.json';
        targetMap = _frenchPoisById;
        break;
      case UniversitiesPackage.german:
        assetPath = 'assets/german_universities.json';
        targetMap = _germanPoisById;
        break;
      case UniversitiesPackage.italian:
        assetPath = 'assets/italian_universities.json';
        targetMap = _italianPoisById;
        break;
      case UniversitiesPackage.spanish:
        assetPath = 'assets/spanish_universities.json';
        targetMap = _spanishPoisById;
        break;
      case UniversitiesPackage.portuguese:
        assetPath = 'assets/portuguese_universities.json';
        targetMap = _portuguesePoisById;
        break;
      case UniversitiesPackage.uk:
        assetPath = 'assets/uk_universities.json';
        targetMap = _ukPoisById;
        break;
    }
    final String response = await rootBundle.loadString(assetPath);
    final List<dynamic> data = json.decode(response);
    targetMap.clear();
    for (final jsonItem in data) {
      try {
        final poi = Poi.fromJson(jsonItem as Map<String, dynamic>);
        targetMap[poi.id] = poi;
      } catch (e) {
        // Skip malformed entries.
      }
    }
  }

  Future<void> _populateNotes() async {
    final notes = await _dataProvider.loadNotes();
    if (notes != null) {
      _poiNotesById.clear();
      for (final note in notes) {
        _poiNotesById[note.id] = note;
      }
    }
    await _populatePoiWithNotes();
  }

  Future<void> _populatePoiWithNotesFromPackage(
    Map<UniversitiesPackage, List<String>> packageToIds,
  ) async {
    if (packageToIds.isEmpty) return;
    for (var entry in packageToIds.entries) {
      if (entry.value.isEmpty) continue;
      final String assetPath = _getAssetPath(entry.key);
      final String response = await rootBundle.loadString(assetPath);
      final List<dynamic> data = json.decode(response);
      int count = 0;
      for (var poi in data) {
        final poiObj = Poi.fromJson(poi as Map<String, dynamic>);
        if (entry.value.contains(poiObj.id)) {
          _poiWithNotesById[poiObj.id] = poiObj;
          count++;
          if (count == entry.value.length) break;
        }
      }
    }
  }

  Future<void> _populatePoiWithNotes() async {
    final poiWithNotesIds = _poiNotesById.values
        .map((note) => note.poiId)
        .toSet();
    for (final poiId in poiWithNotesIds) {
      final Map<UniversitiesPackage, List<String>> packageToIds = {
        UniversitiesPackage.general: [],
        UniversitiesPackage.french: [],
        UniversitiesPackage.german: [],
        UniversitiesPackage.italian: [],
        UniversitiesPackage.spanish: [],
        UniversitiesPackage.portuguese: [],
        UniversitiesPackage.uk: [],
      };
      if (poiId.length == 5) {
        if (poiId.startsWith("6")) {
          packageToIds[UniversitiesPackage.uk]!.add(poiId);
        } else if (poiId.startsWith("5")) {
          packageToIds[UniversitiesPackage.portuguese]!.add(poiId);
        } else if (poiId.startsWith("4")) {
          packageToIds[UniversitiesPackage.spanish]!.add(poiId);
        } else if (poiId.startsWith("3")) {
          packageToIds[UniversitiesPackage.italian]!.add(poiId);
        } else if (poiId.startsWith("2")) {
          packageToIds[UniversitiesPackage.german]!.add(poiId);
        } else if (poiId.startsWith("1")) {
          packageToIds[UniversitiesPackage.french]!.add(poiId);
        }
      } else {
        packageToIds[UniversitiesPackage.general]!.add(poiId);
      }
      final futures = packageToIds.entries
          .map(
            (entry) =>
                _populatePoiWithNotesFromPackage({entry.key: entry.value}),
          )
          .toList();
      await Future.wait(futures);
    }
  }

  Future<void> _populateFavoritesFromPackage(
    Map<UniversitiesPackage, List<String>> packageToIds,
  ) async {
    if (packageToIds.isEmpty) return;
    for (var entry in packageToIds.entries) {
      if (entry.value.isEmpty) continue;
      final String assetPath = _getAssetPath(entry.key);
      final String response = await rootBundle.loadString(assetPath);
      final List<dynamic> data = json.decode(response);
      int count = 0;
      for (var poi in data) {
        final poiObj = Poi.fromJson(poi as Map<String, dynamic>);
        if (entry.value.contains(poiObj.id)) {
          _favoritesById[poiObj.id] = poiObj;
          count++;
          if (count == entry.value.length) break;
        }
      }
    }
  }

  Future<void> _populateFavorites() async {
    _favoritesById.clear();
    for (final poiId in await _dataProvider.loadFavoritePoiIds()) {
      final Map<UniversitiesPackage, List<String>> packageToIds = {
        UniversitiesPackage.general: [],
        UniversitiesPackage.french: [],
        UniversitiesPackage.german: [],
        UniversitiesPackage.italian: [],
        UniversitiesPackage.spanish: [],
        UniversitiesPackage.portuguese: [],
        UniversitiesPackage.uk: [],
      };
      if (poiId.length == 5) {
        if (poiId.startsWith("6")) {
          packageToIds[UniversitiesPackage.uk]!.add(poiId);
        } else if (poiId.startsWith("5")) {
          packageToIds[UniversitiesPackage.portuguese]!.add(poiId);
        } else if (poiId.startsWith("4")) {
          packageToIds[UniversitiesPackage.spanish]!.add(poiId);
        } else if (poiId.startsWith("3")) {
          packageToIds[UniversitiesPackage.italian]!.add(poiId);
        } else if (poiId.startsWith("2")) {
          packageToIds[UniversitiesPackage.german]!.add(poiId);
        } else if (poiId.startsWith("1")) {
          packageToIds[UniversitiesPackage.french]!.add(poiId);
        }
      } else {
        packageToIds[UniversitiesPackage.general]!.add(poiId);
      }
      final futures = packageToIds.entries
          .map(
            (entry) => _populateFavoritesFromPackage({entry.key: entry.value}),
          )
          .toList();
      await Future.wait(futures);
    }
  }

  Iterable<PoiNote> getPoiNotesForId(String poiId) {
    return _poiNotesById.values.where((note) => note.poiId == poiId);
  }

  Future<bool> addNotes(PoiNote note, Poi poi) async {
    final result = await _dataProvider.addNote(note);
    if (result) {
      _poiNotesById[note.id] = note;
      _poiWithNotesById[poi.id] = poi;
      notifyListeners(poiNotesChanged);
    }
    return result;
  }

  Future<bool> updateNote(PoiNote note) async {
    final result = await _dataProvider.updateNote(note);
    if (result) {
      _poiNotesById[note.id] = note;
      notifyListeners(poiNotesChanged);
    }
    return result;
  }

  Future<bool> deleteNote(PoiNote note) async {
    final result = await _dataProvider.deleteNote(note.id);
    if (result) {
      _poiNotesById.remove(note.id);
      notifyListeners(poiNotesChanged);
    }
    return result;
  }

  Future<void> toggleFavorite(Poi poi) async {
    if (_favoritesById.containsKey(poi.id)) {
      final result = await _dataProvider.removeFavorite(poi.id);
      if (result) {
        _favoritesById.remove(poi.id);
      }
    } else {
      final result = await _dataProvider.addFavorite(poi);
      if (result) {
        _favoritesById[poi.id] = poi;
      }
    }
    notifyListeners(poisFavoriteChanged);
    notifyListeners("$poisFavoriteChanged:${poi.id}");
  }

  Future<bool> resetAll() async {
    bool result = await _dataProvider.resetAll();
    if (result) {
      final favoritesIds = _favoritesById.keys.toList();
      _favoritesById.clear();
      _poiNotesById.clear();
      for (var id in favoritesIds) {
        notifyListeners("$poisFavoriteChanged:$id");
      }
      notifyListeners(poisFavoriteChanged);
      notifyListeners(poiNotesChanged);
    }

    return result;
  }

  bool isFavorite(Poi poi) {
    return _favoritesById.containsKey(poi.id);
  }

  void resetFilters() {
    _filters.clear();
    notifyListeners(filtersReseted);
  }

  bool toggleFilter(String filter) {
    final isRemoved = _filters.remove(filter);
    if (!isRemoved) {
      _filters.add(filter);
    }
    notifyListeners(filtersChanged);
    return !isRemoved;
  }

  bool isFilterActive(String filter) {
    return _filters.contains(filter);
  }

  Poi? getPoiWithNotesById(String id) {
    return _poiWithNotesById[id];
  }

  Poi? getPoiById(String id) {
    return _poisById[id];
  }

  Iterable<Poi> _filteredPois() {
    final Map<String, Poi> targetMap;
    switch (selectedPackage) {
      case UniversitiesPackage.general:
        targetMap = _poisById;
        break;
      case UniversitiesPackage.french:
        targetMap = _frenchPoisById;
        break;
      case UniversitiesPackage.german:
        targetMap = _germanPoisById;
        break;
      case UniversitiesPackage.italian:
        targetMap = _italianPoisById;
        break;
      case UniversitiesPackage.spanish:
        targetMap = _spanishPoisById;
        break;
      case UniversitiesPackage.portuguese:
        targetMap = _portuguesePoisById;
        break;
      case UniversitiesPackage.uk:
        targetMap = _ukPoisById;
        break;
    }
    var matchingPois = targetMap.values;
    if (_filters.isNotEmpty) {
      matchingPois = matchingPois.where(
        (poi) => _filters.any((filter) => poi.subjects.contains(filter)),
      );
    }
    if (selectedPackageCategory != "All") {
      matchingPois = matchingPois.where(
        (poi) => poi.type == selectedPackageCategory,
      );
    }
    return matchingPois;
  }
}
