import 'package:flutter/material.dart';
import '../models/auction.dart';

class AuctionController extends ChangeNotifier {
  static final AuctionController instance = AuctionController._internal();
  AuctionController._internal() {
    _initDefaultData();
  }

  int _selectedSubTab = 0; // 0: My Auction, 1: Participated, 2: Remote Bid
  int get selectedSubTab => _selectedSubTab;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // Profile data
  String userName = 'Shravan J';
  String userPhone = '7034729147';
  List<String> selectedPlayerTypes = ['All Rounder', 'Opening Batsman'];

  void updateProfile(String name, String phone) {
    userName = name;
    userPhone = phone;
    notifyListeners();
  }

  void togglePlayerType(String type) {
    if (selectedPlayerTypes.contains(type)) {
      selectedPlayerTypes.remove(type);
    } else {
      selectedPlayerTypes.add(type);
    }
    notifyListeners();
  }

  void selectSubTab(int index) {
    _selectedSubTab = index;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  // Demo Teams
  final List<Team> _teams = [
    Team(id: 't1', name: 'Earth Movers', logoUrl: '', purseRemaining: 9700),
    Team(id: 't2', name: 'Super Kings', logoUrl: '', purseRemaining: 10000),
    Team(id: 't3', name: 'Royal Challengers', logoUrl: '', purseRemaining: 10000),
    Team(id: 't4', name: 'Mumbai Titans', logoUrl: '', purseRemaining: 10000),
  ];

  List<Team> get teams => _teams;

  // Demo Players for Live Bidding
  final List<Player> _samplePlayers = [
    Player(
      id: 'p1',
      name: 'Virat Kohli',
      category: 'Batsman',
      basePrice: 1000,
      photoUrl: '',
      role: 'Top Order Batsman',
      status: PlayerStatus.available,
    ),
    Player(
      id: 'p2',
      name: 'Rohit Sharma',
      category: 'Batsman',
      basePrice: 1000,
      photoUrl: '',
      role: 'Opening Batsman',
      status: PlayerStatus.available,
    ),
    Player(
      id: 'p3',
      name: 'MS Dhoni',
      category: 'Wicket Keeper',
      basePrice: 1000,
      photoUrl: '',
      role: 'WK / Finisher',
      status: PlayerStatus.available,
    ),
    Player(
      id: 'p4',
      name: 'Jasprit Bumrah',
      category: 'Bowler',
      basePrice: 1000,
      photoUrl: '',
      role: 'Fast Bowler',
      status: PlayerStatus.available,
    ),
    Player(
      id: 'p5',
      name: 'Hardik Pandya',
      category: 'All Rounder',
      basePrice: 1000,
      photoUrl: '',
      role: 'Pace All Rounder',
      status: PlayerStatus.available,
    ),
  ];

  int _currentPlayerIndex = 0;
  int get currentPlayerIndex => _currentPlayerIndex;

  Player get currentPlayer => _samplePlayers[_currentPlayerIndex];

  Team? _currentHighestBidder;
  Team? get currentHighestBidder => _currentHighestBidder;

  int _currentBidAmount = 1000;
  int get currentBidAmount => _currentBidAmount;

  List<Player> get samplePlayers => _samplePlayers;

  void nextPlayer() {
    _currentPlayerIndex = (_currentPlayerIndex + 1) % _samplePlayers.length;
    _currentBidAmount = currentPlayer.basePrice.toInt();
    _currentHighestBidder = null;
    notifyListeners();
  }

  void placeBid(Team team, int amount) {
    if (amount <= team.purseRemaining) {
      _currentHighestBidder = team;
      _currentBidAmount = amount;
      notifyListeners();
    }
  }

  void incrementBid(int step) {
    _currentBidAmount += step;
    notifyListeners();
  }

  void decrementBid(int step) {
    if (_currentBidAmount - step >= currentPlayer.basePrice) {
      _currentBidAmount -= step;
      notifyListeners();
    }
  }

  bool markCurrentPlayerSold() {
    if (_currentHighestBidder != null) {
      currentPlayer.status = PlayerStatus.sold;
      currentPlayer.soldPrice = _currentBidAmount.toDouble();
      currentPlayer.soldToTeamId = _currentHighestBidder!.id;
      _currentHighestBidder!.purseRemaining -= _currentBidAmount;
      _currentHighestBidder!.playersCount += 1;
      notifyListeners();
      return true;
    }
    return false;
  }

  void markCurrentPlayerUnsold() {
    currentPlayer.status = PlayerStatus.unsold;
    notifyListeners();
  }

  // Auctions Data Lists
  final List<Auction> _myAuctions = [];
  final List<Auction> _participatedAuctions = [];
  final List<Auction> _remoteBidAuctions = [];

  List<Auction> get myAuctions {
    if (_searchQuery.isEmpty) return _myAuctions;
    return _myAuctions
        .where((a) =>
            a.name.toLowerCase().contains(_searchQuery) ||
            a.leagueName.toLowerCase().contains(_searchQuery) ||
            a.category.toLowerCase().contains(_searchQuery))
        .toList();
  }

  List<Auction> get participatedAuctions {
    if (_searchQuery.isEmpty) return _participatedAuctions;
    return _participatedAuctions
        .where((a) =>
            a.name.toLowerCase().contains(_searchQuery) ||
            a.leagueName.toLowerCase().contains(_searchQuery))
        .toList();
  }

  List<Auction> get remoteBidAuctions => _remoteBidAuctions;

  void _initDefaultData() {
    _myAuctions.add(
      Auction(
        id: 'auc_1',
        name: 'Season 2',
        leagueName: 'Test',
        category: 'Season 2',
        joinCode: '998-695-535',
        budgetPerTeam: 10000,
        teams: List.from(_teams),
        players: List.from(_samplePlayers),
        isLive: true,
      ),
    );

    _participatedAuctions.add(
      Auction(
        id: 'auc_2',
        name: 'Season 2',
        leagueName: 'Wellnoc Premier League',
        category: 'Season 2',
        joinCode: '774-129-883',
        budgetPerTeam: 10000,
        teams: List.from(_teams),
        players: List.from(_samplePlayers),
        isLive: true,
      ),
    );
  }

  void addAuction(Auction auction) {
    _myAuctions.insert(0, auction);
    notifyListeners();
  }

  void joinRemoteAuction(String joinCode) {
    final newAuction = Auction(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: 'Remote Auction $joinCode',
      leagueName: 'Live Bidding Room',
      category: 'Remote',
      joinCode: joinCode,
      budgetPerTeam: 10000,
      isLive: true,
    );
    _remoteBidAuctions.add(newAuction);
    notifyListeners();
  }
}
