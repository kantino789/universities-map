enum UniversitiesPackage {
  general,
  french,
  german,
  italian,
  spanish,
  portuguese,
}

final Map<UniversitiesPackage, Iterable<String>> _packageToCategories = {
  UniversitiesPackage.general: ["All"],
  UniversitiesPackage.french: ["All", "Université", "IUT", "École d'ingénieur"],
  UniversitiesPackage.german: [
    "All",
    "Fachhochschule",
    "Künstlerische Hochschule",
    "Universität",
    "Verwaltungshochschule",
  ],
  UniversitiesPackage.italian: ["All", "Università", "IST"],
  UniversitiesPackage.spanish: ["All"],
  UniversitiesPackage.portuguese: [
    "All",
    "Universidade",
    "Instituto Superior",
    "Escola Superior",
  ],
};

Iterable<String> getPackageCategories(UniversitiesPackage package) {
  return _packageToCategories[package] ?? [];
}
