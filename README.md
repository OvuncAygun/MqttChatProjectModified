# C++ MQTT Communication Platform for Design Patterns Course

## Overview
This is a C++ MQTT client application designed for classroom use. Students will use this platform to learn design patterns while building distributed applications that communicate via MQTT.

## What is MQTT?

MQTT works like a **post office system**:
- **Broker** (broker.hivemq.com): The central post office that routes all messages
- **Topic**: A mailbox address (e.g., `/class/team1/sensors`)
- **Publish**: Sending a message to a topic (putting a letter in the mailbox)
- **Subscribe**: Listening for messages on a topic (checking your mailbox)

**Key Advantage**: Your applications don't need to know each other's IP addresses. They just need to know the topic name!

## Quick Start

### 1. Remix This Project
- Click the **3 dots** (⋯) menu in the top-right corner
- Select **"Fork Repl"** to create your own copy
- Your copy will have all the code and be ready to run

### 2. Run the Application
The MQTT Client will start automatically. You'll see:
```
=== C++ MQTT Communication Client ===
Broker: tcp://broker.hivemq.com:1883
Client ID: cpp_client_[unique_number]
================================

Connecting to MQTT broker: tcp://broker.hivemq.com:1883...
Connected successfully!

=== MQTT Client Menu ===
1. Publish message
2. Subscribe to topic
3. Show connection status
4. Exit
Choose an option:
```

### 3. Test It Yourself

**First**: Subscribe to a topic to receive messages
```
Choose option: 2
Enter topic to subscribe: /mytest/hello
```

**Then**: Publish a message (in a new terminal or after subscribing)
```
Choose option: 1
Enter topic: /mytest/hello
Enter message: Hello MQTT!
```

You'll see your own message appear with a timestamp!

## Using MQTT for Class Communication

### Scenario: Temperature Monitoring System
Your team is building a distributed temperature monitoring system.

**Student 1** (Sensor Simulator):
- Subscribes to: `/class/control/sensor1`
- Publishes to: `/class/data/temperature`

**Student 2** (Data Processor):
- Subscribes to: `/class/data/temperature`
- Publishes to: `/class/alerts/high-temp`

**Student 3** (Alert Display):
- Subscribes to: `/class/alerts/high-temp`

### Topic Naming Convention
Use this format: `/class/[team-name]/[component]/[data-type]`

Examples:
- `/class/team1/sensors/temperature`
- `/class/team1/controller/commands`
- `/class/team2/display/alerts`

## Building on This Foundation

### Project Structure
```
/
├── src/
│   ├── main.cpp          # Menu interface (YOU CAN MODIFY THIS)
│   ├── MQTTClient.h      # MQTT wrapper header
│   └── MQTTClient.cpp    # MQTT implementation
├── CMakeLists.txt        # Build configuration
└── build/                # Compiled output
```

### How to Modify for Your Assignment

1. **Keep the MQTTClient class** - It handles all MQTT operations
2. **Modify main.cpp** to:
   - Remove the menu system
   - Add your specific logic (sensor simulation, data processing, etc.)
   - Use design patterns (Observer, Strategy, Factory, etc.)

### Example: Removing the Menu

Replace the menu loop in `main.cpp` with your own logic:

```cpp
// Subscribe to a topic
mqttClient.subscribe("/class/team1/sensors");

// Set up message handler
mqttClient.setMessageCallback([](const std::string& topic, const std::string& message) {
    std::cout << "Received: " << message << std::endl;
    // Process the message using your design pattern implementation
});

// Publish data periodically
while (running) {
    std::string data = generateSensorData();  // Your function
    mqttClient.publish("/class/team1/sensors", data);
    std::this_thread::sleep_for(std::chrono::seconds(5));
}
```

## MQTTClient API Reference

```cpp
// Connect to broker
bool connect();

// Disconnect from broker
void disconnect();

// Publish a message
bool publish(const std::string& topic, const std::string& message, int qos = 1);

// Subscribe to a topic
bool subscribe(const std::string& topic, int qos = 1);

// Set callback for incoming messages
void setMessageCallback(std::function<void(const std::string& topic, const std::string& message)> callback);

// Check connection status
bool isConnected() const;
```

## Building Your Code

After making changes:
1. The code rebuilds automatically
2. Restart the workflow to see your changes
3. Check the console for any errors

Or manually rebuild:
```bash
cd build
cmake --build .
```

## Troubleshooting

### "Message received from unknown sender"
- MQTT topics are **public** on broker.hivemq.com
- Other people worldwide might use the same topic names
- **Solution**: Use unique topic names like `/class2025/yourname/topic`

### "I don't receive my own messages"
- By default, MQTT clients **do** receive their own published messages if subscribed
- Make sure you subscribed to the exact same topic (topics are case-sensitive!)
- Check: `/test` ≠ `/Test` ≠ `/test/`

### "Connection failed"
- Check your internet connection
- The public HiveMQ broker might be temporarily down
- Try restarting your Repl

## Design Pattern Integration

This platform is perfect for practicing:
- **Observer Pattern**: MQTT subscribe/publish naturally implements observer
- **Strategy Pattern**: Different message processing strategies
- **Factory Pattern**: Creating different message types
- **Command Pattern**: Sending commands via MQTT topics
- **State Pattern**: Managing device states across the network

See `STUDENT_GUIDE.md` for detailed exercises!

## Important Notes

⚠️ **Public Broker**: broker.hivemq.com is public. Don't send sensitive data!
⚠️ **No Persistence**: Messages are delivered to currently connected clients only
⚠️ **QoS Level 1**: Messages delivered at least once (possible duplicates)

## Resources

- [MQTT Essentials](https://www.hivemq.com/mqtt-essentials/)
- [Eclipse Paho C++ Documentation](https://github.com/eclipse/paho.mqtt.cpp)
- [HiveMQ Public Broker](https://www.hivemq.com/mqtt/public-mqtt-broker/)

## Professor's Notes

To distribute this to your class:
1. Make this Repl **public** (click Repl name → toggle "Private" off)
2. Share the Repl URL with students
3. Students click "Fork" to get their own copy
4. All students will connect to the same broker and can communicate!

---
*Happy Coding! Remember: MQTT makes distributed systems fun and easy to learn.* 🚀
