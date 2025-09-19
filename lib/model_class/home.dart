class RegistrationModel {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String dob;
  final String gender;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String postalCode;
  final String hearAboutUs;
  final bool receiveUpdates;
  final bool termsAccepted;
  final String dateSigned;

  RegistrationModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.hearAboutUs,
    required this.receiveUpdates,
    required this.termsAccepted,
    required this.dateSigned,
  });

  // Convert to JSON for API calls
  Map<String, dynamic> toJson() => {
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
    "phone": phone,
    "dob": dob,
    "gender": gender,
    "addressLine1": addressLine1,
    "addressLine2": addressLine2,
    "city": city,
    "state": state,
    "postalCode": postalCode,
    "hearAboutUs": hearAboutUs,
    "receiveUpdates": receiveUpdates,
    "termsAccepted": termsAccepted,
    "dateSigned": dateSigned,
  };

  // Create from JSON response
  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    return RegistrationModel(
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      dob: json['dob'] ?? '',
      gender: json['gender'] ?? 'Male',
      addressLine1: json['addressLine1'] ?? '',
      addressLine2: json['addressLine2'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      postalCode: json['postalCode'] ?? '',
      hearAboutUs: json['hearAboutUs'] ?? '',
      receiveUpdates: json['receiveUpdates'] ?? false,
      termsAccepted: json['termsAccepted'] ?? false,
      dateSigned: json['dateSigned'] ?? '',
    );
  }
  @override
  String toString() => 'Registration: $firstName $lastName ($email)';

  // Copy with method for easy updates
  RegistrationModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? dob,
    String? gender,
    String? addressLine1,
    String? addressLine2,
    String? city,
    String? state,
    String? postalCode,
    String? hearAboutUs,
    bool? receiveUpdates,
    bool? termsAccepted,
    String? dateSigned,
  }) {
    return RegistrationModel(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      dob: dob ?? this.dob,
      gender: gender ?? this.gender,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      hearAboutUs: hearAboutUs ?? this.hearAboutUs,
      receiveUpdates: receiveUpdates ?? this.receiveUpdates,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      dateSigned: dateSigned ?? this.dateSigned,
    );
  }
}