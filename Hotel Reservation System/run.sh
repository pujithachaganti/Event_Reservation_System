#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p out data
javac -d out src/main/java/hotel/Main.java
exec java -cp out hotel.Main
