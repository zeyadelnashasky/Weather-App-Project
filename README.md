# 🌦️ Real-Time Microservices Weather Application

A robust, containerized microservices application designed to provide real-time weather updates globally. Built with a polyglot architecture (Go, Python, Node.js) and a centralized MySQL database.

## 🚀 Project Overview

This project is a modern weather dashboard where users can sign up, log in, and search for real-time weather data by city. The architecture follows the **Microservices Pattern**, ensuring each service is independent, stateless, and scalable.

## 🏗️ Architecture Design

The system is composed of four primary components:

### 1. Authentication Service (Go)
- **Role:** Handles user identity and security.
- **Functionality:** Manages user registration (Sign-up) and authentication (Login).
- **Tech Stack:** Go (Golang), MySQL Driver.

### 2. Weather-Client Service (Python)
- **Role:** Data aggregator and API proxy.
- **Functionality:** Communicates with the **Open WeatherAPI** via the **RapidAPI** platform[cite: 2]. It processes incoming city requests, fetches live weather JSON data, and returns results to the GUI[cite: 2].
- **Tech Stack:** Python, Requests library.

### 3. Graphical User Interface (Node.js/JS)
- **Role:** User Interaction & Presentation.
- **Functionality:** A responsive dashboard for inputs (Sign-up/Login/Search). It coordinates traffic between the Auth service and the Weather service to display data visually.
- **Tech Stack:** Node.js, JavaScript, HTML5, CSS3.

### 4. Database Layer (MySQL)
- **Role:** Persistent Storage.
- **Functionality:** Stores user credentials and profile data securely.
- **Type:** Stateful Service.

---

## 🛡️ Infrastructure & Reliability

- **Containerization:** Every service is Dockerized with optimized multi-stage builds to minimize image size.
- **Service Discovery:** Services communicate via internal DNS names within the container network.
- **Scalability:** The stateless nature of the Auth and Weather services allows for horizontal scaling behind a Load Balancer.

---

## 🛠️ Key Implementation Steps

1.  **API Integration:** Subscribed to **Open WeatherAPI** on RapidAPI to leverage high-accuracy global weather data.
2.  **Security:** Implemented unique API Key authentication to protect and rate-limit data fetching.
3.  **Cross-Service Communication:** Configured services to communicate seamlessly (GUI -> Auth / GUI -> Weather-Client).
4.  **Deployment:** Successfully deployed in a live environment where services connect to fetch real-time data.

## ⚙️ Installation & Setup

### Local DNS Configuration
To access the application via a friendly URL, add your machine's IP to the `/etc/hosts` file (Linux/Mac) or the hosts file on Windows:
```bash
# Example: Replace with your actual node IP
192.168.190.130    weatherapp.local
