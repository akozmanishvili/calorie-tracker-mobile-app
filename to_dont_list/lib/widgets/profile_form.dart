import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/user_peofile.dart';

typedef ProfileCalculatedCallback = Function(UserProfile profile);

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key, required this.onProfileCalculated});

  final ProfileCalculatedCallback onProfileCalculated;

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  Sex _selectedSex = Sex.male;
  String _errorText = "";

  void _handleCalculate() {
    final weight = double.tryParse(_weightController.text);
    final height = double.tryParse(_heightController.text);
    final age = int.tryParse(_ageController.text);

    if (weight == null || height == null || age == null) {
      setState(() {
        _errorText = "Please enter valid numbers for all fields";
      });
      return;
    }

    final profile = UserProfile(
      weightKg: weight,
      heightCm: height,
      age: age,
      sex: _selectedSex,
    );

    widget.onProfileCalculated(profile);
  }

  // Rounded outlined input with an icon and a unit on the right.
  Widget _numberField({
    required Key key,
    required TextEditingController controller,
    required String label,
    required String unit,
    required IconData icon,
  }) {
    return TextField(
      key: key,
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        suffixText: unit,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Scrollable so the keyboard never causes an overflow on small phones.
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Center(
            child: CircleAvatar(
              radius: 28,
              backgroundColor: scheme.primaryContainer,
              child: Icon(Icons.local_fire_department,
                  size: 32, color: scheme.primary),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Welcome!',
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Enter your details to find your daily calories.',
            textAlign: TextAlign.center,
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Card(
            elevation: 0,
            margin: EdgeInsets.zero,
            color: scheme.surfaceContainerLow,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _numberField(
                    key: const Key("WeightField"),
                    controller: _weightController,
                    label: "Weight",
                    unit: "kg",
                    icon: Icons.monitor_weight_outlined,
                  ),
                  const SizedBox(height: 12),
                  _numberField(
                    key: const Key("HeightField"),
                    controller: _heightController,
                    label: "Height",
                    unit: "cm",
                    icon: Icons.height,
                  ),
                  const SizedBox(height: 12),
                  _numberField(
                    key: const Key("AgeField"),
                    controller: _ageController,
                    label: "Age",
                    unit: "years",
                    icon: Icons.cake_outlined,
                  ),
                  const SizedBox(height: 16),
                  // Chips replace the radio buttons; keys kept the same so
                  // existing tests still find them.
                  Row(
                    children: <Widget>[
                      ChoiceChip(
                        key: const Key("MaleRadio"),
                        label: const Text("Male"),
                        selected: _selectedSex == Sex.male,
                        onSelected: (_) {
                          setState(() {
                            _selectedSex = Sex.male;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        key: const Key("FemaleRadio"),
                        label: const Text("Female"),
                        selected: _selectedSex == Sex.female,
                        onSelected: (_) {
                          setState(() {
                            _selectedSex = Sex.female;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (_errorText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                _errorText,
                textAlign: TextAlign.center,
                style: TextStyle(color: scheme.error),
              ),
            ),
          const SizedBox(height: 20),
          FilledButton.icon(
            key: const Key("CalculateButton"),
            onPressed: _handleCalculate,
            icon: const Icon(Icons.calculate_outlined),
            label: const Text("Calculate my calories"),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }
}