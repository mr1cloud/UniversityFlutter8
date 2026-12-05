import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'app_database.g.dart';

@DataClassName('FeatureRow')
class Features extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get title => text()();

  TextColumn get iconName => text()();

  TextColumn get image => text()();

  TextColumn get description => text()();
}

@DataClassName('GalleryImageRow')
class GalleryImages extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get imagePath => text()();
}

@lazySingleton
@DriftDatabase(tables: [Features, GalleryImages])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'cloud_storage_drift'));

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      await batch((batch) {
        batch.insertAll(features, [
          FeaturesCompanion.insert(
            title: 'Удобный интерфейс',
            iconName: 'touch_app',
            image: 'assets/images/cloud-storage.png',
            description:
                'Простой и понятный интерфейс: загружайте, скачивайте и '
                'упорядочивайте файлы в несколько касаний.',
          ),
          FeaturesCompanion.insert(
            title: 'Контроль доступа',
            iconName: 'lock',
            image: 'assets/images/amazon-cloud.png',
            description:
                'Настраивайте, кто может просматривать и редактировать '
                'ваши файлы. Делитесь ссылками с друзьями и коллегами.',
          ),
          FeaturesCompanion.insert(
            title: 'Бесплатно до 1ТБ',
            iconName: 'sd_storage',
            image: 'assets/images/azure-cloud.png',
            description:
                'Бесплатный тариф включает до 1 ТБ места для долгосрочного '
                'хранения любых типов файлов.',
          ),
          FeaturesCompanion.insert(
            title: 'Синхронизация',
            iconName: 'sync',
            image: 'assets/images/google-cloud.png',
            description:
                'Информация синхронизируется между всеми вашими '
                'устройствами в реальном времени.',
          ),
        ]);

        batch.insertAll(galleryImages, [
          GalleryImagesCompanion.insert(
            imagePath: 'assets/images/cloud-storage.png',
          ),
          GalleryImagesCompanion.insert(
            imagePath: 'assets/images/amazon-cloud.png',
          ),
          GalleryImagesCompanion.insert(
            imagePath: 'assets/images/azure-cloud.png',
          ),
          GalleryImagesCompanion.insert(
            imagePath: 'assets/images/cloudflare-cloud.png',
          ),
          GalleryImagesCompanion.insert(
            imagePath: 'assets/images/google-cloud.png',
          ),
        ]);
      });
    },
  );
}
