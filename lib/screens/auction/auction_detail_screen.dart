import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../controllers/auction_controller.dart';
import '../../models/auction.dart';

class AuctionDetailScreen extends StatefulWidget {
  final Auction auction;

  const AuctionDetailScreen({super.key, required this.auction});

  @override
  State<AuctionDetailScreen> createState() => _AuctionDetailScreenState();
}

class _AuctionDetailScreenState extends State<AuctionDetailScreen>
    with SingleTickerProviderStateMixin {
  final AuctionController _controller = AuctionController.instance;

  int _displayLayoutOption = 0; // 0: Full Card, 1: Small Card, 2: Logo Only, 3: Logo + Name
  bool _displayShortName = false;
  bool _autoNextPlayer = false;

  late AnimationController _wheelAnimController;
  late Animation<double> _wheelAnimation;
  bool _isSpinning = false;
  String _selectedWinner = '';

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onStateChange);
    _wheelAnimController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _wheelAnimation = CurvedAnimation(
      parent: _wheelAnimController,
      curve: Curves.decelerate,
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_onStateChange);
    _wheelAnimController.dispose();
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) setState(() {});
  }

  void _spinFortuneWheel(StateSetter modalSetState) {
    if (_isSpinning) return;

    modalSetState(() => _isSpinning = true);
    final randomRotations = 5 + math.Random().nextDouble() * 5;
    
    _wheelAnimation = Tween<double>(
      begin: 0,
      end: randomRotations * 2 * math.pi,
    ).animate(
      CurvedAnimation(
        parent: _wheelAnimController,
        curve: Curves.easeOutQuint,
      ),
    );

    _wheelAnimController.forward(from: 0).then((_) {
      final teams = _controller.teams;
      final winner = teams[math.Random().nextInt(teams.length)].name;
      
      modalSetState(() {
        _isSpinning = false;
        _selectedWinner = winner;
      });

      _showWinnerDialog(winner);
    });
  }

  void _showWinnerDialog(String winnerName) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: const [
            Icon(Icons.emoji_events, color: Color(0xFFFFA000), size: 48),
            SizedBox(height: 10),
            Text(
              'Fortune Wheel Result!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        content: Text(
          'Selected Team for Next Bid:\n🎉 $winnerName 🎉',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1967D2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Great!', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showFortuneWheelModal() {
    _selectedWinner = '';
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, modalSetState) => Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Fortune Wheel',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.black87),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Animated Spinning Wheel Widget
                AnimatedBuilder(
                  animation: _wheelAnimation,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _wheelAnimation.value,
                      child: Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const SweepGradient(
                            colors: [
                              Colors.red,
                              Colors.orange,
                              Colors.yellow,
                              Colors.green,
                              Colors.blue,
                              Colors.purple,
                              Colors.red,
                            ],
                          ),
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Icon(Icons.star,
                              color: Colors.white, size: 48),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                if (_selectedWinner.isNotEmpty)
                  Text(
                    'Winner: $_selectedWinner',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFA000),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Display Fortune Wheel',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _isSpinning
                          ? null
                          : () => _spinFortuneWheel(modalSetState),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1967D2),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isSpinning
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2),
                            )
                          : const Text('Spin',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showTeamCardSettingsModal() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.tune, color: Color(0xFF37474F)),
                        SizedBox(width: 8),
                        Text(
                          'Team Card Settings',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.black87),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text('DISPLAY LAYOUT',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey)),
                const SizedBox(height: 8),

                _buildLayoutOptionTile(
                  setModalState,
                  id: 0,
                  icon: Icons.splitscreen,
                  title: 'Full Card',
                  subtitle: 'Name, balance & players',
                ),
                _buildLayoutOptionTile(
                  setModalState,
                  id: 1,
                  icon: Icons.view_week,
                  title: 'Small Card',
                  subtitle: 'Compact cards, 2 columns',
                ),
                _buildLayoutOptionTile(
                  setModalState,
                  id: 2,
                  icon: Icons.grid_view,
                  title: 'Logo Only',
                  subtitle: 'Compact grid view',
                ),
                _buildLayoutOptionTile(
                  setModalState,
                  id: 3,
                  icon: Icons.apps,
                  title: 'Logo + Name',
                  subtitle: 'Grid with team name',
                ),

                const SizedBox(height: 16),
                const Text('NAME FORMAT',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey)),
                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.short_text, color: Colors.grey),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Display Short Name',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13)),
                            Text('Use abbreviated team name',
                                style: TextStyle(
                                    fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                      ),
                      Checkbox(
                        value: _displayShortName,
                        activeColor: const Color(0xFF1967D2),
                        onChanged: (val) {
                          setModalState(() => _displayShortName = val!);
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAuctionSettingsModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Settings',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.black87),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: const Color(0xFF1967D2).withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: const BoxDecoration(
                        color: Color(0xFF1967D2),
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(14)),
                      ),
                      child: const Text(
                        'Auction Settings',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setModalState(
                                      () => _autoNextPlayer = !_autoNextPlayer);
                                  setState(() {});
                                },
                                child: Container(
                                  width: 60,
                                  height: 28,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: _autoNextPlayer
                                        ? const Color(0xFFC8E6C9)
                                        : const Color(0xFFF9D0D0),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Align(
                                    alignment: _autoNextPlayer
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: _autoNextPlayer
                                            ? const Color(0xFF2E7D32)
                                            : const Color(0xFFD32F2F),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          _autoNextPlayer ? 'YES' : 'NO',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                'Auto Next Player After',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF2D3748),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 3.2,
                            children: [
                              _buildSettingColorBtn('Configuration',
                                  const Color(0xFF1967D2)),
                              _buildSettingColorBtn('Auction Links',
                                  const Color(0xFFFF9800)),
                              _buildSettingColorBtn('Add Player',
                                  const Color(0xFF795548)),
                              _buildSettingColorBtn('Booster Point',
                                  const Color(0xFFFF4081)),
                              _buildSettingColorBtn('Teams & Credit',
                                  const Color(0xFF4CAF50)),
                              _buildSettingColorBtn('Player / Categories',
                                  const Color(0xFF7C4DFF)),
                              _buildSettingColorBtn('Player List',
                                  const Color(0xFF1967D2)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: _buildBottomStatBadge(
                        'SOLD : ${_controller.samplePlayers.where((p) => p.status == PlayerStatus.sold).length}',
                        const Color(0xFFD32F2F)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _buildBottomStatBadge(
                        'UNSOLD : ${_controller.samplePlayers.where((p) => p.status == PlayerStatus.unsold).length}',
                        const Color(0xFFEF6C00)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _buildBottomStatBadge(
                        'AVAILABLE : ${_controller.samplePlayers.where((p) => p.status == PlayerStatus.available).length}',
                        const Color(0xFF2E7D32)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: _buildBottomStatBadge(
                        'TOTAL : ${_controller.samplePlayers.length}',
                        const Color(0xFF7C4DFF)),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _buildBottomStatBadge(
                        'TO BUY : ${_controller.samplePlayers.where((p) => p.status == PlayerStatus.available).length}',
                        const Color(0xFF1967D2)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingColorBtn(String label, Color color) {
    return ElevatedButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Opened $label panel'),
            backgroundColor: color,
            duration: const Duration(seconds: 1),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildBottomStatBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _buildLayoutOptionTile(
    StateSetter setModalState, {
    required int id,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _displayLayoutOption == id;
    return GestureDetector(
      onTap: () {
        setModalState(() => _displayLayoutOption = id);
        setState(() {});
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF0F4F8) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFF1967D2) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF1967D2) : Colors.grey),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: isSelected
                              ? const Color(0xFF1967D2)
                              : Colors.black87)),
                  Text(subtitle,
                      style: const TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFF1967D2) : Colors.transparent,
                border: Border.all(
                    color: isSelected ? const Color(0xFF1967D2) : Colors.grey),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  void _onMarkSold() {
    final player = _controller.currentPlayer;
    final bidder = _controller.currentHighestBidder;

    if (bidder == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a bidding team first!'),
          backgroundColor: Color(0xFFEF6C00),
        ),
      );
      return;
    }

    final success = _controller.markCurrentPlayerSold();
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              '🎉 ${player.name} SOLD to ${bidder.name} for ${_controller.currentBidAmount} Rs!'),
          backgroundColor: const Color(0xFF2E7D32),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _onMarkUnsold() {
    final player = _controller.currentPlayer;
    _controller.markCurrentPlayerUnsold();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${player.name} marked as UNSOLD'),
        backgroundColor: const Color(0xFFD32F2F),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activePlayer = _controller.currentPlayer;
    final highestBidder = _controller.currentHighestBidder;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          backgroundColor: const Color(0xFF0D47A1),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const RadialGradient(
                    colors: [Colors.yellow, Colors.orange, Colors.red],
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.sports_cricket,
                      color: Colors.white, size: 24),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.auction.category.isNotEmpty
                        ? widget.auction.category
                        : 'Season 2',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'PLAYER AUCTION',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [
                      Colors.red,
                      Colors.orange,
                      Colors.yellow,
                      Colors.green,
                      Colors.blue,
                      Colors.purple,
                      Colors.red,
                    ],
                  ),
                ),
                child: const Icon(Icons.donut_large,
                    color: Colors.white, size: 18),
              ),
              onPressed: _showFortuneWheelModal,
            ),
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Active Player Showcase Card (Matches Screenshots 3 & 5!)
          Container(
            width: double.infinity,
            color: const Color(0xFF0D47A1),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFE8F0FE),
                          border: Border.all(
                              color: const Color(0xFF1967D2), width: 2),
                        ),
                        child: const Center(
                          child: Icon(Icons.person,
                              size: 38, color: Color(0xFF1967D2)),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  activePlayer.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E293B),
                                  ),
                                ),
                                if (activePlayer.status == PlayerStatus.sold)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2E7D32),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'SOLD',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${activePlayer.role} • Base: ${activePlayer.basePrice.toInt()} Rs',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 4),
                            if (highestBidder != null)
                              Text(
                                'Highest Bidder: ${highestBidder.name}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1967D2),
                                ),
                              )
                            else
                              const Text(
                                'Tap a team below to submit bid',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic,
                                  color: Colors.grey,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Sub-Header Bar with Layout Switcher
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                const Text(
                  'BIDING TEAMS',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'TEAMS (${_controller.teams.length})',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                InkWell(
                  onTap: _showTeamCardSettingsModal,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.grid_view,
                        size: 20, color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),

          // Bidding Teams Grid (Dynamically transforms according to _displayLayoutOption!)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _getCrossAxisCount(),
                  childAspectRatio: _getChildAspectRatio(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: _controller.teams.length,
                itemBuilder: (ctx, i) {
                  final team = _controller.teams[i];
                  final isSelected = highestBidder?.id == team.id;
                  return GestureDetector(
                    onTap: () {
                      _controller.placeBid(team, _controller.currentBidAmount);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              'Bid placed for ${team.name} at ${_controller.currentBidAmount} Rs!'),
                          backgroundColor: const Color(0xFF1967D2),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE3F2FD)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF1967D2)
                              : Colors.grey[300]!,
                          width: isSelected ? 2.5 : 1,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: const Color(0xFF1967D2).withOpacity(0.2),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                )
                              ]
                            : [],
                      ),
                      child: _buildTeamCardContent(team, isSelected),
                    ),
                  );
                },
              ),
            ),
          ),

          // Fixed Bottom Bidding Control Bar (Matches Screenshots 3 & 5!)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0D47A1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Column(
              children: [
                // Row 1: Stepper (-), Bid Amount Dropdown, Stepper (+), Quick Actions
                Row(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.remove, color: Colors.white),
                        onPressed: () => _controller.decrementBid(500),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${_controller.currentBidAmount} Rs',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                            const Icon(Icons.arrow_drop_down,
                                color: Colors.black87),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.add, color: Colors.white),
                        onPressed: () => _controller.incrementBid(500),
                      ),
                    ),
                    const SizedBox(width: 12),

                    Container(
                      decoration: const BoxDecoration(
                        color: Color(0xFF00A0E9),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.phone,
                            color: Colors.white, size: 20),
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      icon:
                          const Icon(Icons.more_vert, color: Colors.white),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings, color: Colors.white),
                      onPressed: _showAuctionSettingsModal,
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Row 2: SKIP, UNSOLD, SOLD Actions
                Row(
                  children: [
                    Expanded(
                      child: _buildBiddingButton(
                        icon: Icons.skip_next,
                        label: 'SKIP',
                        color: Colors.grey[600]!,
                        onTap: () => _controller.nextPlayer(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildBiddingButton(
                        icon: Icons.cancel,
                        label: 'UNSOLD',
                        color: const Color(0xFFD32F2F),
                        onTap: _onMarkUnsold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildBiddingButton(
                        icon: Icons.check_circle,
                        label: 'SOLD',
                        color: const Color(0xFF2E7D32),
                        onTap: _onMarkSold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Row 3: AUCTION & NEXT PLAYER Buttons
                Row(
                  children: [
                    Expanded(
                      child: _buildBiddingButton(
                        icon: Icons.gavel,
                        label: 'AUCTION',
                        color: const Color(0xFFFFA000),
                        onTap: () {
                          if (highestBidder != null) {
                            _controller.incrementBid(1000);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _controller.nextPlayer(),
                        icon: const Icon(Icons.arrow_forward,
                            color: Colors.white, size: 18),
                        label: const Text(
                          'NEXT PLAYER',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0080FF),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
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
    );
  }

  int _getCrossAxisCount() {
    switch (_displayLayoutOption) {
      case 0:
        return 2; // Full Card
      case 1:
        return 2; // Small Card
      case 2:
        return 4; // Logo Only
      case 3:
        return 3; // Logo + Name
      default:
        return 2;
    }
  }

  double _getChildAspectRatio() {
    switch (_displayLayoutOption) {
      case 0:
        return 1.4; // Full Card
      case 1:
        return 2.0; // Small Card
      case 2:
        return 1.0; // Logo Only
      case 3:
        return 1.2; // Logo + Name
      default:
        return 1.4;
    }
  }

  Widget _buildTeamCardContent(Team team, bool isSelected) {
    final displayName = _displayShortName
        ? team.name.split(' ').map((e) => e[0]).join()
        : team.name;

    switch (_displayLayoutOption) {
      case 0: // Full Card
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: const Color(0xFF1967D2),
                  child: Text(
                    team.name[0],
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 11),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    displayName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: isSelected
                          ? const Color(0xFF1967D2)
                          : const Color(0xFF1E293B),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Purse: ${team.purseRemaining} Rs',
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32)),
            ),
            Text(
              'Players: ${team.playersCount}',
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        );

      case 1: // Small Card
        return Row(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: const Color(0xFF1967D2),
              child: Text(team.name[0],
                  style: const TextStyle(color: Colors.white, fontSize: 10)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(displayName,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 12)),
                  Text('${team.purseRemaining} Rs',
                      style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
          ],
        );

      case 2: // Logo Only
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF1967D2),
              child: Text(team.name[0],
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        );

      case 3: // Logo + Name
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF1967D2),
              child: Text(team.name[0],
                  style: const TextStyle(color: Colors.white, fontSize: 12)),
            ),
            const SizedBox(height: 4),
            Text(
              displayName,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
            ),
          ],
        );

      default:
        return Container();
    }
  }

  Widget _buildBiddingButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white, size: 16),
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
