import 'package:flutter_test/flutter_test.dart';
import 'package:to_dont_list/objects/player.dart';

void main() {
  test('new player starts unconfirmed', () {
    final player = Player(name: 'Fred');

    expect(player.name, 'Fred');
    expect(player.confirmed, false);
  }); // Test that a new player is created with the correct name and is unconfirmed

  test('player can be created as confirmed', () {
    final player = Player(
        name: 'Fred',
        confirmed: true); // Test that a player can be created as confirmed

    expect(player.confirmed, true);
  }); // Test that a player can be created as confirmed

  test('toggleConfirmed changes presence both ways', () {
    final player = Player(
        name:
            'Fred'); // Test that the toggleConfirmed method changes the confirmed status of a player both ways

    player.toggleConfirmed();
    expect(player.confirmed, true);
// key test later
    player.toggleConfirmed();
    expect(player.confirmed, false);
  });
}
