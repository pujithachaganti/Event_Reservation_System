Hotel Reservation System

A responsive hotel booking and management application built with Java and browser-based HTML, CSS, and JavaScript. The backend uses the JDK HTTP server and stores hotel data in a JSON file, so the app needs no external libraries or database server.

## Requirements

- Java 17 or newer
- macOS, Linux, or Windows

## Run the application

From the project folder, run:

```sh
./run.sh
```

In VS Code, open the project folder, open **Terminal → New Terminal**, and run the same command. The script compiles the Java source, starts the server on port `8080`, and opens the website in your default browser. Keep the terminal open while using the app. Press **Ctrl+C** to stop it.

On Windows, use Git Bash or WSL to run `./run.sh`. You can also compile and launch it manually:

```sh
mkdir -p out data
javac -d out src/main/java/hotel/Main.java
java -cp out hotel.Main
```

The app uses port `8080` by default. To select another port, run:

```sh
PORT=9000 ./run.sh
```

## Features

- Search rooms by check-in, check-out, guest count, and room category.
- View Standard, Deluxe, and Suite room details, prices, amenities, and availability.
- Create reservations with customer details and automatic night and price calculations.
- Simulate payment by card, UPI, or cash, including successful and failed payments.
- Look up reservations by booking ID and cancel confirmed reservations.
- Use the admin dashboard to add, edit, and remove rooms and search reservations.
- Prevent overlapping confirmed reservations for the same room.
- Persist rooms and reservations between runs in `data/hotel.json`.

## Project structure

```text
src/main/java/hotel/Main.java                 Java server, API, domain classes, and storage
src/main/resources/public/index.html           Website markup
src/main/resources/public/style.css            Responsive styles
src/main/resources/public/app.js               Browser interactions and API calls
data/hotel.json                                Persistent hotel data (created on first run)
out/                                           Compiled Java classes (created by run.sh)
run.sh                                         Compile and launch script
```

## API routes

- `GET /api/rooms` — search available rooms
- `POST /api/bookings` — create a reservation
- `GET /api/booking?id=...` — look up a reservation
- `POST /api/cancel` — cancel a reservation
- `GET /api/admin` — view admin data
- `POST`, `PUT`, and `DELETE /api/admin/room` — manage rooms
- `POST /api/admin/booking` — look up a reservation in the admin view

This is a local demo. Payments are simulated, and the admin routes have no authentication; keep it on your local machine unless you add access controls.
