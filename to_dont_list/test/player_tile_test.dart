import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:to_dont_list/objects/player.dart';
import 'package:to_dont_list/widgets/player_tile.dart';

void main() {
  testWidgets('shows an unconfirmed player', (tester) async {
    final player = Player(
        name:
            'Brasil'); // Create a new Player object with the name 'Brasil' and default confirmed status (false)

    await tester.pumpWidget(
      // Build the widget tree for testing
      MaterialApp(
        home: Scaffold(
          body: PlayerTile(
            player: player,
            onToggle:
                () {}, // Callback for when the player is tapped (empty function for testing)
            onRemove:
                () {}, // Callback for when the remove button is pressed (empty function for testing)
          ),
        ),
      ),
    );

    expect(find.text('Brasil'),
        findsOneWidget); // Verify that the player's name is displayed
    expect(find.text('Not confirmed'),
        findsOneWidget); // Verify that the player's confirmed status is displayed as 'Not confirmed'
    expect(find.byIcon(Icons.radio_button_unchecked),
        findsOneWidget); // Verify that the unconfirmed icon is displayed
  });

  testWidgets('shows a confirmed player', (tester) async {
    // Test that a confirmed player is displayed correctly
    final player = Player(name: 'Brasil', confirmed: true);

    await tester.pumpWidget(
      // Build the widget tree for testing
      MaterialApp(
        home: Scaffold(
          body: PlayerTile(
            player: player,
            onToggle: () {},
            onRemove: () {},
          ),
        ),
      ),
    );

    expect(find.text('Confirmed'),
        findsOneWidget); // Verify that the player's confirmed status is displayed as 'Confirmed'
    expect(find.byIcon(Icons.check_circle),
        findsOneWidget); // Verify that the confirmed icon is displayed
  });

  testWidgets('calls onToggle when player is tapped', (tester) async {
    // Test that the onToggle callback is called when the player is tapped
    final player = Player(name: 'Brasil');
    var taps =
        0; // Counter to track the number of times the onToggle callback is called

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PlayerTile(
            player: player,
            onToggle: () => taps++,
            onRemove: () {},
          ),
        ),
      ),
    );

    await tester
        .tap(find.text('Brasil')); // Simulate a tap on the player's name
    expect(taps, 1); // Verify that the onToggle callback was called once
  });

  testWidgets('calls onRemove when delete button is tapped', (tester) async {
    final player = Player(name: 'Brasil');
    var removals = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PlayerTile(
            player: player,
            onToggle: () {},
            onRemove: () => removals++,
          ),
        ),
      ),
    );

    await tester.tap(find.byTooltip('Remove Brasil'));
    expect(removals, 1);
  });
}
