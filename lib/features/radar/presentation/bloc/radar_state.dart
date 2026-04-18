import 'package:equatable/equatable.dart';
import '../../domain/entities/mission.dart';

abstract class RadarState extends Equatable {
  const RadarState();
  @override
  List<Object> get props => [];
}

class RadarInitial extends RadarState {}
class RadarLoading extends RadarState {}
class RadarLoaded extends RadarState {
  final List<Mission> missions;
  const RadarLoaded(this.missions);
  @override
  List<Object> get props => [missions];
}
class RadarError extends RadarState {
  final String message;
  const RadarError(this.message);
  @override
  List<Object> get props => [message];
}
