import 'dart:io';

class BankAccount {
  final String accountID;
  double _balance;

  BankAccount({this.accountID = '', double balance = 0}) : _balance = balance {
    if (!balance.isFinite || balance < 0)
      throw ArgumentError('Invalid initial balance');
  }
  double get balance => _balance;
  void _validate(double amount) {
    if (!amount.isFinite || amount <= 0)
      throw ArgumentError('Amount must be finite and positive');
  }

  bool withdraw(double amount) {
    _validate(amount);
    if (amount > _balance) return false;
    _balance -= amount;
    return true;
  }

  void deposit(double amount) {
    _validate(amount);
    _balance += amount;
  }
}

class Holiday {
  final String name;
  final int day;
  final String month;
  Holiday(this.name, this.day, this.month) {
    if (day < 1 || day > 31) throw ArgumentError('Day must be 1-31');
  }

  static bool inSameMonth(Holiday first, Holiday second) =>
      first.month.trim().toLowerCase() == second.month.trim().toLowerCase();
  static double avgDate(List<Holiday> holidays) {
    if (holidays.isEmpty)
      throw ArgumentError('No average exists for an empty list');
    var total = 0;
    for (final h in holidays) {
      total += h.day;
    }
    return total / holidays.length;
  }
}

class Movie {
  final String title, studio, rating;
  Movie(this.title, this.studio, [this.rating = 'PG']);
  static List<Movie> getPG(List<Movie> movies) {

    return [
      for (final movie in movies)
        if (movie.rating.contains('PG')) movie,
    ];
  }

  @override
  String toString() => '$title ($studio), $rating';
}

void check(bool ok) {
  if (!ok) throw StateError('Self-test failed');
}

void selfTest() {
  final a = BankAccount(accountID: 'TEST', balance: 100);
  a.deposit(50);
  check(a.balance == 150 && !a.withdraw(151) && a.balance == 150);
  check(a.withdraw(150) && a.balance == 0 && BankAccount().balance == 0);
  var rejected = false;
  try {
    a.deposit(-1);
  } on ArgumentError {
    rejected = true;
  }
  check(rejected);
  final h = Holiday('Independence Day', 4, 'July'),
      same = Holiday('Other', 12, 'july'),
      different = Holiday('Other', 1, 'May');
  check(Holiday.inSameMonth(h, same) && !Holiday.inSameMonth(h, different));
  check(Holiday.avgDate([h, same]) == 8);
  final m = Movie('Casino Royale', 'Eon Productions', 'PG13'),
      defaultMovie = Movie('Example', 'Studio');
  check(defaultMovie.rating == 'PG');
  check(
    Movie.getPG([m, defaultMovie, Movie('Adult example', 'Studio', 'R')])
            .length ==
        2,
  );
  check(Movie.getPG([]).isEmpty);
  print('Assignment 4 self-tests passed');
}

void main(List<String> args) {
  if (args.contains('--self-test')) {
    selfTest();
    return;
  }
  try {
    print('Q1: BankAccount');
    final account = BankAccount(accountID: 'DEMO-001', balance: 1000);
    account.deposit(250);
    print('Withdraw 300: ${account.withdraw(300)}');
    print('Balance: ${account.balance}');
    print('\nQ2: Holiday');
    final independence = Holiday('Independence Day', 4, 'July'),
        other = Holiday('Example holiday', 14, 'July');
    print('Same month: ${Holiday.inSameMonth(independence, other)}');
    print('Average day: ${Holiday.avgDate([independence, other])}');
    print('\nQ3: Movie');
    final casino = Movie('Casino Royale', 'Eon Productions', 'PG13');
    final movies = [
      casino,
      Movie('Default-rating example', 'Studio'),
      Movie('Other example', 'Studio', 'R'),
    ];
    for (final movie in Movie.getPG(movies)) {
      print(movie);
    }
  } on ArgumentError catch (e) {
    stderr.writeln(e.message);
    exitCode = 1;
  }
}
