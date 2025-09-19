
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../auth_services/form_services.dart';
import '../model_class/home.dart';


class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {

  final _formKey = GlobalKey<FormState>();


  final ApiService _apiService = ApiService();


  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dobController = TextEditingController();
  final _address1Controller = TextEditingController();
  final _address2Controller = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _postalController = TextEditingController();
  final _hearAboutController = TextEditingController();


  String _selectedGender = "Male";
  bool _receiveUpdates = false;
  bool _termsAccepted = false;
  bool _isLoading = false;
  final List<String> countries = [
    "United States",
    "Canada",
    "United Kingdom",
    "Australia",
    "Germany",
    "France",
    "India",
    "Japan",
    "Brazil",
    "China",

  ];

  @override
  void initState() {
    super.initState();
    _dobController.text = DateFormat('yyyy-MM-dd').format(DateTime.now().subtract(const Duration(days: 7300)));
  }



  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 7300)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'Select Date of Birth',
    );

    if (picked != null) {
      _dobController.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  void _onGenderChanged(String? value) {
    if (value != null) {
      setState(() => _selectedGender = value);
    }
  }

  void _onReceiveUpdatesChanged(bool? value) {
    setState(() => _receiveUpdates = value ?? false);
  }

  void _onTermsChanged(bool? value) {
    setState(() => _termsAccepted = value ?? false);
  }



  Future<void> _submitForm() async {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      _showMessage("Please fill all required fields", isError: true);
      return;
    }

    if (!_termsAccepted) {
      _showMessage("Please accept terms and conditions", isError: true);
      return;
    }

    // Create registration model
    final registration = RegistrationModel(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      dob: _dobController.text,

      gender: _selectedGender,
      addressLine1: _address1Controller.text.trim(),
      addressLine2: _address2Controller.text.trim(),
      city: _cityController.text.trim(),
      state: _stateController.text.trim(),
      postalCode: _postalController.text.trim(),
      hearAboutUs: _hearAboutController.text.trim(),
      receiveUpdates: _receiveUpdates,
      termsAccepted: _termsAccepted,
      dateSigned: DateFormat('yyyy-MM-dd').format(DateTime.now()),
    );

    // Submit to API
    setState(() => _isLoading = true);

    final response = await _apiService.submitRegistration(registration);

    setState(() => _isLoading = false);

    // Handle response
    if (response.success) {
      final data = response.data!;
      _showMessage(
        "Registration successful!\nID: ${data['registrationNumber']}\nStatus: ${data['status']}",
        isError: false,
      );
      _clearForm();
    } else {
      _showMessage(response.error ?? "Unknown error occurred", isError: true);
    }
  }

  // ===== UTILITY METHODS =====

  void _showMessage(String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isError ? " $message" : " $message"),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _clearForm() {
    _formKey.currentState!.reset();
    _firstNameController.clear();
    _lastNameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _dobController.clear();
    _address1Controller.clear();
    _address2Controller.clear();
    _cityController.clear();
    _stateController.clear();
    _postalController.clear();
    _hearAboutController.clear();

    setState(() {
      _selectedGender = "Male";
      _receiveUpdates = false;
      _termsAccepted = false;
    });
  }

  void fillSampleData() {
    _firstNameController.text = "John";
    _lastNameController.text = "Doe";
    _emailController.text = "john.doe@email.com";
    _phoneController.text = "1234567890";
    _dobController.text = "1990-01-15";
    _address1Controller.text = "123 Main Street";
    _address2Controller.text = "Apartment 4B";
    _cityController.text = "Sample City";
    _stateController.text = "Sample State";
    _postalController.text = "12345";
    _hearAboutController.text = "Google search";

    setState(() {
      _selectedGender = "Male";
      _receiveUpdates = true;
      _termsAccepted = true;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: customAppBar(),
      body: preBody(),
    );
  }

  PreferredSizeWidget customAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      title: const Text("Registration",style: TextStyle(color: Colors.black),),

      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh,color: Colors.black,),
          onPressed: _clearForm,
          tooltip: 'Clear Form',
        ),
      ],
    );
  }

  Widget preBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            preHeader(),
            const SizedBox(height: 20),
            PersonalInfoSection(),
            const SizedBox(height: 20),
            AddressSection(),
            const SizedBox(height: 20),
            AdditionalInfoSection(),
            const SizedBox(height: 30),
            SubmitButton(),
            const SizedBox(height: 20),
            if (!_isLoading) TestButtons(),
          ],
        ),
      ),
    );
  }

  Widget preHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: const Column(
        children: [
          Icon(Icons.medical_services, size: 50, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            " Registration Form",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            "Please fill out all required information accurately",
            style: TextStyle(color: Colors.grey, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget PersonalInfoSection() {
    return buildSection(
      "Personal Information",
      Icons.person,
      [
        Row(
          children: [
            Expanded(child: _buildTextField(_firstNameController, "First Name", required: true)),
            const SizedBox(width: 12),
            Expanded(child: _buildTextField(_lastNameController, "Last Name", required: true)),
          ],
        ),
        _buildTextField(_emailController, "Email Address", required: true, keyboardType: TextInputType.emailAddress),
        _buildTextField(_phoneController, "Phone Number", required: true, keyboardType: TextInputType.phone),
        _buildDateField(),
        _buildGenderField(),
      ],
    );
  }

  Widget AddressSection() {
    return buildSection(
      "Address Information",
      Icons.location_on,
      [
        _buildTextField(_address1Controller, "Address Line 1", required: true),
        _buildTextField(_address2Controller, "Address Line 2"),
        Row(
          children: [
            Expanded(child: _buildTextField(_cityController, "City", required: true)),
            const SizedBox(width: 12),
            Expanded(child: _buildTextField(_stateController, "State", required: true)),
          ],
        ),

        _buildTextField(_postalController, "Postal Code", required: true),
      ],
    );
  }

  Widget AdditionalInfoSection() {
    return buildSection(
      "Additional Information",
      Icons.info,
      [
        _buildTextField(_hearAboutController, "How did you hear about us?", maxLines: 3),
        _buildReceiveUpdatesField(),
        _buildTermsField(),
      ],
    );
  }

  Widget buildSection(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.black, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label, {
        bool required = false,
        TextInputType? keyboardType,
        int? maxLines,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines ?? 1,
        decoration: InputDecoration(
          labelText: required ? "$label *" : label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[50],
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        validator: required
            ? (v) => v!.trim().isEmpty ? "This field is required" : null
            : null,
      ),
    );
  }

  Widget _buildDateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: _dobController,
        decoration: InputDecoration(
          labelText: "Date of Birth *",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[50],
          suffixIcon: IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: _selectDate,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        readOnly: true,
        validator: (v) => v!.isEmpty ? "Date of birth is required" : null,
      ),
    );
  }

  Widget _buildGenderField() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[50],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Gender *", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: RadioListTile<String>(
                  title: const Text("Male"),
                  value: "Male",
                  groupValue: _selectedGender,
                  onChanged: _onGenderChanged,
                  dense: true,
                ),
              ),
              Expanded(
                child: RadioListTile<String>(
                  title: const Text("Female"),
                  value: "Female",
                  groupValue: _selectedGender,
                  onChanged: _onGenderChanged,
                  dense: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReceiveUpdatesField() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[50],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Receive Updates", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: RadioListTile<bool>(
                  title: const Text("Yes"),
                  value: true,
                  groupValue: _receiveUpdates,
                  onChanged: _onReceiveUpdatesChanged,
                  dense: true,
                ),
              ),
              Expanded(
                child: RadioListTile<bool>(
                  title: const Text("No"),
                  value: false,
                  groupValue: _receiveUpdates,
                  onChanged: _onReceiveUpdatesChanged,
                  dense: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTermsField() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: _termsAccepted ? Colors.green : Colors.red),
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey[50],
      ),
      child: CheckboxListTile(
        title: const Text("Terms and Conditions *"),
        subtitle: const Text("I agree to the terms and conditions"),
        value: _termsAccepted,
        onChanged: _onTermsChanged,
        controlAffinity: ListTileControlAffinity.leading,
        dense: true,
      ),
    );
  }

  Widget SubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : _submitForm,
        icon: _isLoading
            ? const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
        )
            : const Icon(Icons.send_rounded),
        label: Text(_isLoading ? "Submitting..." : "Submit Registration"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[600],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
        ),
      ),
    );
  }

  Widget TestButtons() {
    return Column(
      children: [
        const Divider(thickness: 2),
        const SizedBox(height: 10),
        const Text(
          "Test Options",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: fillSampleData,
                icon: const Icon(Icons.auto_fix_high),
                label: const Text("Fill Sample Data"),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _clearForm,
                icon: const Icon(Icons.clear_all),
                label: const Text("Clear Form"),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          "Test emails: 'error@test.com' (error), 'invalid' (validation error)",
          style: TextStyle(fontSize: 12, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }


  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _address1Controller.dispose();
    _address2Controller.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalController.dispose();
    _hearAboutController.dispose();
    super.dispose();
  }

}