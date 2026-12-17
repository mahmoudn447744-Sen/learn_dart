// theater_task "mahmoud nabil"

import 'dart:io';

void main() {
  bool answer = true;

  // List of theater seats
  List<List<String>> seats = [
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
  ];

  // Map to store bookings data
  Map<String, Map<String, String>> bookings = {};

  print('Welcome to our theater');

  while (answer) {
    print('press 1 to book a new seat');
    print('press 2 to show theater seats');
    print('press 3 to show users');
    print('press 4 to exit');

    // Get user choice
    String choice = stdin.readLineSync()!;

    if (choice == '1') {
      print('Enter row (1-5) or exit to quit');
      String input = stdin.readLineSync()!;

      if (input == 'exit') {
        break;
      }

      int row = int.parse(input);

      print('Enter column (1-5)');
      String colInput = stdin.readLineSync()!;
      int col = int.parse(colInput);

      // Check if row and column are valid
      if (row < 1 || row > 5 || col < 1 || col > 5) {
        print('Invalid row or column');
        continue;
      }

      // Check if seat is available
      if (seats[row - 1][col - 1] == 'B') {
        print('Seat is already booked');
        continue;
      }

      print('Enter your name');
      String name = stdin.readLineSync()!;

      print('Enter your phone number');
      String phone = stdin.readLineSync()!;

      // Book the seat
      seats[row - 1][col - 1] = 'B';

      bookings['$row-$col'] = {'name': name, 'phone': phone};

      print('Seat booked successfully');
    } else if (choice == '2') {
      print('Theater seats:');

      for (int i = 0; i < seats.length; i++) {
        for (int j = 0; j < seats[i].length; j++) {
          stdout.write('${seats[i][j]} ');
        }
        print('');
      }
    } else if (choice == '3') {
      print('Users:');

      bookings.forEach((key, value) {
        print('Seat: $key, Name: ${value['name']}, Phone: ${value['phone']}');
      });
    } else if (choice == '4') {
      break;
    } else {
      print('Invalid choice');
    }

    print('Want to continue? (y/n)');
    String continueChoice = stdin.readLineSync()!;

    if (continueChoice == 'n') {
      answer = false;
    }
  }

  // Print final theater seats
  print('Final theater seats:');

  for (int i = 0; i < seats.length; i++) {
    for (int j = 0; j < seats[i].length; j++) {
      stdout.write('${seats[i][j]} ');
    }
    
  }

  // Print final bookings
  print('Final bookings:');

  bookings.forEach((key, value) {
    print('Seat: $key, Name: ${value['name']}, Phone: ${value['phone']}');
  });

  print('See you');
}
