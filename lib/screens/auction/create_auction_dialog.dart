import 'package:flutter/material.dart';
import '../../controllers/auction_controller.dart';
import '../../models/auction.dart';
import 'add_group_dialog.dart';
import 'add_season_dialog.dart';
import 'auction_control_screen.dart';
import 'create_tournament_dialog.dart';

class CreateAuctionDialog extends StatefulWidget {
  const CreateAuctionDialog({super.key});

  @override
  State<CreateAuctionDialog> createState() => _CreateAuctionDialogState();
}

class _CreateAuctionDialogState extends State<CreateAuctionDialog> {
  int _currentStep = 1; // Step 1 to 5

  // Form Field Controllers - Step 1 Details
  final List<String> _tournaments = ['Test', 'Premier League 2026', 'City Cup'];
  final List<String> _seasons = ['Season 2', 'Season 2026', 'Winter Season'];
  String? _selectedTournament;
  String? _selectedSeason;

  final _auctionNameController = TextEditingController(text: '');
  final _auctionVenueController = TextEditingController(text: '');
  final _startDateController =
      TextEditingController(text: '19/08/2026 07:08 AM');
  final _endDateController =
      TextEditingController(text: '31/08/2026 07:08 AM');

  // Form Field Controllers - Step 2 Management
  final _mobileController = TextEditingController(text: '');
  final _firstNameController = TextEditingController(text: '');
  final _lastNameController = TextEditingController(text: '');

  // Form Field Controllers - Step 3 Information
  String _playerOrdering = 'Lucky Draw';
  bool _isRealMoney = false; // YES / NO
  String _creditType = 'Rs'; // Rs, Point, Credit, Coin, Other

  int _minPlayersPerTeam = 7;
  int _maxPlayersPerTeam = 11;
  int _reservePlayersPerTeam = 1;

  final _creditAvailableController = TextEditingController(text: '');
  final _basePriceController = TextEditingController(text: '');
  final _bidIncreaseController = TextEditingController(text: '');
  bool _customBidIncrement = false;

  // Form Field Controllers - Step 4 Price / Categories
  bool _hasGroups = true; // NO / YES toggle switch
  final List<Map<String, dynamic>> _groups = [
    {
      'name': 'Group 1',
      'basePrice': 1000.0,
      'bidIncrement': 100.0,
      'minPlayer': 7,
      'maxPlayer': 11,
      'maxBidPerPlayer': 8500.0,
      'totalGroupBid': 6.0,
    },
  ];

  @override
  void dispose() {
    _auctionNameController.dispose();
    _auctionVenueController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _mobileController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _creditAvailableController.dispose();
    _basePriceController.dispose();
    _bidIncreaseController.dispose();
    super.dispose();
  }

