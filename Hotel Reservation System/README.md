# Atelier House — Hotel Booking System

A responsive hotel booking and management app with a dependency-free Java HTTP backend. It uses the JDK HTTP server and saves rooms and reservations in `data/hotel.json`.

## Run locally

Requirements: Java 17 or newer.

```sh
./run.sh
```

Then open [http://localhost:8080](http://localhost:8080). Set `PORT` to use another port, for example `PORT=9000 ./run.sh`. Stop with Ctrl+C. The initial rooms are added to `data/hotel.json` on first launch.

## Features

- Search by date, guests and room category; availability is computed against confirmed stays and overlapping dates are blocked.
- Book a room, calculate the stay total, simulate a successful or declined card/UPI payment, and get a unique reservation ID. Cash reservations show payment as Pending.
- Look up and cancel reservations by ID. Cancelled reservations free the dates for a new booking.
- Admin dashboard: create, edit, remove rooms, search reservations by booking ID or guest, and review payment and reservation status.
- OOP model with `Room` and category subclasses, `Customer`, `Booking`, `Payment`, `Hotel`-style persistence/service responsibilities in `Store` and `BookingManager`.
- JSON file persistence across restarts.

## Project structure

```text
src/main/java/hotel/Main.java          Java server, domain model, API and JSON storage
src/main/resources/public/index.html   Website structure
src/main/resources/public/style.css    Responsive styles
src/main/resources/public/app.js       Booking and admin interactions
data/hotel.json                        Persistent room and booking records
run.sh                                  Compile and launch
```

## API overview

`GET /api/rooms?checkIn=YYYY-MM-DD&checkOut=YYYY-MM-DD&guests=2&type=Deluxe` lists matching rooms. `POST /api/bookings` creates a reservation; include `name`, `email`, `phone`, `roomId`, `checkIn`, `checkOut`, `guests`, `method` and optional `simulate: "Failed"`. `GET /api/booking?id=...` looks up a reservation, `POST /api/cancel` cancels it, `GET /api/admin` returns admin data, and `/api/admin/room` supports `POST`, `PUT`, and `DELETE` for room management.

This starter app intentionally has no authentication, so deploy it only behind an appropriate access control layer before exposing the admin endpoint publicly.
