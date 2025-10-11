#include "MQTTClient.h"
#include <iostream>
#include <string>
#include <thread>
#include <chrono>
#include <ctime>
#include <iomanip>
#include <sstream>
#include <limits>

std::string getCurrentTime() {
    auto now = std::chrono::system_clock::now();
    auto time = std::chrono::system_clock::to_time_t(now);
    std::stringstream ss;
    ss << std::put_time(std::localtime(&time), "%Y-%m-%d %H:%M:%S");
    return ss.str();
}

void printMenu() {
    std::cout << "\n=== MQTT Client Menu ===" << std::endl;
    std::cout << "1. Publish message" << std::endl;
    std::cout << "2. Subscribe to topic" << std::endl;
    std::cout << "3. Show connection status" << std::endl;
    std::cout << "4. Exit" << std::endl;
    std::cout << "Choose an option: ";
}

int main(int argc, char* argv[]) {
    const std::string BROKER = "tcp://broker.hivemq.com:1883";
    std::string clientId = "cpp_client_";
    
    if (argc > 1) {
        clientId += argv[1];
    } else {
        clientId += std::to_string(std::chrono::system_clock::now().time_since_epoch().count());
    }
    
    std::cout << "=== C++ MQTT Communication Client ===" << std::endl;
    std::cout << "Broker: " << BROKER << std::endl;
    std::cout << "Client ID: " << clientId << std::endl;
    std::cout << "================================\n" << std::endl;
    
    MQTTClient mqttClient(BROKER, clientId);
    
    mqttClient.setMessageCallback([](const std::string& topic, const std::string& message) {
        std::cout << "\n[" << getCurrentTime() << "] Message received on topic '" << topic << "':" << std::endl;
        std::cout << "  " << message << std::endl;
        std::cout << "\nEnter your choice: ";
        std::cout.flush();
    });
    
    if (!mqttClient.connect()) {
        std::cerr << "Failed to connect to broker. Exiting." << std::endl;
        return 1;
    }
    
    bool running = true;
    
    while (running) {
        printMenu();
        
        int choice;
        if (!(std::cin >> choice)) {
            std::cin.clear();
            std::cin.ignore(std::numeric_limits<std::streamsize>::max(), '\n');
            std::cout << "Invalid input. Please enter a number." << std::endl;
            continue;
        }
        std::cin.ignore();
        
        switch (choice) {
            case 1: {
                std::string topic, message;
                std::cout << "Enter topic: ";
                std::getline(std::cin, topic);
                std::cout << "Enter message: ";
                std::getline(std::cin, message);
                
                mqttClient.publish(topic, message);
                break;
            }
            case 2: {
                std::string topic;
                std::cout << "Enter topic to subscribe: ";
                std::getline(std::cin, topic);
                
                mqttClient.subscribe(topic);
                break;
            }
            case 3: {
                if (mqttClient.isConnected()) {
                    std::cout << "Status: Connected to " << BROKER << std::endl;
                } else {
                    std::cout << "Status: Disconnected" << std::endl;
                }
                break;
            }
            case 4: {
                std::cout << "Exiting..." << std::endl;
                running = false;
                break;
            }
            default: {
                std::cout << "Invalid option. Please try again." << std::endl;
                break;
            }
        }
    }
    
    mqttClient.disconnect();
    return 0;
}
