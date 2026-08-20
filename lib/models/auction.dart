enum AuctionStatus { draft, upcoming, live, completed }
enum PlayerStatus { available, sold, unsold }

class Team {
  final String id;
  final String name;
  final String logoUrl;
  final String ownerName;
  final double totalBudget;
  double spentBudget;
  int purseRemaining;
  int playersCount;

  Team({
    required this.id,
    required this.name,
    this.logoUrl = '',
    this.ownerName = '',
    this.totalBudget = 10000.0,
    this.spentBudget = 0.0,
    int? purseRemaining,
    this.playersCount = 0,
  }) : purseRemaining = purseRemaining ?? (totalBudget.toInt() - spentBudget.toInt());

  double get remainingBudget => totalBudget - spentBudget;
}

class Player {
  final String id;
  final String name;
  final String role;
  final String category;
  final double basePrice;
  final String photoUrl;
  double? soldPrice;
  String? soldToTeamId;
  PlayerStatus status;

  Player({
    required this.id,
    required this.name,
    required this.role,
    double? basePrice,
    int? basePriceInt,
    this.category = 'General',
    this.photoUrl = '',
    this.soldPrice,
    this.soldToTeamId,
    this.status = PlayerStatus.available,
  }) : basePrice = basePrice ?? (basePriceInt?.toDouble() ?? 1000.0);

  bool get isSold => status == PlayerStatus.sold;
  bool get isUnsold => status == PlayerStatus.unsold;
}

class Auction {
  final String id;
  final String name;
  final String leagueName;
  final String category;
  final double budgetPerTeam;
  final int minBid;
  final int bidIncrement;
  final int playersPerTeam;
  final DateTime auctionDate;
  final String joinCode;
  final List<Team> teams;
  final List<Player> players;
  AuctionStatus status;
  final bool isCreatedByMe;
  final bool isParticipated;
  final bool isLive;

  Auction({
    required this.id,
    required this.name,
    required this.leagueName,
    required this.category,
    this.budgetPerTeam = 10000.0,
    this.minBid = 1000,
    this.bidIncrement = 500,
    this.playersPerTeam = 11,
    DateTime? auctionDate,
    required this.joinCode,
    List<Team>? teams,
    List<Player>? players,
    this.status = AuctionStatus.upcoming,
    this.isCreatedByMe = true,
    this.isParticipated = false,
    this.isLive = false,
  })  : auctionDate = auctionDate ?? DateTime.now(),
        teams = teams ?? [],
        players = players ?? [];
}
