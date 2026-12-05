// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FeaturesTable extends Features
    with TableInfo<$FeaturesTable, FeatureRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeaturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
    'image',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    iconName,
    image,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'features';
  @override
  VerificationContext validateIntegrity(
    Insertable<FeatureRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    } else if (isInserting) {
      context.missing(_iconNameMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    } else if (isInserting) {
      context.missing(_imageMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FeatureRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FeatureRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $FeaturesTable createAlias(String alias) {
    return $FeaturesTable(attachedDatabase, alias);
  }
}

class FeatureRow extends DataClass implements Insertable<FeatureRow> {
  final int id;
  final String title;
  final String iconName;
  final String image;
  final String description;
  const FeatureRow({
    required this.id,
    required this.title,
    required this.iconName,
    required this.image,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['icon_name'] = Variable<String>(iconName);
    map['image'] = Variable<String>(image);
    map['description'] = Variable<String>(description);
    return map;
  }

  FeaturesCompanion toCompanion(bool nullToAbsent) {
    return FeaturesCompanion(
      id: Value(id),
      title: Value(title),
      iconName: Value(iconName),
      image: Value(image),
      description: Value(description),
    );
  }

  factory FeatureRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FeatureRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      iconName: serializer.fromJson<String>(json['iconName']),
      image: serializer.fromJson<String>(json['image']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'iconName': serializer.toJson<String>(iconName),
      'image': serializer.toJson<String>(image),
      'description': serializer.toJson<String>(description),
    };
  }

  FeatureRow copyWith({
    int? id,
    String? title,
    String? iconName,
    String? image,
    String? description,
  }) => FeatureRow(
    id: id ?? this.id,
    title: title ?? this.title,
    iconName: iconName ?? this.iconName,
    image: image ?? this.image,
    description: description ?? this.description,
  );
  FeatureRow copyWithCompanion(FeaturesCompanion data) {
    return FeatureRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      image: data.image.present ? data.image.value : this.image,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FeatureRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('iconName: $iconName, ')
          ..write('image: $image, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, iconName, image, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FeatureRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.iconName == this.iconName &&
          other.image == this.image &&
          other.description == this.description);
}

class FeaturesCompanion extends UpdateCompanion<FeatureRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> iconName;
  final Value<String> image;
  final Value<String> description;
  const FeaturesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.iconName = const Value.absent(),
    this.image = const Value.absent(),
    this.description = const Value.absent(),
  });
  FeaturesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String iconName,
    required String image,
    required String description,
  }) : title = Value(title),
       iconName = Value(iconName),
       image = Value(image),
       description = Value(description);
  static Insertable<FeatureRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? iconName,
    Expression<String>? image,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (iconName != null) 'icon_name': iconName,
      if (image != null) 'image': image,
      if (description != null) 'description': description,
    });
  }

  FeaturesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? iconName,
    Value<String>? image,
    Value<String>? description,
  }) {
    return FeaturesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      iconName: iconName ?? this.iconName,
      image: image ?? this.image,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeaturesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('iconName: $iconName, ')
          ..write('image: $image, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

class $GalleryImagesTable extends GalleryImages
    with TableInfo<$GalleryImagesTable, GalleryImageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GalleryImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, imagePath];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gallery_images';
  @override
  VerificationContext validateIntegrity(
    Insertable<GalleryImageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GalleryImageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GalleryImageRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      )!,
    );
  }

  @override
  $GalleryImagesTable createAlias(String alias) {
    return $GalleryImagesTable(attachedDatabase, alias);
  }
}

