import 'dart:convert';

class Medicine {
  final String id;
  final String name;
  final String dosage;
  final DateTime expiryDate;
  int quantity;

  Medicine({
    required this.id,
    required this.name,
    required this.dosage,
    required this.expiryDate,
    required this.quantity,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: json['id'],
      name: json['name'],
      dosage: json['dosage'],
      expiryDate: DateTime.parse(json['expiryDate']),
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'expiryDate': expiryDate.toIso8601String(),
      'quantity': quantity,
    };
  }

  static List<Medicine> decodeList(String medicines) =>
      (json.decode(medicines) as List<dynamic>)
          .map<Medicine>((e) => Medicine.fromJson(e))
          .toList();

  static String encodeList(List<Medicine> medicines) => json.encode(
    medicines.map((e) => e.toJson()).toList(),
  );
}
