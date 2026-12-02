import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final String createdBy;

  ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.createdBy,
  });

  static const Map<String, IconData> availableIcons = {
    'repair': Icons.handyman_rounded,
    'cleaning': Icons.cleaning_services_rounded,
    'electrical': Icons.electrical_services_rounded,
    'plumbing': Icons.plumbing_rounded,
    'it_support': Icons.computer_rounded,
    'design': Icons.design_services_rounded,
    'delivery': Icons.local_shipping_rounded,
    'consulting': Icons.support_agent_rounded,
  };

  static IconData getIconData(String key) {
    return availableIcons[key] ?? Icons.miscellaneous_services_rounded;
  }

  factory ServiceItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ServiceItem(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconName: data['iconName'] ?? 'repair',
      createdBy: data['createdBy'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'iconName': iconName,
      'createdBy': createdBy,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}