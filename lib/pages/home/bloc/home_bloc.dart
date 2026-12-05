import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/features_repository.dart';
import '../../../models/feature.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repository) : super(const HomeInitial()) {
    on<LoadFeaturesEvent>(_onLoadFeatures);
  }

  final FeaturesRepository _repository;

  Future<void> _onLoadFeatures(
    LoadFeaturesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      final features = await _repository.fetchFeatures();
      final images = await _repository.fetchGalleryImages();
      emit(HomeLoaded(features: features, images: images));
    } catch (e) {
      debugPrint('Ошибка загрузки данных: $e');
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}
