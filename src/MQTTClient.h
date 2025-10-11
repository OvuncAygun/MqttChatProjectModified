#pragma once

#include <string>
#include <functional>
#include <memory>
#include <mqtt/async_client.h>

class MQTTClient {
public:
    using MessageCallback = std::function<void(const std::string& topic, const std::string& message)>;

    MQTTClient(const std::string& broker, const std::string& clientId);
    ~MQTTClient();

    bool connect();
    void disconnect();
    bool publish(const std::string& topic, const std::string& message, int qos = 1);
    bool subscribe(const std::string& topic, int qos = 1);
    void setMessageCallback(MessageCallback callback);
    bool isConnected() const;

private:
    std::string broker_;
    std::string clientId_;
    std::unique_ptr<mqtt::async_client> client_;
    MessageCallback messageCallback_;
    
    class Callback : public virtual mqtt::callback {
    public:
        Callback(MQTTClient* parent) : parent_(parent) {}
        
        void connection_lost(const std::string& cause) override;
        void message_arrived(mqtt::const_message_ptr msg) override;
        void delivery_complete(mqtt::delivery_token_ptr token) override;
        
    private:
        MQTTClient* parent_;
    };
    
    std::shared_ptr<Callback> callback_;
};
