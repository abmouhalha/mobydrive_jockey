import 'package:flutter_bloc/flutter_bloc.dart';
import 'radar_event.dart';
import 'radar_state.dart';
import '../../domain/entities/mission.dart';

class RadarBloc extends Bloc<RadarEvent, RadarState> {
  RadarBloc() : super(RadarInitial()) {
    on<FetchNearbyMissionsEvent>(_onFetchMissions);
    on<SwipeAcceptMissionEvent>(_onAcceptMission);
  }

  Future<void> _onFetchMissions(FetchNearbyMissionsEvent event, Emitter<RadarState> emit) async {
    emit(RadarLoading());
    await Future.delayed(const Duration(seconds: 1)); // Simulation API
    
    final mockMissions = [
      const Mission(id: "M-001", type: "RECHARGE", payoutAmount: 25.0, distanceKm: 0.8, vehicleModel: "TESLA MODEL 3", isUrgent: true),
      const Mission(id: "M-002", type: "CONVOY", payoutAmount: 150.0, distanceKm: 3.2, vehicleModel: "TESLA MODEL Y", isUrgent: false),
      const Mission(id: "M-003", type: "WASH", payoutAmount: 40.0, distanceKm: 1.5, vehicleModel: "TESLA MODEL 3", isUrgent: false),
    ];
    emit(RadarLoaded(mockMissions));
  }

  Future<void> _onAcceptMission(SwipeAcceptMissionEvent event, Emitter<RadarState> emit) async {
    // Logique pour verrouiller la mission via UseCase
    add(FetchNearbyMissionsEvent());
  }
}
