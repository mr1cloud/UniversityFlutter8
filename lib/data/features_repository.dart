import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../models/feature.dart';
import 'app_database.dart';

@lazySingleton
class FeaturesRepository {
  FeaturesRepository(this._db);

  final AppDatabase _db;

  Future<List<Feature>> fetchFeatures() async {
    final rows = await _db.select(_db.features).get();
    return rows.map(_mapRowToFeature).toList();
  }

  Future<Feature?> fetchFeatureById(int id) async {
    final row = await (_db.select(
      _db.features,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _mapRowToFeature(row);
  }

  Future<List<String>> fetchGalleryImages() async {
    final rows = await _db.select(_db.galleryImages).get();
    return rows.map((row) => row.imagePath).toList();
  }

  Future<int> addFeature({
    required String title,
    required IconData icon,
    required String image,
    required String description,
  }) {
    return _db
        .into(_db.features)
        .insert(
          FeaturesCompanion.insert(
            title: title,
            iconName: _iconToName(icon),
            image: image,
            description: description,
          ),
        );
  }

  Future<bool> updateFeature(Feature feature) async {
    final updatedCount =
        await (_db.update(
          _db.features,
        )..where((t) => t.id.equals(feature.id))).write(
          FeaturesCompanion(
            title: Value(feature.title),
            iconName: Value(_iconToName(feature.icon)),
            image: Value(feature.image),
            description: Value(feature.description),
          ),
        );
    return updatedCount > 0;
  }

  Future<int> deleteFeature(int id) {
    return (_db.delete(_db.features)..where((t) => t.id.equals(id))).go();
  }

  Feature _mapRowToFeature(FeatureRow row) {
    return Feature(
      id: row.id,
      title: row.title,
      icon: _iconFromName(row.iconName),
      image: row.image,
      description: row.description,
    );
  }

  static IconData _iconFromName(String name) {
    return switch (name) {
      'touch_app' => Icons.touch_app,
      'lock' => Icons.lock,
      'sd_storage' => Icons.sd_storage,
      'sync' => Icons.sync,
      _ => Icons.cloud,
    };
  }

  static String _iconToName(IconData icon) {
    if (icon == Icons.touch_app) return 'touch_app';
    if (icon == Icons.lock) return 'lock';
    if (icon == Icons.sd_storage) return 'sd_storage';
    if (icon == Icons.sync) return 'sync';
    return 'cloud';
  }
}
