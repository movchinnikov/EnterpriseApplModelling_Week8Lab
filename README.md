# Spring Boot Ribbon Load Balancing Demo

This project demonstrates Load Balancing (LB) using Netflix Ribbon and Eureka.

## Project Structure
- **ribbon-eureka-server**: The Service Registry (Eureka).
- **ribbon-server**: The Microservice (Backend). Designed to be scalable.
- **ribbon-client**: The Consumer (Frontend) that uses Ribbon to balance requests.
- **run-servers.sh**: A script to launch multiple instances of the backend server dynamically.

## Prerequisites
- Java 11+ (Compatible with Java 24)
- Maven (Wrappers provided)

## How to Run

### 1. Start Eureka Server
```bash
cd ribbon-eureka-server
./mvnw spring-boot:run
```
Wait for the server to start (check log for "Started RibbonEurekaServerApplication").

### 2. Start Multiple Backend Instances
From the root directory, run the script:
```bash
./run-servers.sh 2
```
This will launch 2 instances on ports 9090 and 9091 in the background. Logs are saved to `ribbon-server/server_9090.log` and `ribbon-server/server_9091.log`.

### 3. Start Ribbon Client
```bash
cd ribbon-client
./mvnw spring-boot:run
```

## How to Verify

1. **Eureka Dashboard**: Open [http://localhost:8761](http://localhost:8761). You should see `SERVER` with `(2)` instances (status UP).
2. **Load Balancing**: Open [http://localhost:8888/client/frontend](http://localhost:8888/client/frontend).
3. **Refresh the page**: The response will alternate between:
   - `Port : 9090`
   - `Port : 9091`

This confirms that Ribbon is successfully load balancing the requests across available instances.
