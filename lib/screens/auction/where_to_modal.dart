import 'package:flutter/material.dart';
import '../../models/auction.dart';
import 'auction_control_screen.dart';
import 'auction_detail_screen.dart';

class WhereToModal extends StatefulWidget {
  final Auction auction;

  const WhereToModal({super.key, required this.auction});

  @override
  State<WhereToModal> createState() => _WhereToModalState();
}

class _WhereToModalState extends State<WhereToModal> {
  int _selectedOption = 0; // Default: Manage Auction

  void _onContinue() {
    Navigator.pop(context); // Close modal sheet

    switch (_selectedOption) {
      case 0: // Manage Auction
      case 1: // Season Details
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => AuctionControlScreen(auction: widget.auction),
          ),
        );
        break;
      case 2: // Auction Details
      case 3: // Auction Control
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => AuctionDetailScreen(auction: widget.auction),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Handle Line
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
            const SizedBox(height: 16),

            const Text(
              'Where would you like to go?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Select an option to continue',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),

            // Option 1: Manage Auction (Matches Screenshot 3!)
            _buildOptionCard(
              id: 0,
              icon: Icons.shield,
              iconColor: const Color(0xFFFFA000), // Gold
              title: 'Manage Auction',
              subtitle: 'Manage teams, players, pricing & auction control',
            ),
            const SizedBox(height: 10),

            // Option 2: Season Details
            _buildOptionCard(
              id: 1,
              icon: Icons.calendar_month,
              iconColor: const Color(0xFF2E7D32), // Green
              title: 'Season Details',
              subtitle: 'Manage sponsors, organizers & season info',
            ),
            const SizedBox(height: 10),

            // Option 3: Auction Details
            _buildOptionCard(
              id: 2,
              icon: Icons.bar_chart,
              iconColor: const Color(0xFF0097A7), // Cyan/Teal
              title: 'Auction Details',
              subtitle: 'View teams, players & auction results',
            ),
            const SizedBox(height: 10),

            // Option 4: Auction Control
            _buildOptionCard(
              id: 3,
              icon: Icons.podcasts,
              iconColor: const Color(0xFFD32F2F), // Red
              title: 'Auction Control',
              subtitle:
                  'Complete Live auction control with submit bid, player mark sold/unsold/next/skip etc...',
            ),
            const SizedBox(height: 24),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1967D2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required int id,
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _selectedOption == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedOption = id),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF0F4F8) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFF1967D2) : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: isSelected
                          ? const Color(0xFF1967D2)
                          : const Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
