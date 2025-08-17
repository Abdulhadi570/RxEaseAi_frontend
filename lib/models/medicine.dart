class Medicine {
  final String id;
  final String name;
  final String genericName;
  final String dosage;
  final String form;
  final String manufacturer;
  final String? description;
  final List<String>? sideEffects;
  final List<String>? interactions;
  final String? imageUrl;
  final double? price;
  final bool isPrescriptionRequired;
  final DateTime createdAt;
  final DateTime updatedAt;

  Medicine({
    required this.id,
    required this.name,
    required this.genericName,
    required this.dosage,
    required this.form,
    required this.manufacturer,
    this.description,
    this.sideEffects,
    this.interactions,
    this.imageUrl,
    this.price,
    this.isPrescriptionRequired = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      genericName: map['genericName'] ?? '',
      dosage: map['dosage'] ?? '',
      form: map['form'] ?? '',
      manufacturer: map['manufacturer'] ?? '',
      description: map['description'],
      sideEffects: map['sideEffects'] != null 
          ? List<String>.from(map['sideEffects']) 
          : null,
      interactions: map['interactions'] != null 
          ? List<String>.from(map['interactions']) 
          : null,
      imageUrl: map['imageUrl'],
      price: map['price']?.toDouble(),
      isPrescriptionRequired: map['isPrescriptionRequired'] ?? false,
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'genericName': genericName,
      'dosage': dosage,
      'form': form,
      'manufacturer': manufacturer,
      'description': description,
      'sideEffects': sideEffects,
      'interactions': interactions,
      'imageUrl': imageUrl,
      'price': price,
      'isPrescriptionRequired': isPrescriptionRequired,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  Medicine copyWith({
    String? id,
    String? name,
    String? genericName,
    String? dosage,
    String? form,
    String? manufacturer,
    String? description,
    List<String>? sideEffects,
    List<String>? interactions,
    String? imageUrl,
    double? price,
    bool? isPrescriptionRequired,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Medicine(
      id: id ?? this.id,
      name: name ?? this.name,
      genericName: genericName ?? this.genericName,
      dosage: dosage ?? this.dosage,
      form: form ?? this.form,
      manufacturer: manufacturer ?? this.manufacturer,
      description: description ?? this.description,
      sideEffects: sideEffects ?? this.sideEffects,
      interactions: interactions ?? this.interactions,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      isPrescriptionRequired: isPrescriptionRequired ?? this.isPrescriptionRequired,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Medicine(id: $id, name: $name, genericName: $genericName, dosage: $dosage, form: $form, manufacturer: $manufacturer, description: $description, sideEffects: $sideEffects, interactions: $interactions, imageUrl: $imageUrl, price: $price, isPrescriptionRequired: $isPrescriptionRequired, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Medicine &&
        other.id == id &&
        other.name == name &&
        other.genericName == genericName &&
        other.dosage == dosage &&
        other.form == form &&
        other.manufacturer == manufacturer &&
        other.description == description &&
        other.sideEffects == sideEffects &&
        other.interactions == interactions &&
        other.imageUrl == imageUrl &&
        other.price == price &&
        other.isPrescriptionRequired == isPrescriptionRequired &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        genericName.hashCode ^
        dosage.hashCode ^
        form.hashCode ^
        manufacturer.hashCode ^
        description.hashCode ^
        sideEffects.hashCode ^
        interactions.hashCode ^
        imageUrl.hashCode ^
        price.hashCode ^
        isPrescriptionRequired.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}