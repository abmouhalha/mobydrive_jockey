import '../entities/mission.dart';
import '../repositories/radar_repository.dart';

class GetNearbyMissions {
  final RadarRepository repository;

  GetNearbyMissions(this.repository);

  Future<List<Mission>> call(double lat, double lng, double radiusKm) {
    return repository.getNearbyMissions(lat, lng, radiusKm);
  }
}
