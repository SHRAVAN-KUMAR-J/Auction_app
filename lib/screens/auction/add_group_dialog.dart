import 'package:flutter/material.dart';

class AddGroupDialog extends StatefulWidget {
  final Function(Map<String, dynamic> groupData) onCreated;

  const AddGroupDialog({super.key, required this.onCreated});

  @override
  State<AddGroupDialog> createState() => _AddGroupDialogState();
}

class _AddGroupDialogState extends State<AddGroupDialog> {
  final _groupNameController = TextEditingController(text: '');
  final _basePriceController = TextEditingController(text: '');
  final _bidIncrementController = TextEditingController(text: '');
  final _minPlayerController = TextEditingController(text: '');
  final _maxPlayerController = TextEditingController(text: '');
  final _maxBidPerPlayerController = TextEditingController(text: '');
  final _totalMaxBidGroupController = TextEditingController(text: '');

  @override
  void dispose() {
    _groupNameController.dispose();
    _basePriceController.dispose();
    _bidIncrementController.dispose();
    _minPlayerController.dispose();
    _maxPlayerController.dispose();
    _maxBidPerPlayerController.dispose();
    _totalMaxBidGroupController.dispose();
    super.dispose();
  }

  String _formatNumberWord(String text) {
    final val = double.tryParse(text) ?? 0;
    if (val == 0) return '0';
    if (val >= 10000000) {
      return '${(val / 10000000).toStringAsFixed(1)} Crore';
    } else if (val >= 100000) {
      return '${(val / 100000).toStringAsFixed(1)} Lakh';
    } else if (val >= 1000) {
      final k = val / 1000;
      return '${k % 1 == 0 ? k.toInt() : k.toStringAsFixed(1)} Thousand';
    }
    return '${val.toInt()}';
  }

  void _save() {
    final name = _groupNameController.text.trim().isEmpty
        ? 'Group 1'
        : _groupNameController.text.trim();

    widget.onCreated({
      'name': name,
      'basePrice': double.tryParse(_basePriceController.text) ?? 1000,
      'bidIncrement': double.tryParse(_bidIncrementController.text) ?? 100,
      'minPlayer': int.tryParse(_minPlayerController.text) ?? 7,
      'maxPlayer': int.tryParse(_maxPlayerController.text) ?? 11,
      'maxBidPerPlayer': double.tryParse(_maxBidPerPlayerController.text) ?? 8500,
      'totalGroupBid': double.tryParse(_totalMaxBidGroupController.text) ?? 6,
    });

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
            // Drag Handle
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
                  'Add Group',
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

            // Group Name
            _buildLabel('Group name'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _groupNameController,
              onChanged: (val) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Enter Group name',
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 14),

            // Player Base Price
            _buildLabel('Player Base Price'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _basePriceController,
              keyboardType: TextInputType.number,
              onChanged: (val) => setState(() {}),
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _formatNumberWord(_basePriceController.text),
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Bid Increment Amount
            _buildPlainLabel('Bid Increment Amount'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _bidIncrementController,
              keyboardType: TextInputType.number,
              onChanged: (val) => setState(() {}),
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _bidIncrementController.text,
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Minimum Player Per Team
            _buildPlainLabel('Minimum Player Per Team'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _minPlayerController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 14),

            // Maximum Player Per Team
            _buildLabel('Maximum Player Per Team'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _maxPlayerController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 14),

            // Max Bid Amount Per Player
            _buildPlainLabel('Max Bid Amount Per Player'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _maxBidPerPlayerController,
              keyboardType: TextInputType.number,
              onChanged: (val) => setState(() {}),
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _formatNumberWord(_maxBidPerPlayerController.text),
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Total Max Bid Allow For Group
            _buildPlainLabel('Total Max Bid Allow For Group'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _totalMaxBidGroupController,
              keyboardType: TextInputType.number,
              onChanged: (val) => setState(() {}),
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _totalMaxBidGroupController.text,
                        style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Preview Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Preview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                Text('🎨', style: TextStyle(fontSize: 22)),
              ],
            ),
            const SizedBox(height: 10),

            // Preview Card matching dark purple/slate card in Image 1
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF4A4453),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _groupNameController.text.trim().isEmpty
                    ? 'Group Name'
                    : _groupNameController.text.trim(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3F4E58),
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

  Widget _buildPlainLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFF2D3748),
      ),
    );
  }
}
