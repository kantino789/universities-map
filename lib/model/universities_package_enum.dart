enum UniversitiesPackage { general, french, german, italian, spanish }

final Map<UniversitiesPackage, Iterable<String>> _packageToCategories = {
  UniversitiesPackage.general: ["All"],
  UniversitiesPackage.french: ["All", "university", "iut", "engineer"],
  UniversitiesPackage.german: [
    "All",
    "Fachhochschule",
    "Künstlerische Hochschule",
    "Universität",
    "Verwaltungshochschule",
  ],
  UniversitiesPackage.italian: ["All", "Università", "IST"],
  UniversitiesPackage.spanish: ["All"],
};

Iterable<String> getPackageCategories(UniversitiesPackage package) {
  return _packageToCategories[package] ?? [];
}
