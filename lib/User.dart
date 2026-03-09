class User {
  final String? email;
  final String? thumbnail;
  final String? phone;
  final String? nat;
  final Username? username;

  User({
    this.username,
    this.email,
    this.thumbnail,
    this.phone,
    this.nat,  
  });
}

class Username {
  final String? title;
  final String? first;
  final String? last;

  Username({
    this.title,
    this.first,
    this.last,
  });
}
