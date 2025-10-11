# C++ MQTT Communication Application

## Overview
A C++ MQTT client application for peer-to-peer communication using the HiveMQ public broker. Enables communication between modules without knowing direct IP addresses.

## Purpose
- Communicate with friends' laptops via MQTT topics
- Use public broker: broker.hivemq.com
- Publish and subscribe to messages on specific topics

## Current State
- ✅ Fully functional MQTT client
- ✅ Connected to broker.hivemq.com
- ✅ Command-line interface for interaction
- ✅ Publish messages to topics
- ✅ Subscribe to topics and receive messages
- ✅ Real-time message display with timestamps

## Recent Changes (October 11, 2025)
- Initial project setup with CMake build system
- Installed Paho MQTT C and C++ libraries from source
- Implemented MQTTClient wrapper class with publish/subscribe
- Created interactive command-line menu interface
- Configured workflow for running the application

## Project Architecture

### Structure
```
/
├── src/
│   ├── main.cpp              # CLI interface and main loop
│   ├── MQTTClient.h          # MQTT client wrapper header
│   └── MQTTClient.cpp        # MQTT client implementation
├── CMakeLists.txt            # Build configuration
├── external/                 # Downloaded MQTT libraries (git-ignored)
└── build/                    # Build output (git-ignored)
```

### Key Components
- **MQTTClient**: Wrapper class around Paho MQTT async_client
- **Main CLI**: Interactive menu for publishing and subscribing
- **External Libraries**: Paho MQTT C and C++ built from source

### Dependencies
- Eclipse Paho MQTT C library (v1.3.13)
- Eclipse Paho MQTT C++ library (v1.2.0)
- OpenSSL for secure connections
- CMake for build management

## How It Works
1. **Broker**: Central server at broker.hivemq.com (like a post office)
2. **Topics**: Mailbox addresses (e.g., /commands/production)
3. **Publish**: Send messages to a specific topic
4. **Subscribe**: Receive all messages from a topic

## Running the Application
The application runs automatically via the "MQTT Client" workflow. You can:
1. Publish messages to any topic
2. Subscribe to topics to receive messages
3. Check connection status
4. Exit when done

## Usage Example
```
1. Subscribe to topic: /friends/chat
2. Friends publish to: /friends/chat
3. Messages appear instantly with timestamps
```

## User Preferences
- Language: C++ with modern standards (C++17)
- Build system: CMake
- MQTT Broker: HiveMQ public broker (broker.hivemq.com)
