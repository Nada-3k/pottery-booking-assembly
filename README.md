# Pottery Class Booking System

A menu-driven booking program written in 8086 assembly. It lists pottery classes, books one, and calculates the price with an optional 15% member discount.

![Main menu](screenshots/menu.png)

## Features

- Show the available classes and prices
- Book a class by number
- Calculate the total for a number of sessions, with the member discount
- Handle invalid input, and pricing before a class is chosen

| Class list | Member price |
|---|---|
| ![Class list](screenshots/class-list.png) | ![Member price](screenshots/member-price.png) |

## Run it

1. Install emu8086 or another 8086 assembler and emulator.
2. Keep the three files in `src/` together and open `main.asm`.
3. Assemble and run it.

| File | Purpose |
|---|---|
| `main.asm` | Menu, booking and pricing |
| `INDEC.asm` | Reads a decimal number from the keyboard |
| `OUTDEC.asm` | Prints a decimal number |

## Known limits

The number of sessions is read as one digit, and the member question expects a capital `Y` or `N`.

## About

Group project (four students) for CS 206, Princess Nourah bint Abdulrahman University, 2025. `INDEC` and `OUTDEC` are standard textbook input and output procedures, not original work.
