class Player {
  Player(
      {required this.name,
      this.confirmed =
          false}); // Constructor for the Player class, takes a name and an optional confirmed status (where thedefault is false)

  final String name; //name of the player
  bool confirmed; //gonna play or not

  void toggleConfirmed() {
    confirmed = !confirmed;
  }
}
