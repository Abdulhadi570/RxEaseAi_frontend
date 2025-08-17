

class Prescription {
  final String id;
  final String patientId;
  final String doctorName;
  final String doctorSpecialty;
  final DateTime prescriptionDate;
  final DateTime? expiryDate;
  final String diagnosis;
  final List<PrescribedMedicine> medicines;
  final String? notes;
  final String? imageUrl;
  final PrescriptionStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  Prescription({
    required this.id,
    required this.patientId,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.prescriptionDate,
    this.expiryDate,
    required this.diagnosis,
    required this.medicines,
    this.notes,
    this.imageUrl,
    this.status = PrescriptionStatus.active,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Prescription.fromMap(Map<String, dynamic> map) {
    return Prescription(
      id: map['id'] ?? '',
      patientId: map['patientId'] ?? '',
      doctorName: map['doctorName'] ?? '',
      doctorSpecialty: map['doctorSpecialty'] ?? '',
      prescriptionDate: DateTime.parse(map['prescriptionDate'] ?? DateTime.now().toIso8601String()),
      expiryDate: map['expiryDate'] != null 
          ? DateTime.parse(map['expiryDate']) 
          : null,
      diagnosis: map['diagnosis'] ?? '',
      medicines: map['medicines'] != null 
          ? List<PrescribedMedicine>.from(
              map['medicines'].map((x) => PrescribedMedicine.fromMap(x)))
          : [],
      notes: map['notes'],
      imageUrl: map['imageUrl'],
      status: PrescriptionStatus.values.firstWhere(
        (e) => e.toString() == 'PrescriptionStatus.${map['status']}',
        orElse: () => PrescriptionStatus.active,
      ),
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'doctorName': doctorName,
      'doctorSpecialty': doctorSpecialty,
      'prescriptionDate': prescriptionDate.toIso8601String(),
      'expiryDate': expiryDate?.toIso8601String(),
      'diagnosis': diagnosis,
      'medicines': medicines.map((x) => x.toMap()).toList(),
      'notes': notes,
      'imageUrl': imageUrl,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Prescription copyWith({
    String? id,
    String? patientId,
    String? doctorName,
    String? doctorSpecialty,
    DateTime? prescriptionDate,
    DateTime? expiryDate,
    String? diagnosis,
    List<PrescribedMedicine>? medicines,
    String? notes,
    String? imageUrl,
    PrescriptionStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Prescription(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      doctorName: doctorName ?? this.doctorName,
      doctorSpecialty: doctorSpecialty ?? this.doctorSpecialty,
      prescriptionDate: prescriptionDate ?? this.prescriptionDate,
      expiryDate: expiryDate ?? this.expiryDate,
      diagnosis: diagnosis ?? this.diagnosis,
      medicines: medicines ?? this.medicines,
      notes: notes ?? this.notes,
      imageUrl: imageUrl ?? this.imageUrl,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Prescription(id: $id, patientId: $patientId, doctorName: $doctorName, doctorSpecialty: $doctorSpecialty, prescriptionDate: $prescriptionDate, expiryDate: $expiryDate, diagnosis: $diagnosis, medicines: $medicines, notes: $notes, imageUrl: $imageUrl, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Prescription &&
        other.id == id &&
        other.patientId == patientId &&
        other.doctorName == doctorName &&
        other.doctorSpecialty == doctorSpecialty &&
        other.prescriptionDate == prescriptionDate &&
        other.expiryDate == expiryDate &&
        other.diagnosis == diagnosis &&
        other.medicines == medicines &&
        other.notes == notes &&
        other.imageUrl == imageUrl &&
        other.status == status &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        patientId.hashCode ^
        doctorName.hashCode ^
        doctorSpecialty.hashCode ^
        prescriptionDate.hashCode ^
        expiryDate.hashCode ^
        diagnosis.hashCode ^
        medicines.hashCode ^
        notes.hashCode ^
        imageUrl.hashCode ^
        status.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}

class PrescribedMedicine {
  final String medicineId;
  final String medicineName;
  final String dosage;
  final String frequency;
  final String duration;
  final String instructions;
  final int quantity;
  final bool isActive;

  PrescribedMedicine({
    required this.medicineId,
    required this.medicineName,
    required this.dosage,
    required this.frequency,
    required this.duration,
    required this.instructions,
    required this.quantity,
    this.isActive = true,
  });

  factory PrescribedMedicine.fromMap(Map<String, dynamic> map) {
    return PrescribedMedicine(
      medicineId: map['medicineId'] ?? '',
      medicineName: map['medicineName'] ?? '',
      dosage: map['dosage'] ?? '',
      frequency: map['frequency'] ?? '',
      duration: map['duration'] ?? '',
      instructions: map['instructions'] ?? '',
      quantity: map['quantity'] ?? 0,
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'medicineId': medicineId,
      'medicineName': medicineName,
      'dosage': dosage,
      'frequency': frequency,
      'duration': duration,
      'instructions': instructions,
      'quantity': quantity,
      'isActive': isActive,
    };
  }

  PrescribedMedicine copyWith({
    String? medicineId,
    String? medicineName,
    String? dosage,
    String? frequency,
    String? duration,
    String? instructions,
    int? quantity,
    bool? isActive,
  }) {
    return PrescribedMedicine(
      medicineId: medicineId ?? this.medicineId,
      medicineName: medicineName ?? this.medicineName,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      duration: duration ?? this.duration,
      instructions: instructions ?? this.instructions,
      quantity: quantity ?? this.quantity,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'PrescribedMedicine(medicineId: $medicineId, medicineName: $medicineName, dosage: $dosage, frequency: $frequency, duration: $duration, instructions: $instructions, quantity: $quantity, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrescribedMedicine &&
        other.medicineId == medicineId &&
        other.medicineName == medicineName &&
        other.dosage == dosage &&
        other.frequency == frequency &&
        other.duration == duration &&
        other.instructions == instructions &&
        other.quantity == quantity &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return medicineId.hashCode ^
        medicineName.hashCode ^
        dosage.hashCode ^
        frequency.hashCode ^
        duration.hashCode ^
        instructions.hashCode ^
        quantity.hashCode ^
        isActive.hashCode;
  }
}

enum PrescriptionStatus {
  active,
  completed,
  expired,
  cancelled,
}