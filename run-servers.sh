#!/bin/bash

# Default number of instances is 2
NUM_INSTANCES=${1:-2}
START_PORT=9090

echo "Starting $NUM_INSTANCES server instances..."

for ((i=0; i<NUM_INSTANCES; i++))
do
    PORT=$((START_PORT + i))
    echo "Launching instance on port $PORT..."
    
    # Run in the background
    cd ribbon-server
    ./mvnw spring-boot:run -DskipTests -Dspring-boot.run.arguments="--server.port=$PORT" > "server_$PORT.log" 2>&1 &
    cd ..
    
    # Small sleep to avoid port conflicts during startup and registry flooding
    sleep 5
done

echo "All $NUM_INSTANCES instances are launching. Check logs/Eureka for status."
