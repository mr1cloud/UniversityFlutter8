// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:university_flutter_8/data/app_database.dart' as _i365;
import 'package:university_flutter_8/data/features_repository.dart' as _i780;
import 'package:university_flutter_8/pages/home/bloc/home_bloc.dart' as _i11;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i365.AppDatabase>(() => _i365.AppDatabase());
    gh.lazySingleton<_i780.FeaturesRepository>(
      () => _i780.FeaturesRepository(gh<_i365.AppDatabase>()),
    );
    gh.factory<_i11.HomeBloc>(
      () => _i11.HomeBloc(gh<_i780.FeaturesRepository>()),
    );
    return this;
  }
}
