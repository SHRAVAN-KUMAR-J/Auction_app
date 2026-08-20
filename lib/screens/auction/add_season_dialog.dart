import 'package:flutter/material.dart';

class AddSeasonDialog extends StatefulWidget {
  final List<String> tournaments;
  final Function(String seasonName) onCreated;

  const AddSeasonDialog({
    super.key,
    required this.tournaments,
    required this.onCreated,
  });

  @override
  State<AddSeasonDialog> createState() => _AddSeasonDialogState();
}

class _AddSeasonDialogState extends State<AddSeasonDialog> {
  final _formKey = GlobalKey<FormState>();
  final _seasonNameController = TextEditingController();
  final _cityNameController = TextEditingController(text: '');
  final _groundNameController = TextEditingController(text: '');
  final _startDateController = TextEditingController(text: '19/08/2026');
  final _endDateController = TextEditingController(text: '31/08/2026');

  late String _selectedTournament;
  String _selectedBallType = 'Soft Tennis';
  String _selectedGroundType = 'Ground';
  String _selectedMatchType = 'T20';

  final List<String> _ballTypes = [
    'Soft Tennis',
    'Hard Tennis',
    'Leather',
    'Plastic',
    'Other'
  ];

  final List<String> _groundTypes = [
    'Ground',
    'Box Or Turf',
    'Gully',
    'Other'
  ];

  final List<String> _matchTypes = [
    'OneDay 50',
    'T20',
    'T10',
    'Test Match',
    'Limited Overs'
  ];

  @override
  void initState() {
    super.initState();
    _selectedTournament =
        widget.tournaments.isNotEmpty ? widget.tournaments.first : 'Test';
  }

  @override
  void dispose() {
    _seasonNameController.dispose();
    _cityNameController.dispose();
    _groundNameController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _seasonNameController.text.trim().isEmpty
        ? 'Season 2026'
        : _seasonNameController.text.trim();
    widget.onCreated(name);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        top: 12,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Drag handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Header Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Add Season',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close, size: 20, color: Colors.black),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(height: 1),
            const SizedBox(height: 16),

            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Season Logo Upload Box
                  Row(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFF1967D2),
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.shield,
                                      color: Color(0xFF1967D2), size: 32),
                                  SizedBox(height: 2),
                                  Text(
                                    'CRICK HUNT',
                                    style: TextStyle(
                                      color: Color(0xFF1967D2),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 9,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: Color(0xFF1967D2),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(14),
                                ),
                              ),
                              child: const Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Season Logo',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4A5568),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '(PNG, JPG, JPEG)',
                            style: TextStyle(
                              fontSize: 13,
                              fontStyle: FontStyle.italic,
                              color: Colors.blue[400],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Season Name Field
                  _buildLabel('Season Name'),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _seasonNameController,
                    decoration: InputDecoration(
                      hintText: 'Enter Season Name',
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Select Tournament Field
                  _buildLabel('Select Tournament'),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: _selectedTournament,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    items: widget.tournaments.map((t) {
                      return DropdownMenuItem(value: t, child: Text(t));
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedTournament = val);
                    },
                  ),
                  const SizedBox(height: 14),

                  // City Name Field
                  _buildLabel('City Name'),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _cityNameController,
                    decoration: InputDecoration(
                      hintText: 'Enter City Name',
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Ground Name Field
                  _buildLabel('Ground Name'),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _groundNameController,
                    decoration: InputDecoration(
                      hintText: 'Enter Ground Name',
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Start Date & End Date
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Start Date'),
                            const SizedBox(height: 6),
                            TextFormField(
                              controller: _startDateController,
                              decoration: InputDecoration(
                                hintText: 'Enter Start Date',
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 14),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('End date'),
                            const SizedBox(height: 6),
                            TextFormField(
                              controller: _endDateController,
                              decoration: InputDecoration(
                                hintText: 'Enter End date',
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 14),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Select Ball Type
                  _buildLabel('Select Ball Type'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _ballTypes.map((b) {
                      final isSelected = _selectedBallType == b;
                      return ChoiceChip(
                        label: Text(b),
                        selected: isSelected,
                        selectedColor: Colors.grey[200],
                        backgroundColor: const Color(0xFFF7F9FC),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: isSelected ? Colors.grey[400]! : Colors.grey[300]!,
                          ),
                        ),
                        labelStyle: TextStyle(
                          color: const Color(0xFF2D3748),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedBallType = b);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // Select Ground Type
                  _buildLabel('Select Ground Type'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _groundTypes.map((g) {
                      final isSelected = _selectedGroundType == g;
                      return ChoiceChip(
                        label: Text(g),
                        selected: isSelected,
                        selectedColor: Colors.grey[200],
                        backgroundColor: const Color(0xFFF7F9FC),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: isSelected ? Colors.grey[400]! : Colors.grey[300]!,
                          ),
                        ),
                        labelStyle: TextStyle(
                          color: const Color(0xFF2D3748),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedGroundType = g);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // Select Match Type
                  _buildLabel('Select Match Type'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _matchTypes.map((m) {
                      final isSelected = _selectedMatchType == m;
                      return ChoiceChip(
                        label: Text(m),
                        selected: isSelected,
                        selectedColor: Colors.grey[200],
                        backgroundColor: const Color(0xFFF7F9FC),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: isSelected ? Colors.grey[400]! : Colors.grey[300]!,
                          ),
                        ),
                        labelStyle: TextStyle(
                          color: const Color(0xFF2D3748),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedMatchType = m);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // Footer Buttons (Cancel - Red & Save - Green)
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE53935), // Red
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _save,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2E7D32), // Green
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Save',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return RichText(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF2D3748),
        ),
        children: const [
          TextSpan(
            text: '*',
            style: TextStyle(color: Colors.red),
          ),
        ],
      ),
    );
  }
}