  void _openCreateTournamentModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => CreateTournamentDialog(
        onCreated: (newTourneyName) {
          setState(() {
            _tournaments.add(newTourneyName);
            _selectedTournament = newTourneyName;
            _updateAuctionName();
          });
        },
      ),
    );
  }

  void _openAddSeasonModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => AddSeasonDialog(
        tournaments: _tournaments,
        onCreated: (newSeasonName) {
          setState(() {
            _seasons.add(newSeasonName);
            _selectedSeason = newSeasonName;
            _updateAuctionName();
          });
        },
      ),
    );
  }

  void _openAddGroupModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => AddGroupDialog(
        onCreated: (newGroup) {
          setState(() {
            _groups.add(newGroup);
          });
        },
      ),
    );
  }

  void _updateAuctionName() {
    if (_selectedTournament != null && _selectedSeason != null) {
      _auctionNameController.text =
          'Auction of ${_selectedTournament!} - ${_selectedSeason!}';
    }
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

  void _finishAndSaveAuction() {
    final name = _auctionNameController.text.trim().isEmpty
        ? 'Cricket Auction 2026'
        : _auctionNameController.text.trim();

    final code = (100000 + (DateTime.now().millisecondsSinceEpoch % 899999))
        .toString();

    final newAuction = Auction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      leagueName: _selectedTournament ?? 'Test Tournament',
      category: _selectedSeason ?? 'T20',
      budgetPerTeam: double.tryParse(_creditAvailableController.text) ?? 1000,
      minBid: int.tryParse(_basePriceController.text) ?? 1000,
      bidIncrement: int.tryParse(_bidIncreaseController.text) ?? 100,
      playersPerTeam: _maxPlayersPerTeam,
      auctionDate: DateTime.now().add(const Duration(days: 1)),
      joinCode: code,
      teams: [
        Team(
          id: 't1',
          name: 'Royal Strikers',
          logoUrl: '',
          ownerName: '${_firstNameController.text} ${_lastNameController.text}',
          totalBudget: double.tryParse(_creditAvailableController.text) ?? 1000,
        ),
        Team(
          id: 't2',
          name: 'Super Kings',
          logoUrl: '',
          ownerName: 'Co-Owner',
          totalBudget: double.tryParse(_creditAvailableController.text) ?? 1000,
        ),
      ],
      players: [
        Player(id: 'p1', name: 'Virat Kohli', role: 'Batsman', basePrice: 1000),
        Player(id: 'p2', name: 'Jasprit Bumrah', role: 'Bowler', basePrice: 1000),
        Player(id: 'p3', name: 'Hardik Pandya', role: 'All-Rounder', basePrice: 500),
      ],
      status: AuctionStatus.upcoming,
      isCreatedByMe: true,
    );

    AuctionController.instance.addAuction(newAuction);
    Navigator.pop(context); // Close creation dialog modal

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) => AuctionControlScreen(auction: newAuction),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Auction "$name" created & ready for management!'),
        backgroundColor: const Color(0xFF1967D2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.94,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            // Top Stepper Header (Blue Banner matching Screenshots)
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFF1967D2),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.only(top: 16, bottom: 16, left: 16, right: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'CREATE AUCTION',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Text(
                    'Create your auction in 5 simple steps',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 16),

                  // Stepper Bar: 1 - 2 - 3 - 4 - 5
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildStepCircle(1, 'Details'),
                      _buildStepLine(1),
                      _buildStepCircle(2, 'Management'),
                      _buildStepLine(2),
                      _buildStepCircle(3, 'Information'),
                      _buildStepLine(3),
                      _buildStepCircle(4, 'Price'),
                      _buildStepLine(4),
                      _buildStepCircle(5, 'Confirm'),
                    ],
                  ),
                ],
              ),
            ),

            // Form Body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: _buildCurrentStepBody(),
              ),
            ),

            // Bottom Navigation Footer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      if (_currentStep > 1) {
                        setState(() => _currentStep--);
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8F0FE),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF1967D2),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (_currentStep < 5) {
                        setState(() => _currentStep++);
                      } else {
                        _finishAndSaveAuction();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1967D2),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      _currentStep == 5 ? 'Confirm' : 'Next',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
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

  Widget _buildStepCircle(int step, String label) {
    final isDone = _currentStep > step;
    final isActive = _currentStep == step;

    return Column(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: isDone
                ? const Color(0xFF28A745)
                : isActive
                    ? Colors.white
                    : Colors.white.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check, color: Colors.white, size: 20)
                : Text(
                    '$step',
                    style: TextStyle(
                      color: isActive ? const Color(0xFF1967D2) : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
          ),
        ),
        if (isActive) ...[
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStepLine(int step) {
    final isDone = _currentStep > step;
    return Container(
      width: 20,
      height: 2,
      color: isDone ? const Color(0xFF28A745) : Colors.white30,
      margin: const EdgeInsets.symmetric(horizontal: 2),
    );
  }

  Widget _buildCurrentStepBody() {
    switch (_currentStep) {
      case 1:
        return _buildStep1Details();
      case 2:
        return _buildStep2Management();
      case 3:
        return _buildStep3Information();
      case 4:
        return _buildStep4Price();
      case 5:
        return _buildStep5Confirm();
      default:
        return _buildStep1Details();
    }
  }

  Future<void> _selectDateTime(TextEditingController controller) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1967D2),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1E293B),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && mounted) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF1967D2),
                onPrimary: Colors.white,
                onSurface: Color(0xFF1E293B),
              ),
            ),
            child: child!,
          );
        },
      );

      if (pickedTime != null) {
        final day = pickedDate.day.toString().padLeft(2, '0');
        final month = pickedDate.month.toString().padLeft(2, '0');
        final year = pickedDate.year;

        final hourInt = pickedTime.hourOfPeriod == 0 ? 12 : pickedTime.hourOfPeriod;
        final hour = hourInt.toString().padLeft(2, '0');
        final minute = pickedTime.minute.toString().padLeft(2, '0');
        final period = pickedTime.period == DayPeriod.am ? 'AM' : 'PM';

        setState(() {
          controller.text = '$day/$month/$year $hour:$minute $period';
        });
      }
    }
  }

  // STEP 1: DETAILS
  Widget _buildStep1Details() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Tournament Name'),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _selectedTournament,
                decoration: InputDecoration(
                  hintText: 'Select',
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: _tournaments.map((t) {
                  return DropdownMenuItem(value: t, child: Text(t));
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedTournament = val;
                    _updateAuctionName();
                  });
                },
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: _openCreateTournamentModal,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1967D2),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Create New',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        _buildLabel('Season Name'),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _selectedSeason,
                decoration: InputDecoration(
                  hintText: 'Select',
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: _seasons.map((s) {
                  return DropdownMenuItem(value: s, child: Text(s));
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedSeason = val;
                    _updateAuctionName();
                  });
                },
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: _openAddSeasonModal,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1967D2),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Create New',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        _buildLabel('Auction Name'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _auctionNameController,
          decoration: InputDecoration(
            hintText: 'Enter Auction Name',
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 18),

        _buildLabel('Auction Venue'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _auctionVenueController,
          decoration: InputDecoration(
            hintText: 'Enter Auction Venue',
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 18),

        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Start Date'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _startDateController,
                    readOnly: true,
                    onTap: () => _selectDateTime(_startDateController),
                    decoration: InputDecoration(
                      hintText: 'Select Start Date & Time',
                      suffixIcon: const Icon(Icons.calendar_month,
                          color: Color(0xFF1967D2)),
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
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _endDateController,
                    readOnly: true,
                    onTap: () => _selectDateTime(_endDateController),
                    decoration: InputDecoration(
                      hintText: 'Select End Date & Time',
                      suffixIcon: const Icon(Icons.calendar_month,
                          color: Color(0xFF1967D2)),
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
      ],
    );
  }

  // STEP 2: MANAGEMENT
  Widget _buildStep2Management() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Auction Manager',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 20),

        _buildLabel('Mobile Number'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _mobileController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 18),

        _buildLabel('First Name'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _firstNameController,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 18),

        _buildLabel('Last Name'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _lastNameController,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 24),

        Center(
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Auction Manager credentials saved!'),
                  backgroundColor: Color(0xFF1967D2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1967D2),
              padding:
                  const EdgeInsets.symmetric(horizontal: 44, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(height: 28),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F0FE),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF1967D2).withOpacity(0.3)),
          ),
          child: const Text(
            'Only this user will have access to the auction control screen.',
            style: TextStyle(
              color: Color(0xFF1967D2),
              fontSize: 15,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }

  // STEP 3: INFORMATION
  Widget _buildStep3Information() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Player ordering',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 12),
        _buildOrderingRadioTile('Ordering', 'Players come in a fixed sequence.'),
        _buildOrderingRadioTile(
            'Random', 'Players come in a different random order each time.'),
        _buildOrderingRadioTile(
            'Lucky Number', 'Players come based on assigned token numbers.'),
        _buildOrderingRadioTile('Lucky Draw',
            'Players are selected randomly using a fortune wheel spin.'),

        const SizedBox(height: 24),

        const Text(
          'Auction with real money',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildMoneyPill('YES', true),
            const SizedBox(width: 12),
            _buildMoneyPill('NO', false),
          ],
        ),

        const SizedBox(height: 24),

        const Text(
          'Auction credit type',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: ['Rs', 'Point', 'Credit', 'Coin', 'Other'].map((type) {
            final isSelected = _creditType == type;
            return GestureDetector(
              onTap: () => setState(() => _creditType = type),
              child: Container(
                width: 140,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF1967D2)
                        : Colors.grey[300]!,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isSelected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: isSelected
                          ? const Color(0xFF1967D2)
                          : Colors.grey[400],
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      type,
                      style: TextStyle(
                        color: const Color(0xFF2D3748),
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 28),

        const Text(
          'Auction Information',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 16),

        _buildCounterStepper(
          label: 'Minimum Player Per Team',
          value: _minPlayersPerTeam,
          onDecrement: () {
            if (_minPlayersPerTeam > 1) {
              setState(() => _minPlayersPerTeam--);
            }
          },
          onIncrement: () => setState(() => _minPlayersPerTeam++),
        ),
        const SizedBox(height: 14),

        _buildCounterStepper(
          label: 'Maximum Player Per Team',
          value: _maxPlayersPerTeam,
          onDecrement: () {
            if (_maxPlayersPerTeam > 1) {
              setState(() => _maxPlayersPerTeam--);
            }
          },
          onIncrement: () => setState(() => _maxPlayersPerTeam++),
        ),
        const SizedBox(height: 14),

        _buildCounterStepper(
          label: 'Reserve Player Per Team',
          value: _reservePlayersPerTeam,
          onDecrement: () {
            if (_reservePlayersPerTeam > 0) {
              setState(() => _reservePlayersPerTeam--);
            }
          },
          onIncrement: () => setState(() => _reservePlayersPerTeam++),
        ),

        const SizedBox(height: 24),

        _buildLabel('Credit Available Per Team'),
        const SizedBox(height: 6),
        TextFormField(
          controller: _creditAvailableController,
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
                    _formatNumberWord(_creditAvailableController.text),
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        _buildLabel('Base price'),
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
        const SizedBox(height: 16),

        _buildLabel('Bid Increase Amount'),
        const SizedBox(height: 6),
        TextFormField(
          controller: _bidIncreaseController,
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
                    _bidIncreaseController.text,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),

        Row(
          children: [
            Transform.scale(
              scale: 0.9,
              child: Switch(
                value: _customBidIncrement,
                activeColor: const Color(0xFF1967D2),
                onChanged: (val) => setState(() => _customBidIncrement = val),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Configure Custom Bid Increment',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // STEP 4: PRICE / CATEGORIES (Matches Image 3)
  Widget _buildStep4Price() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Player Group / Categories',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 16),

        // Toggle Bar + Add Group Button Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => setState(() => _hasGroups = !_hasGroups),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color:
                      _hasGroups ? const Color(0xFFC8E6C9) : const Color(0xFFF9D0D0),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: _hasGroups
                            ? const Color(0xFF2E7D32)
                            : const Color(0xFFD32F2F),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          _hasGroups ? 'YES' : 'NO',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Group / Category',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_hasGroups)
              ElevatedButton.icon(
                onPressed: _openAddGroupModal,
                icon: const Icon(Icons.add, color: Colors.white, size: 18),
                label: const Text('+ Add Group',
                    style: TextStyle(color: Colors.white, fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1967D2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 20),

        if (_hasGroups) ...[
          if (_groups.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: const [
                    Text('No player categories configured yet.',
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            )
          else
            Column(
              children: _groups.map((g) => _buildStep4GroupCard(g)).toList(),
            ),
        ],
      ],
    );
  }

  // Exact Group Card for Step 4 (Matches Image 3)
  Widget _buildStep4GroupCard(Map<String, dynamic> group) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Header: = Group 1 ... 1,000 Rs
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.drag_handle, color: Colors.grey[600], size: 20),
                  const SizedBox(width: 8),
                  Text(
                    group['name'] ?? 'Group 1',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1967D2).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${(group['basePrice'] as double).toInt()} $_creditType',
                  style: const TextStyle(
                    color: Color(0xFF1967D2),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 2x2 Stat Grid
          Row(
            children: [
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Min Player Per Team',
                  value: '${group['minPlayer'] ?? 7}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Max Player Per Team',
                  value: '${group['maxPlayer'] ?? 11}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Max Bid Per Player',
                  value:
                      '${(group['maxBidPerPlayer'] ?? 8500.0).toInt()} $_creditType',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Total Group Bid Amount',
                  value:
                      '${(group['totalGroupBid'] ?? 6.0).toInt()} $_creditType',
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Action Buttons: Edit & Delete
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton.icon(
                onPressed: _openAddGroupModal,
                icon: const Icon(Icons.edit, size: 16, color: Color(0xFF1967D2)),
                label: const Text(
                  'Edit',
                  style: TextStyle(
                    color: Color(0xFF1967D2),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE8F0FE),
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _groups.remove(group);
                  });
                },
                icon: const Icon(Icons.delete, size: 16, color: Colors.red),
                label: const Text(
                  'Delete',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFDE8E8),
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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

  // STEP 5: CONFIRM REVIEW SCREEN (Matches Images 2, 4, 5)
  Widget _buildStep5Confirm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section 1: Basic Details Header & Card (Matches Images 2 & 5!)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Basic Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _currentStep = 1),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF455A64),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Edit', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Basic Details Card Container
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey[200]!),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Glowing Cricket Ball Box Preview
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        gradient: const RadialGradient(
                          colors: [Colors.cyanAccent, Color(0xFF1967D2), Colors.purple],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: const Color(0xFF1967D2), width: 1.5),
                      ),
                      child: const Center(
                        child: Icon(Icons.sports_cricket,
                            color: Colors.white, size: 36),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Trophy Pill Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1967D2).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.emoji_events,
                                    size: 14, color: Color(0xFF1967D2)),
                                const SizedBox(width: 4),
                                Text(
                                  _selectedSeason ?? 'Season 2',
                                  style: const TextStyle(
                                    color: Color(0xFF1967D2),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _selectedTournament ?? 'Test',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          Text(
                            _auctionNameController.text,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Location Box
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.location_on,
                          color: Colors.redAccent, size: 20),
                      const SizedBox(width: 10),
                      Text(
                        _auctionVenueController.text,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3748),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Dates Box
                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_month,
                          color: Color(0xFF1967D2), size: 20),
                      const SizedBox(width: 10),
                      Text(
                        '19/08/2026 / 31/08/2026',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3748),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Section 2: Auction Manager
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Auction Manager',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _currentStep = 2),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF455A64),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Edit', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 10),

        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: const Color(0xFF1967D2).withOpacity(0.5)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(Icons.person, color: Colors.grey, size: 32),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_firstNameController.text} ${_lastNameController.text}',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '+91 ${_mobileController.text}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Section 3: Information Details
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Information Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _currentStep = 3),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF455A64),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Edit', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 12),

        _buildInfoTile('Player Ordering', _playerOrdering),
        _buildInfoTile('Auction with real money', _isRealMoney ? 'YES' : 'NO'),
        _buildInfoTile('Auction credit type', _creditType),
        _buildInfoTile('Minimum Player per team', '$_minPlayersPerTeam'),
        _buildInfoTile('Maximum player per team', '$_maxPlayersPerTeam'),
        _buildInfoTile(
            'Maximum reserve player per team', '$_reservePlayersPerTeam'),
        _buildInfoTile('Credit available per team',
            '${_creditAvailableController.text} $_creditType'),
        _buildInfoTile(
            'Base Price', '${_basePriceController.text} $_creditType'),
        _buildInfoTile(
            'Bid increase', '${_bidIncreaseController.text} $_creditType'),

        const SizedBox(height: 24),

        // Section 4: Player Group / Categories Header & Cards (Matches Image 4!)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Player Group / Categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _currentStep = 4),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF455A64),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Edit', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (_hasGroups && _groups.isNotEmpty)
          Column(
            children: _groups.map((g) => _buildStep5GroupCard(g)).toList(),
          )
        else
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Text(
              'Group wise pricing is not configured for this auction.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
          ),

        const SizedBox(height: 24),

        // Section 5: Light Blue Notice Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFD6E4F0),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF1967D2).withOpacity(0.4)),
          ),
          child: const Text(
            'MAKE SURE YOUR BASE PRICE/GROUP BASE PRICE AND BID INCREMENT AMOUNTS ARE PROPER CONFIGURED. BEST PRACTICE IS CONFIGURE ALL BASE PRICE ARE IN MULTIPLICATION OF BID INCREMENT VALUE',
            style: TextStyle(
              color: Color(0xFF1967D2),
              fontSize: 13,
              fontWeight: FontWeight.bold,
              height: 1.45,
              letterSpacing: 0.2,
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // Exact Group Card for Step 5 Review (Matches Image 4)
  Widget _buildStep5GroupCard(Map<String, dynamic> group) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                group['name'] ?? 'Group 1',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1967D2).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Base Price : ${(group['basePrice'] as double).toInt()} $_creditType',
                  style: const TextStyle(
                    color: Color(0xFF1967D2),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Min / Max Player Per Team',
                  value:
                      '${group['minPlayer'] ?? 7} - ${group['maxPlayer'] ?? 11}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Bid Increment',
                  value:
                      '${(group['bidIncrement'] ?? 100.0).toInt()} $_creditType',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Max Bid Per Player',
                  value:
                      '${(group['maxBidPerPlayer'] ?? 8500.0).toInt()} $_creditType',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildGreyStatBox(
                  label: 'Total Group Bid Amount',
                  value:
                      '${(group['totalGroupBid'] ?? 6.0).toInt()} $_creditType',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGreyStatBox({required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(
                color: Color(0xFF1967D2),
                width: 4.5,
              ),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF2D3748),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1967D2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderingRadioTile(String title, String subtitle) {
    final isSelected = _playerOrdering == title;
    return GestureDetector(
      onTap: () => setState(() => _playerOrdering = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFF1967D2) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: isSelected ? const Color(0xFF1967D2) : Colors.grey[400],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3748),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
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

  Widget _buildMoneyPill(String title, bool isYes) {
    final isSelected = _isRealMoney == isYes;
    return GestureDetector(
      onTap: () => setState(() => _isRealMoney = isYes),
      child: Container(
        width: 140,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? const Color(0xFF1967D2) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: isSelected ? const Color(0xFF1967D2) : Colors.grey[400],
              size: 20,
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                color: const Color(0xFF2D3748),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterStepper({
    required String label,
    required int value,
    required VoidCallback onDecrement,
    required VoidCallback onIncrement,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2D3748),
            ),
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: onDecrement,
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFFDE8E8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Icon(Icons.remove, color: Colors.red, size: 20),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 85,
              height: 42,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  '$value',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3748),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onIncrement,
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: Icon(Icons.add, color: Colors.green, size: 20),
                ),
              ),
            ),
          ],
        ),
      ],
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
