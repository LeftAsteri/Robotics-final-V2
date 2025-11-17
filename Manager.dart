class Manager {
  List<String> Usernames = ['Tiny'];
  List<String> Passwords = ['1234'];
  List<double> Cash = [10.00];
  List<double> Debt = [0.0];
  bool check = true;

  Manager();

  bool accountCheck(user, pass) {
    for (int I = 0; I < Usernames.length; I++) {
      if (Usernames[I] == user && Passwords[I] == pass) {
        return true;
      }
    }
    return false;
  }

  void register(newUser, newPass) {
    for (int I = 0; I < Usernames.length; I++) {
      if (Usernames[I] == newUser && Passwords[I] == newPass) {
        check = false;
      }
    }
    if (check == true) {
      Usernames.add(newUser);
      Passwords.add(newPass);
      Cash.add(0.0);
      Debt.add(0.0);
      print(Usernames);
      print(Passwords);
      print(Cash);
      print(Debt);
    }
  }

  int getNumber(user, pass) {
    for (int I = 0; I < Usernames.length; I++) {
      if (Usernames[I] == user && Passwords[I] == pass) {
        return I;
      }
    }
    return 0;
  }

  String getUser(accountNumber) {
    return (Usernames[accountNumber]);
  }

  String getPass(accountNumber) {
    return (Passwords[accountNumber]);
  }

  double getCash(accountNumber) {
    return (Cash[accountNumber]);
  }

  double getDebt(accountNumber) {
    return (Debt[accountNumber]);
  }

  void updateCash(amount, accountNumber) {
    if (!(Debt[accountNumber] > 0)) {
      Cash[accountNumber] = Cash[accountNumber] + amount;
    } else {
      Debt[accountNumber] = Debt[accountNumber] - amount;
      if (Debt[accountNumber] < 0) {
        Cash[accountNumber] = Cash[accountNumber] + Debt[accountNumber].abs();
        Debt[accountNumber] = 0.0;
      }
    }
    if (Cash[accountNumber] < 0) {
      Debt[accountNumber] = Debt[accountNumber] + Cash[accountNumber].abs();
      Cash[accountNumber] = 0.0;
    }
    Debt[accountNumber] = ((Debt[accountNumber] * 100).round().toDouble() / 100);
    Cash[accountNumber] = ((Cash[accountNumber] * 100).round().toDouble() / 100);
  }

  bool checkDebt(accountNumber){
    if(!(Debt[accountNumber] > 0)){
      return true;
    }else{
      return false;
      }
    }
  }

