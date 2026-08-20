import 'package:flutter/material.dart';
import '../../models/auction.dart';
import 'auction_detail_screen.dart';

class QuickShareWizardDialog extends StatefulWidget {
  final Auction auction;

  const QuickShareWizardDialog({super.key, required this.auction});

  @override
  State<QuickShareWizardDialog> createState() => _QuickShareWizardDialogState();
}

class _QuickShareWizardDialogState extends State<QuickShareWizardDialog> {
  int _currentStep = 1;

  void _nextStep() {
    if (_currentStep < 8) {
      setState(() => _currentStep++);
    } else {
      _startAuction();
    }
  }

  void _prevStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    }
  }

  void _startAuction() {
    Navigator.pop(context); // Close wizard
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) => AuctionDetailScreen(auction: widget.auction),
      ),
    );
  }

  void _copyUrl(String url) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied link: $url'),
        backgroundColor: const Color(0xFF0097A7),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _getStepTitle() {
    switch (_currentStep) {
      case 1:
        return 'Auction Overview';
      case 2:
        return 'Configuration';
      case 3:
        return 'Projector / LED screen';
      case 4:
        return 'Team Owner Board';
      case 5:
        return 'Public Auction Information';
      case 6:
        return 'YouTube Overlay Link';
      case 7:
        return 'YouTube Overlay Max View';
      case 8:
        return 'Start Auction';
      default:
        return 'Setup Wizard';
    }
  }

  String _getStepSubtext() {
    switch (_currentStep) {
      case 1:
        return 'Verify basic auction details and manager configuration';
      case 2:
        return 'Please verify auction configuration';
      case 3:
        return 'Set below screen in Projector or LED Screen for view auction and bidding to audience';
      case 4:
        return 'Share this URL to team owners for track their teams and balance';
      case 5:
        return 'You can track Player, auction, teams and stats during and any time after auction complete from this page. You can share this url with players and your community.';
      case 6:
        return 'Share this URL with YouTube Streamer. This usually used for display live bidding with player during live streaming or broadcasting (shows current bids and auction status as an overlay).';
      case 7:
        return 'Share this URL with YouTube Streamer. This usually used for display live bidding with player during live streaming or broadcasting (shows current bids and auction status as an overlay).';
      case 8:
        return 'From this page, you can manage auction player, submit bid on behalf of team, manage LED/Projector screen. From here you can mark player as sold / unsold etc.';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFC),
        body: SafeArea(
          child: Column(
            children: [
              // Top Header Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7C4DFF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.gavel,
                              color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Step $_currentStep of 8',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _getStepTitle(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Color(0xFFE91E63), // Magenta close button
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close,
                                color: Colors.white, size: 20),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // 8 Segment Line Progress Bar
                    Row(
                      children: List.generate(
                        8,
                        (index) => Expanded(
                          child: Container(
                            height: 4,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              color: index < _currentStep
                                  ? const Color(0xFF7C4DFF)
                                  : Colors.grey[300],
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Subtext description
                    Text(
                      _getStepSubtext(),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              // Main Body Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: _buildStepBody(),
                ),
              ),

              // Bottom Navigation Action Bar
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Colors.grey[200]!)),
                ),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Color(0xFF7C4DFF)),
                        onPressed: _currentStep > 1 ? _prevStep : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(
                          gradient: _currentStep == 8
                              ? const LinearGradient(
                                  colors: [Color(0xFF1967D2), Color(0xFFD81B60)],
                                )
                              : null,
                          color: _currentStep == 8 ? null : const Color(0xFF7C4DFF),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF7C4DFF).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _nextStep,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (_currentStep == 8) ...[
                                const Icon(Icons.sensors, color: Colors.white, size: 18),
                                const SizedBox(width: 8),
                                const Text(
                                  'START AUCTION',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ] else ...[
                                const Text(
                                  'Next Step',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward,
                                    color: Colors.white, size: 18),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepBody() {
    switch (_currentStep) {
      case 1:
        return _buildStep1Body();
      case 2:
        return _buildStep2ConfigurationBody(); // Screenshot 3
      case 3:
        return _buildShareUrlStep(
          cardTitle: 'Projector / LED Dashboard',
          url: 'https://www.crickhunt.com/AgzTCoU',
          icon: Icons.cast,
          instructions: [
            'Open link on display device',
            'Enable fullscreen mode',
            'Audience can view live bids',
          ],
        ); // Screenshot 1
      case 4:
        return _buildShareUrlStep(
          cardTitle: 'Team Owner Url',
          url: 'https://www.crickhunt.com/M6gxUxO',
          icon: Icons.group,
          instructions: [
            'Share URL with team owners',
            'Track team budgets live',
            'View player assignments',
          ],
        ); // Screenshot 2
      case 5:
        return _buildShareUrlStep(
          cardTitle: 'Public Url',
          url: 'https://www.crickhunt.com/ILpYU7x',
          icon: Icons.language,
          instructions: [
            'Share with players & community',
            'View complete auction stats',
            'Access anytime after auction',
          ],
        ); // Screenshot 1 (NEW)
      case 6:
        return _buildShareUrlStep(
          cardTitle: 'YouTube Stream Overlay',
          url: 'https://www.crickhunt.com/hytqeHw',
          icon: Icons.tv,
          instructions: [
            'Share with YouTube streamer',
            'Display as browser source',
            'Shows live bidding overlay',
          ],
        ); // Screenshot 4
      case 7:
        return _buildShareUrlStep(
          cardTitle: 'Max View Overlay Url',
          url: 'https://www.crickhunt.com/9zDwCjh',
          icon: Icons.grid_view,
          instructions: [
            'Share with YouTube streamer',
            'Display as browser source',
            'Shows live bidding overlay max view',
          ],
        ); // Screenshot 5
      case 8:
        return _buildStep8StartAuctionBody(); // Screenshot 2 (NEW)
      default:
        return Container();
    }
  }

  // Step 1: Overview
  Widget _buildStep1Body() {
    return Column(
      children: [
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: const Color(0xFF7C4DFF).withOpacity(0.3)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.auction.leagueName,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7C4DFF))),
                const SizedBox(height: 4),
                Text('Auction: ${widget.auction.name}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text('Join Code: ${widget.auction.joinCode}',
                    style: const TextStyle(color: Colors.grey)),
                const Divider(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Teams: ${widget.auction.teams.length}'),
                    Text('Budget: ${widget.auction.budgetPerTeam.toInt()} Rs'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // STEP 2: CONFIGURATION
  Widget _buildStep2ConfigurationBody() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFC8E6C9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.tune,
                            color: Color(0xFF2E7D32), size: 18),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Auction Rules',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFF4CAF50),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit, color: Colors.white, size: 16),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildConfigRow('Order', 'Lucky Draw'),
              _buildConfigRow('Real Money', 'NO'),
              _buildConfigRow('Currency', 'Rs'),
              _buildConfigRow('Base Price', 'Group Wise Base Price'),
            ],
          ),
        ),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFFFCDD2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEBEE),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.account_balance_wallet,
                            color: Color(0xFFD32F2F), size: 18),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Budget & Bidding',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFF4CAF50),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit, color: Colors.white, size: 16),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                'Group-wise Base Price [Slab wise]',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  children: [
                    Container(
                      color: const Color(0xFF1E293B),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Row(
                        children: const [
                          Expanded(
                              child: Text('Group',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold))),
                          Expanded(
                              child: Text('Base Price',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold))),
                          Expanded(
                              child: Text('Min / Max',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold))),
                        ],
                      ),
                    ),
                    _buildTableRow('Group 1', '1,000 Rs', '7 / 11',
                        const Color(0xFF1967D2)),
                    const Divider(height: 1),
                    _buildTableRow('Group 2', '1,000 Rs', '7 / 11',
                        const Color(0xFF2E7D32)),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _buildConfigRow('Team Credit', '1,000 Rs'),
              _buildConfigRow('Bid Increase', '100 Rs'),
              _buildConfigRow('Min-Max Player / Team', '7 - 11'),
              _buildConfigRow('Reserve Player / Team', '1'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConfigRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(color: Colors.grey[600], fontSize: 13)),
          Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF1E293B))),
        ],
      ),
    );
  }

  Widget _buildTableRow(
      String groupName, String price, String minMax, Color badgeColor) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: badgeColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                groupName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(price,
                style:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          ),
          Expanded(
            child: Text(minMax,
                style:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  // SHARE URL STEPS
  Widget _buildShareUrlStep({
    required String cardTitle,
    required String url,
    required IconData icon,
    required List<String> instructions,
  }) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 14),
              Text(
                cardTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    Text(
                      url,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF1967D2),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => _copyUrl(url),
                          icon: const Icon(Icons.copy,
                              size: 14, color: Colors.white),
                          label: const Text('Copy',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0097A7),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.share,
                              size: 14, color: Colors.white),
                          label: const Text('Share',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFAB47BC),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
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
        const SizedBox(height: 20),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Instructions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 14),
              ...instructions
                  .map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Color(0xFFEDE7F6),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check,
                                  color: Color(0xFF7C4DFF), size: 16),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF334155),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ))
                  .toList(),
            ],
          ),
        ),
      ],
    );
  }

  // STEP 8: START AUCTION (Matches Screenshot 2!)
  Widget _buildStep8StartAuctionBody() {
    return Column(
      children: [
        // Teal Gradient Ready Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0F4C81), Color(0xFF107A8B)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(Icons.rocket_launch,
                    color: Colors.white, size: 42),
              ),
              const SizedBox(height: 16),
              const Text(
                'START AUCTION',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Everything is ready!',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // White Notice Box
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              text: 'Click below ',
              style: TextStyle(fontSize: 14, color: Color(0xFF334155)),
              children: [
                TextSpan(
                  text: 'START AUCTION',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1967D2),
                  ),
                ),
                TextSpan(text: ' button for start auction'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
