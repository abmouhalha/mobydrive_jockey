import '../entities/mission.dart';

abstract class RadarRepository {
  Future<List<Mission>> getNearbyMissions(double lat, double lng, double radiusKm);
  Future<bool> acceptMission(String missionId);
}
