import 'package:equatable/equatable.dart';

class Mission extends Equatable {
  final String id;
  final String type;
  final double payoutAmount;
  final double distanceKm;
  final bool isUrgent;
  final String vehicleModel;

  const Mission({
    required this.id,
    required this.type,
    required this.payoutAmount,
    required this.distanceKm,
    this.isUrgent = false,
    required this.vehicleModel,
  });

  @override
  List<Object?> get props => [id, type, payoutAmount, distanceKm, isUrgent, vehicleModel];
}
