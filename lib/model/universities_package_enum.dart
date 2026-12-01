enum UniversitiesPackage {
  general,
  french,
  german,
  italian,
  spanish,
  portuguese,
  uk,
}

final Map<UniversitiesPackage, Iterable<String>> _packageToCategories = {
  UniversitiesPackage.general: ["All"],
  UniversitiesPackage.french: ["All", "Université", "École d'ingénieurs", "IUT"],
  UniversitiesPackage.german: [
    "All",
    "Universität",
    "Fachhochschule",
    "Künstlerische Hochschule",
    "Verwaltungshochschule",
  ],
  UniversitiesPackage.italian: ["All", "Università", "IST"],
  UniversitiesPackage.spanish: ["All"],
  UniversitiesPackage.uk: ["All", "University", "College"],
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
