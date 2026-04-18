import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/radar_bloc.dart';
import '../bloc/radar_event.dart';
import '../bloc/radar_state.dart';
import '../../domain/entities/mission.dart';

class RadarPage extends StatelessWidget {
  const RadarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RadarBloc()..add(FetchNearbyMissionsEvent()),
      child: Scaffold(
        backgroundColor: const Color(0xFF050505), // Deep Black absolu
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "RADAR ACTIF",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 3, // Plus de respiration
              fontSize: 14,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.tune, color: Colors.greenAccent),
              splashRadius: 24, // Touch target optimisé
              onTap: () => HapticFeedback.lightImpact(), // Retour physique
            ),
          ],
        ),
        body: BlocBuilder<RadarBloc, RadarState>(
          builder: (context, state) {
            // Utilisation du pattern matching (Dart 3 style) pour plus de propreté
            if (state is RadarLoading) return const _RadarScanner();
            if (state is RadarLoaded) return _MissionList(missions: state.missions);
            if (state is RadarError) return _ErrorView(message: state.message);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 🚀 WIDGETS EXTRAITS (Performances maximales avec 'const')
// -----------------------------------------------------------------------------

class _MissionList extends StatelessWidget {
  final List<Mission> missions;
  const _MissionList({required this.missions});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      physics: const BouncingScrollPhysics(), // Scroll fluide style iOS
      itemCount: missions.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        // Animation d'entrée en cascade implicite
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300 + (index * 100)),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 50 * (1 - value)),
              child: Opacity(opacity: value, child: child),
            );
          },
          child: _MissionCard(mission: missions[index]),
        );
      },
    );
  }
}

class _RadarScanner extends StatelessWidget {
  const _RadarScanner();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Effet de lueur (Glow) sur le loader
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.greenAccent.withOpacity(0.2), blurRadius: 30, spreadRadius: 5),
              ],
            ),
            child: const CircularProgressIndicator(
              color: Colors.greenAccent,
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            "SCANNING ZONE...",
            style: TextStyle(color: Colors.greenAccent, letterSpacing: 4, fontSize: 12, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(message, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
    );
  }
}

class _MissionCard extends StatelessWidget {
  final Mission mission;
  const _MissionCard({required this.mission});

  @override
  Widget build(BuildContext context) {
    final isUrgent = mission.isUrgent;
    final accentColor = isUrgent ? Colors.orangeAccent : Colors.greenAccent;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111111), // Un gris très profond
        borderRadius: BorderRadius.circular(24), // Coins plus ronds (tendance 2024)
        border: Border.all(color: isUrgent ? accentColor.withOpacity(0.5) : Colors.white10),
        // Ajout de profondeur avec un BoxShadow subtil
        boxShadow: isUrgent
            ? [BoxShadow(color: accentColor.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 4))]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          splashColor: accentColor.withOpacity(0.1),
          highlightColor: accentColor.withOpacity(0.05),
          onTap: () {
            HapticFeedback.mediumImpact(); // Sensation de "clic" physique
            // Action d'ouverture des détails
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                _buildIconBadge(isUrgent, accentColor),
                const SizedBox(width: 16),
                Expanded(child: _buildMissionDetails(accentColor)),
                _buildPayoutBadge(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconBadge(bool isUrgent, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: accentColor.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        mission.type == 'RECHARGE' ? Icons.bolt_rounded : Icons.directions_car_rounded,
        color: accentColor,
        size: 24,
      ),
    );
  }

  Widget _buildMissionDetails(Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (mission.isUrgent) ...[
          Text(
            "URGENT",
            style: TextStyle(color: accentColor, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5),
          ),
          const SizedBox(height: 4),
        ],
        Text(
          mission.vehicleModel,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: -0.5),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.location_on_rounded, color: Colors.white38, size: 14),
            const SizedBox(width: 4),
            Text(
              "${mission.distanceKm} km",
              style: const TextStyle(color: Colors.white54, fontSize: 13, fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 12),
            Container(width: 4, height: 4, decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle)),
            const SizedBox(width: 12),
            Text(
              mission.type,
              style: const TextStyle(color: Colors.white54, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildPayoutBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.greenAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.greenAccent.withOpacity(0.2)),
      ),
      child: Text(
        "+${mission.payoutAmount.toInt()} MAD",
        style: const TextStyle(color: Colors.greenAccent, fontSize: 16, fontWeight: FontWeight.w900),
      ),
    );
  }
}