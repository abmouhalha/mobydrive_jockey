import 'package:equatable/equatable.dart';

abstract class RadarEvent extends Equatable {
  const RadarEvent();
  @override
  List<Object> get props => [];
}

class FetchNearbyMissionsEvent extends RadarEvent {}
class SwipeAcceptMissionEvent extends RadarEvent {
  final String missionId;
  const SwipeAcceptMissionEvent(this.missionId);
  @override
  List<Object> get props => [missionId];
}
