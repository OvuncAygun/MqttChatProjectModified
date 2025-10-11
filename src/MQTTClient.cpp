#include "MQTTClient.h"
#include <iostream>
#include <chrono>
#include <thread>

MQTTClient::MQTTClient(const std::string& broker, const std::string& clientId)
    : broker_(broker), clientId_(clientId) {
    client_ = std::make_unique<mqtt::async_client>(broker_, clientId_);
    callback_ = std::make_shared<Callback>(this);
    client_->set_callback(*callback_);
}

MQTTClient::~MQTTClient() {
    if (isConnected()) {
        disconnect();
    }
}

bool MQTTClient::connect() {
    try {
        mqtt::connect_options connOpts;
        connOpts.set_keep_alive_interval(20);
        connOpts.set_clean_session(true);
        
        std::cout << "Connecting to MQTT broker: " << broker_ << "..." << std::endl;
        
        auto tok = client_->connect(connOpts);
        tok->wait();
        
        std::cout << "Connected successfully!" << std::endl;
        return true;
    } catch (const mqtt::exception& exc) {
        std::cerr << "Error connecting: " << exc.what() << std::endl;
        return false;
    }
}

void MQTTClient::disconnect() {
    try {
        std::cout << "Disconnecting..." << std::endl;
        auto tok = client_->disconnect();
        tok->wait();
        std::cout << "Disconnected." << std::endl;
    } catch (const mqtt::exception& exc) {
        std::cerr << "Error disconnecting: " << exc.what() << std::endl;
    }
}

bool MQTTClient::publish(const std::string& topic, const std::string& message, int qos) {
    try {
        auto msg = mqtt::make_message(topic, message);
        msg->set_qos(qos);
        
        auto tok = client_->publish(msg);
        tok->wait();
        
        std::cout << "Message published to topic '" << topic << "': " << message << std::endl;
        return true;
    } catch (const mqtt::exception& exc) {
        std::cerr << "Error publishing: " << exc.what() << std::endl;
        return false;
    }
}

bool MQTTClient::subscribe(const std::string& topic, int qos) {
    try {
        client_->subscribe(topic, qos)->wait();
        std::cout << "Subscribed to topic: " << topic << std::endl;
        return true;
    } catch (const mqtt::exception& exc) {
        std::cerr << "Error subscribing: " << exc.what() << std::endl;
        return false;
    }
}

void MQTTClient::setMessageCallback(MessageCallback callback) {
    messageCallback_ = callback;
}

bool MQTTClient::isConnected() const {
    return client_->is_connected();
}

void MQTTClient::Callback::connection_lost(const std::string& cause) {
    std::cout << "\nConnection lost";
    if (!cause.empty()) {
        std::cout << ": " << cause;
    }
    std::cout << std::endl;
}

void MQTTClient::Callback::message_arrived(mqtt::const_message_ptr msg) {
    if (parent_->messageCallback_) {
        parent_->messageCallback_(msg->get_topic(), msg->to_string());
    }
}

void MQTTClient::Callback::delivery_complete(mqtt::delivery_token_ptr token) {
}