class GalleryImageRow extends DataClass implements Insertable<GalleryImageRow> {
  final int id;
  final String imagePath;
  const GalleryImageRow({required this.id, required this.imagePath});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['image_path'] = Variable<String>(imagePath);
    return map;
  }

  GalleryImagesCompanion toCompanion(bool nullToAbsent) {
    return GalleryImagesCompanion(id: Value(id), imagePath: Value(imagePath));
  }

  factory GalleryImageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GalleryImageRow(
      id: serializer.fromJson<int>(json['id']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'imagePath': serializer.toJson<String>(imagePath),
    };
  }

  GalleryImageRow copyWith({int? id, String? imagePath}) => GalleryImageRow(
    id: id ?? this.id,
    imagePath: imagePath ?? this.imagePath,
  );
  GalleryImageRow copyWithCompanion(GalleryImagesCompanion data) {
    return GalleryImageRow(
      id: data.id.present ? data.id.value : this.id,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GalleryImageRow(')
          ..write('id: $id, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, imagePath);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GalleryImageRow &&
          other.id == this.id &&
          other.imagePath == this.imagePath);
}

class GalleryImagesCompanion extends UpdateCompanion<GalleryImageRow> {
  final Value<int> id;
  final Value<String> imagePath;
  const GalleryImagesCompanion({
    this.id = const Value.absent(),
    this.imagePath = const Value.absent(),
  });
  GalleryImagesCompanion.insert({
    this.id = const Value.absent(),
    required String imagePath,
  }) : imagePath = Value(imagePath);
  static Insertable<GalleryImageRow> custom({
    Expression<int>? id,
    Expression<String>? imagePath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (imagePath != null) 'image_path': imagePath,
    });
  }

  GalleryImagesCompanion copyWith({Value<int>? id, Value<String>? imagePath}) {
    return GalleryImagesCompanion(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GalleryImagesCompanion(')
          ..write('id: $id, ')
          ..write('imagePath: $imagePath')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FeaturesTable features = $FeaturesTable(this);
  late final $GalleryImagesTable galleryImages = $GalleryImagesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [features, galleryImages];
}

typedef $$FeaturesTableCreateCompanionBuilder = FeaturesCompanion Function({
  Value<int> id,
  required String title,
  required String iconName,
  required String image,
  required String description,
});
typedef $$FeaturesTableUpdateCompanionBuilder = FeaturesCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> iconName,
  Value<String> image,
  Value<String> description,
});

class $$FeaturesTableFilterComposer
    extends Composer<_$AppDatabase, $FeaturesTable> {
  $$FeaturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FeaturesTableOrderingComposer
    extends Composer<_$AppDatabase, $FeaturesTable> {
  $$FeaturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FeaturesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeaturesTable> {
  $$FeaturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<String> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$FeaturesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeaturesTable,
          FeatureRow,
          $$FeaturesTableFilterComposer,
          $$FeaturesTableOrderingComposer,
          $$FeaturesTableAnnotationComposer,
          $$FeaturesTableCreateCompanionBuilder,
          $$FeaturesTableUpdateCompanionBuilder,
          (
            FeatureRow,
            BaseReferences<_$AppDatabase, $FeaturesTable, FeatureRow>,
          ),
          FeatureRow,
          PrefetchHooks Function()
        > {
  $$FeaturesTableTableManager(_$AppDatabase db, $FeaturesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeaturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeaturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeaturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<String> image = const Value.absent(),
                Value<String> description = const Value.absent(),
              }) => FeaturesCompanion(
                id: id,
                title: title,
                iconName: iconName,
                image: image,
                description: description,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String iconName,
                required String image,
                required String description,
              }) => FeaturesCompanion.insert(
                id: id,
                title: title,
                iconName: iconName,
                image: image,
                description: description,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FeaturesTable, FeatureRow>(table),
                  BaseReferences<_$AppDatabase, $FeaturesTable, FeatureRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FeaturesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeaturesTable,
      FeatureRow,
      $$FeaturesTableFilterComposer,
      $$FeaturesTableOrderingComposer,
      $$FeaturesTableAnnotationComposer,
      $$FeaturesTableCreateCompanionBuilder,
      $$FeaturesTableUpdateCompanionBuilder,
      (FeatureRow, BaseReferences<_$AppDatabase, $FeaturesTable, FeatureRow>),
      FeatureRow,
      PrefetchHooks Function()
    >;
typedef $$GalleryImagesTableCreateCompanionBuilder =
    GalleryImagesCompanion Function({Value<int> id, required String imagePath});
typedef $$GalleryImagesTableUpdateCompanionBuilder =
    GalleryImagesCompanion Function({Value<int> id, Value<String> imagePath});

class $$GalleryImagesTableFilterComposer
    extends Composer<_$AppDatabase, $GalleryImagesTable> {
  $$GalleryImagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GalleryImagesTableOrderingComposer
    extends Composer<_$AppDatabase, $GalleryImagesTable> {
  $$GalleryImagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GalleryImagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GalleryImagesTable> {
  $$GalleryImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);
}

class $$GalleryImagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GalleryImagesTable,
          GalleryImageRow,
          $$GalleryImagesTableFilterComposer,
          $$GalleryImagesTableOrderingComposer,
          $$GalleryImagesTableAnnotationComposer,
          $$GalleryImagesTableCreateCompanionBuilder,
          $$GalleryImagesTableUpdateCompanionBuilder,
          (
            GalleryImageRow,
            BaseReferences<_$AppDatabase, $GalleryImagesTable, GalleryImageRow>,
          ),
          GalleryImageRow,
          PrefetchHooks Function()
        > {
  $$GalleryImagesTableTableManager(_$AppDatabase db, $GalleryImagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GalleryImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GalleryImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GalleryImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> imagePath = const Value.absent(),
          }) => GalleryImagesCompanion(id: id, imagePath: imagePath),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String imagePath,
          }) => GalleryImagesCompanion.insert(id: id, imagePath: imagePath),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GalleryImagesTable, GalleryImageRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $GalleryImagesTable,
                    GalleryImageRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GalleryImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GalleryImagesTable,
      GalleryImageRow,
      $$GalleryImagesTableFilterComposer,
      $$GalleryImagesTableOrderingComposer,
      $$GalleryImagesTableAnnotationComposer,
      $$GalleryImagesTableCreateCompanionBuilder,
      $$GalleryImagesTableUpdateCompanionBuilder,
      (
        GalleryImageRow,
        BaseReferences<_$AppDatabase, $GalleryImagesTable, GalleryImageRow>,
      ),
      GalleryImageRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FeaturesTableTableManager get features =>
      $$FeaturesTableTableManager(_db, _db.features);
  $$GalleryImagesTableTableManager get galleryImages =>
      $$GalleryImagesTableTableManager(_db, _db.galleryImages);
}
