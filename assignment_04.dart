class BankAccount {
  String accountID;
  double balance;

  BankAccount(this.accountID, this.balance);

  bool withdraw(double amount) {
    if (amount > balance) {
      return false;
    }
    balance -= amount;
    return true;
  }

  void deposit(double amount) {
    balance += amount;
  }
}

class Holiday {
  String name;
  int day;
  String month;

  Holiday(this.name, this.day, this.month);

  static bool inSameMonth(Holiday first, Holiday second) {
    return first.month.toLowerCase() == second.month.toLowerCase();
  }

  static double avgDate(List<Holiday> holidays) {
    int total = 0;
    for (int i = 0; i < holidays.length; i++) {
      total += holidays[i].day;
    }
    return total / holidays.length;
  }
}

class Movie {
  String title;
  String studio;
  String rating;

  Movie(this.title, this.studio, [this.rating = 'PG']);

  static List<Movie> getPG(List<Movie> movies) {
    List<Movie> result = [];
    for (int i = 0; i < movies.length; i++) {
      if (movies[i].rating.contains('PG')) {
        result.add(movies[i]);
      }
    }
    return result;
  }

  String toString() {
    return '$title ($studio), $rating';
  }
}

void main() {
  print('Q1: BankAccount');
  BankAccount account = BankAccount('DEMO-001', 1000);
  account.deposit(250);
  print('Withdraw 300: ${account.withdraw(300)}');
  print('Balance: ${account.balance}');

  print('');
  print('Q2: Holiday');
  Holiday independence = Holiday('Independence Day', 4, 'July');
  Holiday other = Holiday('Example holiday', 14, 'July');
  print('Same month: ${Holiday.inSameMonth(independence, other)}');
  print('Average day: ${Holiday.avgDate([independence, other])}');

  print('');
  print('Q3: Movie');
  List<Movie> movies = [
    Movie('Casino Royale', 'Eon Productions', 'PG13'),
    Movie('Default-rating example', 'Studio'),
    Movie('Other example', 'Studio', 'R'),
  ];
  List<Movie> pg = Movie.getPG(movies);
  for (int i = 0; i < pg.length; i++) {
    print(pg[i]);
  }
}
