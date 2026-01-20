import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class AddMealScreen extends StatefulWidget {
  const AddMealScreen({super.key});

  @override
  State<AddMealScreen> createState() => _AddMealScreenState();
}

class _AddMealScreenState extends State<AddMealScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatsController = TextEditingController();
  String _selectedMealType = 'Breakfast';
  final TimeOfDay _selectedTime = TimeOfDay.now();

  @override
  void dispose() {
    _nameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatsController.dispose();
    super.dispose();
  }

  void _saveMeal() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop({
        'name': _nameController.text,
        'type': _selectedMealType,
        'time': _selectedTime.format(context),
        'calories': int.parse(_caloriesController.text),
        'protein': int.parse(_proteinController.text),
        'carbs': int.parse(_carbsController.text),
        'fats': int.parse(_fatsController.text),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Add New Meal',
            style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20)),
                child:
                    Icon(Icons.add_a_photo, size: 36, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 24),
            _label('Meal Name'),
            _field(_nameController, 'e.g., Grilled Chicken'),
            const SizedBox(height: 16),
            _label('Meal Type'),
            Wrap(
                spacing: 8,
                children: ['Breakfast', 'Lunch', 'Dinner', 'Snack']
                    .map((t) => ChoiceChip(
                          label: Text(t),
                          selected: t == _selectedMealType,
                          onSelected: (_) =>
                              setState(() => _selectedMealType = t),
                          selectedColor: AppColors.primary,
                          labelStyle: GoogleFonts.poppins(
                              color: t == _selectedMealType
                                  ? Colors.white
                                  : AppColors.textDark),
                        ))
                    .toList()),
            const SizedBox(height: 16),
            _label('Calories (kcal)'),
            _field(_caloriesController, '350', isNumber: true),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    _label('Protein (g)'),
                    _field(_proteinController, '0', isNumber: true)
                  ])),
              const SizedBox(width: 8),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    _label('Carbs (g)'),
                    _field(_carbsController, '0', isNumber: true)
                  ])),
              const SizedBox(width: 8),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    _label('Fats (g)'),
                    _field(_fatsController, '0', isNumber: true)
                  ])),
            ]),
            const SizedBox(height: 32),
            SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: _saveMeal,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16))),
                  child: Text('Save Meal',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white)),
                )),
          ],
        ),
      ),
    );
  }

  Widget _label(String t) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(t,
          style:
              GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)));
  Widget _field(TextEditingController c, String hint,
          {bool isNumber = false}) =>
      TextFormField(
        controller: c,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none)),
        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
      );
}
