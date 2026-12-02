import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:universities_map/shared_preferences.dart';

const String _francePackID = "france_pack";
const String _germanPackID = "german_pack";
const String _portugalAndSpainPackID = "portugal_and_spain_pack";
const String _italyPackID = "italy_pack";
const String _ukPackID = "uk_pack";
const String _allInOnePackID = "all_in_one_pack";

const Set<String> _productIds = {
  _francePackID,
  _germanPackID,
  _portugalAndSpainPackID,
  _italyPackID,
  _ukPackID,
  _allInOnePackID,
};

// Instantiates inAppPurchase
final InAppPurchase _iap = InAppPurchase.instance;
// keeps a list of products queried from Playstore or app store
final List<ProductDetails> _products = [];
// List of users past purchases
final List<PurchaseDetails> _purchases = [];

bool _isStoreAvailable = false;

bool get isStoreAvailable => _isStoreAvailable;

bool hasUserPurchasedAllInOnePack() {
  return true; // sharedPreferencesInstance.sharedPreferences.getBool(_allInOnePackID) ??
  // false;
}

bool hasUserPurchasedFrancePack() {
  return sharedPreferencesInstance.sharedPreferences.getBool(_francePackID) ??
      false;
}

bool hasUserPurchasedGermanPack() {
  return sharedPreferencesInstance.sharedPreferences.getBool(_germanPackID) ??
      false;
}

bool hasUserPurchasedPortugalAndSpainPack() {
  return sharedPreferencesInstance.sharedPreferences.getBool(
        _portugalAndSpainPackID,
      ) ??
      false;
}

bool hasUserPurchasedItalyPack() {
  return sharedPreferencesInstance.sharedPreferences.getBool(_italyPackID) ??
      false;
}

bool hasUserPurchasedUKPack() {
  return sharedPreferencesInstance.sharedPreferences.getBool(_ukPackID) ??
      false;
}

bool hasUserPurchasedAnyPack() {
  return hasUserPurchasedAllInOnePack() ||
      hasUserPurchasedFrancePack() ||
      hasUserPurchasedGermanPack() ||
      hasUserPurchasedPortugalAndSpainPack() ||
      hasUserPurchasedItalyPack() ||
      hasUserPurchasedUKPack();
}

// bool isProductAvailable(String productID) {
//   return _products.firstWhereOrNull((product) => product.id == productID) !=
//           null
//       ? true
//       : false;
// }

bool _isCheckingStore = false;

Future<void> initializePurchases() async {
  if (!hasUserPurchasedAllInOnePack()) {
    if (_isStoreAvailable) {
      return;
    }
    try {
      if (_isCheckingStore) {
        return;
      }
      _isCheckingStore = true;
      if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
        // Check availability of InApp Purchases
        _isStoreAvailable = await _iap.isAvailable();

        // perform our async calls only when in-app purchase is available
        if (_isStoreAvailable) {
          // listen to new purchases whenever
          // there is a new purchase after adding the new purchase to our
          // purchase list

          _iap.purchaseStream.listen((data) {
            for (var purchase in data) {
              _purchases.removeWhere((p) => p.productID == purchase.productID);
              if (purchase.status == PurchaseStatus.purchased ||
                  purchase.status == PurchaseStatus.restored) {
                _iap.completePurchase(purchase);
                _purchases.add(purchase);
                sharedPreferencesInstance.sharedPreferences.setBool(
                  purchase.productID,
                  true,
                );
              }
            }
          });
          await _getUserProducts();
          await _getPastPurchases();
        }
      }
      _isCheckingStore = false;
    } catch (ex) {
      _isCheckingStore = false;
    }
  }
}

// Method to retrieve product list
Future<void> _getUserProducts() async {
  _products.clear();
  ProductDetailsResponse response = await _iap.queryProductDetails(_productIds);
  _products.addAll(response.productDetails);
}

// Method to retrieve users past purchase
Future<void> _getPastPurchases() async {
  await _iap.restorePurchases();
}

// Method to purchase a product
Future<void> buyProduct(String productID) async {
  var productDetails = _products.firstWhereOrNull((p) => p.id == productID);
  if (productDetails != null) {
    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: productDetails,
    );
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }
}
