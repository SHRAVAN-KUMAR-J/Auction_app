import 'package:flutter/material.dart';
import '../../models/auction.dart';
import 'auction_detail_screen.dart';
import 'quick_share_wizard_dialog.dart';

class AuctionControlScreen extends StatefulWidget {
  final Auction auction;

  const AuctionControlScreen({super.key, required this.auction});

  @override
  State<AuctionControlScreen> createState() => _AuctionControlScreenState();
}

class _AuctionControlScreenState extends State<AuctionControlScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isActiveAuction = false;

  final TextEditingController _searchPlayerController = TextEditingController();
  final TextEditingController _searchRegPlayerController = TextEditingController();
  final TextEditingController _youtubeUrlController = TextEditingController();
  final TextEditingController _prefilledSurnameController = TextEditingController();

  // Configuration Checkbox States
  bool _showCityName = true;
  bool _showVillageName = false;
  bool _showPlayerSummary = false;
  bool _canDisplayMaxBidWarning = true;
  bool _showGroupName = true;
  bool _showStatsOnDashboard = true;
  bool _showProfessionalInfo = false;
  bool _allowRemoteBidding = false;
  bool _hideAuctionDateTimer = false;
  bool _showBasePriceOnDashboard = true;

  int _selectedDashboardTheme = 2;
  int _selectedOverlayTheme = 3;

  // WhatsApp Integration State
  bool _enableWhatsAppNotifications = false;

  // Registration Form States (Matches Screenshots 1, 2, 4, 5)
  int _registrationSubTab = 0; // 0: Player Reg, 1: Basic & Skill, 2: Custom & Docs, 3: Fees & Payment
  bool _allowParticipateRegistration = false;
  bool _approvalRequired = false;

  bool _reqFirstName = true;
  bool _reqSurname = true;
  bool _reqMiddleName = false;
  bool _reqEmail = false;
  bool _reqDOB = false;
  bool _reqGender = false;
  bool _reqAddress = false;
  bool _reqVillage = false;
  bool _reqCity = false;
  bool _reqProfessionalInfo = false;

  bool _reqJerseyName = false;
  bool _reqJerseySize = false;
  bool _reqTrouserSize = false;
  bool _reqJerseyNumber = false;

  bool _reqPlayingRole = true;
  bool _reqBattingOrder = false;
  bool _reqBattingStyle = false;
  bool _reqBowlingStyle = false;

  bool _reqAadhaarCard = false;
  bool _reqIDCard = false;

  bool _takePaymentFee = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 7, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchPlayerController.dispose();
    _searchRegPlayerController.dispose();
    _youtubeUrlController.dispose();
    _prefilledSurnameController.dispose();
    super.dispose();
  }

  void _copyAuctionCode() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Auction Code copied: ${widget.auction.joinCode}'),
        backgroundColor: const Color(0xFF1967D2),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _copyUrl(String label, String url) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied: $url'),
        backgroundColor: const Color(0xFF2E7D32),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _startLiveAuction() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) => AuctionDetailScreen(auction: widget.auction),
      ),
    );
  }

  String _getRightActionButtonLabel() {
    switch (_tabController.index) {
      case 0:
        return 'Add Team';
      case 1:
        return 'Add Players';
      case 2:
      case 3:
      case 6:
        return 'Save';
      case 4:
        return 'Add Banners';
      case 5:
        return 'Refresh';
      default:
        return 'Save';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF37474F), // Dark slate header
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.auction.category.isNotEmpty
              ? widget.auction.category
              : 'Season 2',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.visibility_outlined, color: Colors.white),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => QuickShareWizardDialog(auction: widget.auction),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Top Summary Card
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: const Color(0xFF1967D2).withOpacity(0.3),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 76,
                                  height: 76,
                                  decoration: BoxDecoration(
                                    gradient: const RadialGradient(
                                      colors: [
                                        Colors.cyanAccent,
                                        Color(0xFF1967D2),
                                        Colors.purple
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: const Color(0xFF1967D2),
                                        width: 2),
                                  ),
                                  child: const Center(
                                    child: Icon(Icons.sports_cricket,
                                        color: Colors.white, size: 38),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.auction.leagueName,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF1967D2),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(Icons.location_on,
                                              size: 14, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Kasa',
                                            style: TextStyle(
                                                color: Colors.grey[700],
                                                fontSize: 12),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Row(
                                        children: [
                                          const Icon(Icons.calendar_today,
                                              size: 14, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Text(
                                            '19/08/2026 - 31/08/2026',
                                            style: TextStyle(
                                                color: Colors.grey[700],
                                                fontSize: 12),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                            'Auction Code : ${widget.auction.joinCode}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                              color: Color(0xFF2D3748),
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          InkWell(
                                            onTap: _copyAuctionCode,
                                            child: const Icon(
                                              Icons.copy,
                                              size: 16,
                                              color: Color(0xFF1967D2),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Credit Per Team : ${widget.auction.budgetPerTeam.toInt()} Rs',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF4A5568),
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Max reserve player/team : 1',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF4A5568),
                              ),
                            ),
                            const SizedBox(height: 12),

                            Row(
                              children: [
                                _buildCountPill(
                                    '${widget.auction.teams.length} Teams'),
                                const SizedBox(width: 10),
                                _buildCountPill(
                                    '${widget.auction.players.length} Players'),
                              ],
                            ),
                            const SizedBox(height: 14),

                            GestureDetector(
                              onTap: () => setState(
                                  () => _isActiveAuction = !_isActiveAuction),
                              child: Row(
                                children: [
                                  Container(
                                    width: 70,
                                    height: 32,
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: _isActiveAuction
                                          ? const Color(0xFFC8E6C9)
                                          : const Color(0xFFF9D0D0),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Align(
                                      alignment: _isActiveAuction
                                          ? Alignment.centerRight
                                          : Alignment.centerLeft,
                                      child: Container(
                                        width: 26,
                                        height: 26,
                                        decoration: BoxDecoration(
                                          color: _isActiveAuction
                                              ? const Color(0xFF2E7D32)
                                              : const Color(0xFFD32F2F),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            _isActiveAuction ? 'YES' : 'NO',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 8,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'Active Auction',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1A1A1A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Horizontal Scrollable 7 Tab Bar
                  Container(
                    color: Colors.white,
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      labelColor: const Color(0xFF1967D2),
                      unselectedLabelColor: Colors.grey[700],
                      indicatorColor: const Color(0xFF1967D2),
                      indicatorWeight: 3,
                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      tabs: const [
                        Tab(text: 'Teams'),
                        Tab(text: 'Player'),
                        Tab(text: 'Configuration'),
                        Tab(text: 'WhatsApp Integration'),
                        Tab(text: 'Banners'),
                        Tab(text: 'Auction Links'),
                        Tab(text: 'Registration Form'),
                      ],
                    ),
                  ),

                  // Tab Views Content
                  SizedBox(
                    height: 560,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildTeamsTab(),
                        _buildPlayerTab(),
                        _buildConfigurationTab(),
                        _buildWhatsAppTab(),
                        _buildBannersTab(),
                        _buildAuctionLinksTab(),
                        _buildRegistrationFormTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Fixed Action Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1967D2), Color(0xFFD81B60)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFD81B60).withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      onPressed: _startLiveAuction,
                      icon: const Icon(Icons.sensors,
                          color: Colors.white, size: 20),
                      label: const Text(
                        'START AUCTION',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${_getRightActionButtonLabel()} saved!'),
                        backgroundColor: const Color(0xFF1967D2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1967D2),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: Text(
                    _getRightActionButtonLabel(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4F8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          const Icon(Icons.refresh, size: 14, color: Color(0xFF1967D2)),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3748),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 1: TEAMS
  Widget _buildTeamsTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, color: Color(0xFF1967D2)),
                  label: const Text(
                    'Add Bulk Team',
                    style: TextStyle(
                      color: Color(0xFF1967D2),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF1967D2)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, color: Color(0xFF1967D2)),
                  label: const Text(
                    'Select Existing',
                    style: TextStyle(
                      color: Color(0xFF1967D2),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF1967D2)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0FE),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF1967D2).withOpacity(0.3)),
            ),
            child: Column(
              children: [
                const Text(
                  'There is no teams available, click below button to add an teams.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    'Add Team',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1967D2),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: PLAYER
  Widget _buildPlayerTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchPlayerController,
                  decoration: InputDecoration(
                    hintText: 'Search Player...',
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF1967D2).withOpacity(0.5)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  icon: const Icon(Icons.tune, color: Color(0xFF1967D2)),
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.search, color: Colors.white, size: 18),
                label: const Text('Search',
                    style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1967D2),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: const Color(0xFFEEEEEE),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Text(
                'No available players',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF424242),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 3: CONFIGURATION
  Widget _buildConfigurationTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Auction Screen',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'YouTube Live Url',
            style: TextStyle(fontSize: 13, color: Colors.grey[700]),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _youtubeUrlController,
            decoration: InputDecoration(
              hintText: 'Enter Enter YouTube Live Stream Link',
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildConfigCheckboxTile(
              'Show City Name', _showCityName, (v) => setState(() => _showCityName = v!)),
          _buildConfigCheckboxTile('Show Village Name', _showVillageName,
              (v) => setState(() => _showVillageName = v!)),
          _buildConfigCheckboxTile('Show Player Summary', _showPlayerSummary,
              (v) => setState(() => _showPlayerSummary = v!)),
          _buildConfigCheckboxTile(
              'Can Display Max Bid Warning',
              _canDisplayMaxBidWarning,
              (v) => setState(() => _canDisplayMaxBidWarning = v!)),
          _buildConfigCheckboxTile('Show Group Name', _showGroupName,
              (v) => setState(() => _showGroupName = v!)),
          _buildConfigCheckboxTile('Show Stats On Dashboard',
              _showStatsOnDashboard, (v) => setState(() => _showStatsOnDashboard = v!)),
          _buildConfigCheckboxTile('Show Professional Information',
              _showProfessionalInfo, (v) => setState(() => _showProfessionalInfo = v!)),
          _buildConfigCheckboxTile('Allow Remote Bidding', _allowRemoteBidding,
              (v) => setState(() => _allowRemoteBidding = v!)),
          _buildConfigCheckboxTile('Hide Auction Date & Timer',
              _hideAuctionDateTimer, (v) => setState(() => _hideAuctionDateTimer = v!)),
          _buildConfigCheckboxTile(
              'Show Base Price on Auction Dashboard',
              _showBasePriceOnDashboard,
              (v) => setState(() => _showBasePriceOnDashboard = v!)),
        ],
      ),
    );
  }

  Widget _buildConfigCheckboxTile(
      String title, bool isChecked, ValueChanged<bool?> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isChecked ? const Color(0xFF1967D2) : Colors.grey[200]!,
          width: isChecked ? 2 : 1,
        ),
      ),
      child: CheckboxListTile(
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isChecked ? FontWeight.bold : FontWeight.w500,
            color: isChecked ? const Color(0xFF1967D2) : const Color(0xFF2D3748),
          ),
        ),
        value: isChecked,
        activeColor: const Color(0xFF1967D2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        onChanged: onChanged,
      ),
    );
  }

  // TAB 4: WHATSAPP INTEGRATION
  Widget _buildWhatsAppTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.history, color: Color(0xFF2E7D32), size: 18),
              label: const Text(
                'View WhatsApp History',
                style: TextStyle(
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF2E7D32)),
                backgroundColor: const Color(0xFFE8F5E9),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey[200]!),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.notifications_none,
                            color: Colors.grey, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Enable WhatsApp Notifications',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _enableWhatsAppNotifications
                                  ? 'Turned on'
                                  : 'Turned off',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: _enableWhatsAppNotifications,
                        activeColor: const Color(0xFF2E7D32),
                        onChanged: (val) =>
                            setState(() => _enableWhatsAppNotifications = val),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Enable or disable all WhatsApp notifications for the auction from a single setting.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 5: BANNERS
  Widget _buildBannersTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: const Color(0xFFEEEEEE),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Text(
                'No Banners Available',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF424242),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TAB 6: AUCTION LINKS
  Widget _buildAuctionLinksTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildLinkCard(
            title: 'Projector / LED Screen',
            url: 'https://www.crickhunt.com/AgzTCoU',
            description:
                'Opens the auction TV dashboard. This is the main display screen usually shown to the audience.',
          ),
          _buildLinkCard(
            title: 'Control Url',
            url: 'https://www.crickhunt.com/YJSAWoc',
            description:
                'Opens the control panel for the auction. Admins can manage the auction flow from here (start, pause, resume, end, etc.).',
          ),
          _buildLinkCard(
            title: 'Team Owner Url',
            url: 'https://www.crickhunt.com/M6gxUxO',
            description:
                'Opens the bidding interface for team owners. They can place and manage their bids here.',
          ),
          _buildLinkCard(
            title: 'Public Url',
            url: 'https://www.crickhunt.com/ILpYU7x',
            description:
                'Opens the public view of the auction. Anyone can watch the auction progress in real-time but cannot participate.',
          ),
          _buildLinkCard(
            title: 'Participant Url',
            url: 'https://www.crickhunt.com/cNvaKXj',
            description:
                'Opens the interface for participants (players, bidders, or other invited users) to join and take part in the auction.',
          ),
        ],
      ),
    );
  }

  Widget _buildLinkCard({
    required String title,
    required String url,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1967D2).withOpacity(0.3)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: '$title : ',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
              children: [
                TextSpan(
                  text: url,
                  style: const TextStyle(
                    color: Color(0xFF1967D2),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Colors.grey[600],
              height: 1.3,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share, size: 16, color: Colors.white),
                label: const Text('Share',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D253F),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () => _copyUrl(title, url),
                icon: const Icon(Icons.link, size: 16, color: Colors.white),
                label: const Text('Copy',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // TAB 7: REGISTRATION FORM (All 4 Sub-Pills Matched 100%)
  Widget _buildRegistrationFormTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 4 Sub-Navigation Bar Pills
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F4F8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _buildRegSubTab(0, 'Player\nRegistration'),
                _buildRegSubTab(1, 'Basic & Skill\nFields'),
                _buildRegSubTab(2, 'Custom Fields &\nDocs'),
                _buildRegSubTab(3, 'Fees &\nPayment'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Render Selected Sub-Pill Content
          if (_registrationSubTab == 0) _buildPlayerRegistrationSubPill(),
          if (_registrationSubTab == 1) _buildBasicAndSkillFieldsSubPill(),
          if (_registrationSubTab == 2) _buildCustomFieldsAndDocsSubPill(),
          if (_registrationSubTab == 3) _buildFeesAndPaymentSubPill(),
        ],
      ),
    );
  }

  // SUB-PILL 0: PLAYER REGISTRATION
  Widget _buildPlayerRegistrationSubPill() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0FE),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.assignment, color: Color(0xFF1967D2), size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'Player Registration Configuration',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildParticipationUrlBox(),
        const SizedBox(height: 20),
        const Text(
          '👤 Basic Information',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1967D2),
          ),
        ),
        const SizedBox(height: 12),
        _buildToggleCard(
          title: 'Allow Participate Registration',
          subtitle: 'Enables or disables participant registration.',
          value: _allowParticipateRegistration,
          onChanged: (v) => setState(() => _allowParticipateRegistration = v),
        ),
        _buildToggleCard(
          title: 'Approval Required',
          subtitle: 'Approval required after player registration.',
          value: _approvalRequired,
          onChanged: (v) => setState(() => _approvalRequired = v),
        ),
      ],
    );
  }

  // SUB-PILL 1: BASIC & SKILL FIELDS (Matches Screenshots 2 & 5!)
  Widget _buildBasicAndSkillFieldsSubPill() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0FE),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.assignment, color: Color(0xFF1967D2), size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'Participate Configuration',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildParticipationUrlBox(),
        const SizedBox(height: 20),

        const Text(
          '👤 Basic Information',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1967D2),
          ),
        ),
        const SizedBox(height: 12),
        _buildToggleCard(
          title: 'First Name',
          subtitle: "Player's First Name as per ID proof",
          value: _reqFirstName,
          onChanged: (v) => setState(() => _reqFirstName = v),
        ),
        _buildToggleCard(
          title: 'Surname',
          subtitle: "Player's Surname as per ID proof",
          value: _reqSurname,
          onChanged: (v) => setState(() => _reqSurname = v),
        ),

        // Prefilled Surname Input Box
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Prefilled Surname',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _prefilledSurnameController,
                decoration: InputDecoration(
                  hintText: 'Enter Prefilled Surname',
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Set prefilled surname if your tournament is related specific surname/cast, so this field with prefilled with surname player do not have to fill this filed',
                style: TextStyle(fontSize: 11, color: Colors.grey[600], height: 1.3),
              ),
            ],
          ),
        ),

        _buildToggleCard(
          title: 'Middle Name (Father / Husband Name)',
          subtitle: "Player's father or husband name",
          value: _reqMiddleName,
          onChanged: (v) => setState(() => _reqMiddleName = v),
        ),
        _buildToggleCard(
          title: 'Email',
          subtitle: "Player's email address to receive tournament updates",
          value: _reqEmail,
          onChanged: (v) => setState(() => _reqEmail = v),
        ),
        _buildToggleCard(
          title: 'Date Of Birth',
          subtitle: "Player's date of birth (must meet tournament age criteria)",
          value: _reqDOB,
          onChanged: (v) => setState(() => _reqDOB = v),
        ),
        _buildToggleCard(
          title: 'Gender',
          subtitle: "Player's gender",
          value: _reqGender,
          onChanged: (v) => setState(() => _reqGender = v),
        ),
        _buildToggleCard(
          title: 'Address',
          subtitle: "Player's complete address for correspondence",
          value: _reqAddress,
          onChanged: (v) => setState(() => _reqAddress = v),
        ),
        _buildToggleCard(
          title: 'Village',
          subtitle: "Player's village or locality name",
          value: _reqVillage,
          onChanged: (v) => setState(() => _reqVillage = v),
        ),
        _buildToggleCard(
          title: 'City',
          subtitle: "Player's city",
          value: _reqCity,
          onChanged: (v) => setState(() => _reqCity = v),
        ),
        _buildToggleCard(
          title: 'Professional Information',
          subtitle: "Player's current job post, company name and location",
          value: _reqProfessionalInfo,
          onChanged: (v) => setState(() => _reqProfessionalInfo = v),
        ),

        const SizedBox(height: 20),
        const Text(
          '👤 Player Jersey Information',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1967D2),
          ),
        ),
        const SizedBox(height: 12),
        _buildToggleCard(
          title: 'Jersey Name',
          subtitle: "Player's name to be printed on jersey",
          value: _reqJerseyName,
          onChanged: (v) => setState(() => _reqJerseyName = v),
        ),
        _buildToggleCard(
          title: 'Jersey Size',
          subtitle: "Player's jersey size (S, M, L, XL, etc.)",
          value: _reqJerseySize,
          onChanged: (v) => setState(() => _reqJerseySize = v),
        ),
        _buildToggleCard(
          title: 'Trouser Size',
          subtitle: "Player's trouser size",
          value: _reqTrouserSize,
          onChanged: (v) => setState(() => _reqTrouserSize = v),
        ),
        _buildToggleCard(
          title: 'Jersey Number',
          subtitle: "Player's preferred jersey number (subject to availability)",
          value: _reqJerseyNumber,
          onChanged: (v) => setState(() => _reqJerseyNumber = v),
        ),

        const SizedBox(height: 20),
        const Text(
          '👤 Player Skills',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1967D2),
          ),
        ),
        const SizedBox(height: 12),
        _buildToggleCard(
          title: 'Playing Role',
          subtitle: "Player's Playing Role",
          value: _reqPlayingRole,
          onChanged: (v) => setState(() => _reqPlayingRole = v),
        ),
        _buildToggleCard(
          title: 'Batting Order',
          subtitle: "Player's Batting Order",
          value: _reqBattingOrder,
          onChanged: (v) => setState(() => _reqBattingOrder = v),
        ),
        _buildToggleCard(
          title: 'Batting Style',
          subtitle: "Player's Batting Style",
          value: _reqBattingStyle,
          onChanged: (v) => setState(() => _reqBattingStyle = v),
        ),
        _buildToggleCard(
          title: 'Bowling Style',
          subtitle: "Player's Bowling Style",
          value: _reqBowlingStyle,
          onChanged: (v) => setState(() => _reqBowlingStyle = v),
        ),
      ],
    );
  }

  // SUB-PILL 2: CUSTOM FIELDS & DOCS (Matches Screenshot 1!)
  Widget _buildCustomFieldsAndDocsSubPill() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.download, color: Colors.white, size: 18),
            label: const Text(
              'Export Registration Data',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1967D2),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildParticipationUrlBox(),
        const SizedBox(height: 24),

        // Section 1: Custom Fields
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'CUSTOM FIELDS',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3748),
                letterSpacing: 0.5,
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Color(0xFF1967D2), size: 16),
              label: const Text(
                'Add Custom Field',
                style: TextStyle(color: Color(0xFF1967D2), fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey[300]!),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            children: const [
              Icon(Icons.crop_original, size: 48, color: Colors.grey),
              SizedBox(height: 8),
              Text(
                'No custom fields added yet',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // Section 2: Document Fields
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'DOCUMENT FIELDS',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3748),
                letterSpacing: 0.5,
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Color(0xFF1967D2), size: 16),
              label: const Text(
                'Add Document Field',
                style: TextStyle(color: Color(0xFF1967D2), fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey[300]!),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildToggleCard(
          title: 'Aadhaar Card',
          subtitle: "Player's Aadhaar number or upload a copy",
          value: _reqAadhaarCard,
          onChanged: (v) => setState(() => _reqAadhaarCard = v),
        ),
        _buildToggleCard(
          title: 'ID Card',
          subtitle: "Player's ID card",
          value: _reqIDCard,
          onChanged: (v) => setState(() => _reqIDCard = v),
        ),
      ],
    );
  }

  // SUB-PILL 3: FEES & PAYMENT (Matches Screenshot 4!)
  Widget _buildFeesAndPaymentSubPill() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0FE),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.assignment, color: Color(0xFF1967D2), size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'Payment Configuration',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildParticipationUrlBox(),
        const SizedBox(height: 20),

        _buildToggleCard(
          title: 'Do you want to take payment fee?',
          subtitle: 'Player must pay to join the tournament',
          value: _takePaymentFee,
          onChanged: (v) => setState(() => _takePaymentFee = v),
        ),
      ],
    );
  }

  Widget _buildParticipationUrlBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4F8),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1967D2).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFF1967D2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.link, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Participation URL',
                    style: TextStyle(fontSize: 11, color: Colors.grey)),
                SizedBox(height: 2),
                Text(
                  'https://www.crickhunt.com/cNvaKXj',
                  style: TextStyle(
                    color: Color(0xFF1967D2),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Color(0xFF1967D2)),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildRegSubTab(int index, String label) {
    final isSelected = _registrationSubTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _registrationSubTab = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF1967D2) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 11,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToggleCard({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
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
          const SizedBox(width: 12),
          Switch(
            value: value,
            activeColor: const Color(0xFF1967D2),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
