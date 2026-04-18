import '../../domain/entities/mission.dart';

class MissionModel extends Mission {
  const MissionModel({
    required super.id,
    required super.type,
    required super.payoutAmount,
    required super.distanceKm,
    super.isUrgent,
    required super.vehicleModel,
  });

  factory MissionModel.fromJson(Map<String, dynamic> json) {
    return MissionModel(
      id: json['id'],
      type: json['type'],
      payoutAmount: (json['payoutAmount'] as num).toDouble(),
      distanceKm: (json['distanceKm'] as num).toDouble(),
      isUrgent: json['isUrgent'] ?? false,
      vehicleModel: json['vehicleModel'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'payoutAmount': payoutAmount,
      'distanceKm': distanceKm,
      'isUrgent': isUrgent,
      'vehicleModel': vehicleModel,
    };
  }
}
