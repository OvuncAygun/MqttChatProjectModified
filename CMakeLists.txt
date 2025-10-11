cmake_minimum_required(VERSION 3.10)
project(MQTTClient)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Add external dependencies directory
set(EXTERNAL_DIR ${CMAKE_CURRENT_SOURCE_DIR}/external)

# Find OpenSSL
execute_process(
    COMMAND pkg-config --variable=prefix openssl
    OUTPUT_VARIABLE OPENSSL_ROOT_DIR
    OUTPUT_STRIP_TRAILING_WHITESPACE
)

# Download and build Paho MQTT C library
include(ExternalProject)

ExternalProject_Add(
    paho-mqtt-c
    GIT_REPOSITORY https://github.com/eclipse/paho.mqtt.c.git
    GIT_TAG v1.3.13
    UPDATE_DISCONNECTED TRUE
    CMAKE_ARGS
        -DCMAKE_INSTALL_PREFIX=${EXTERNAL_DIR}/install
        -DOPENSSL_ROOT_DIR=${OPENSSL_ROOT_DIR}
        -DPAHO_WITH_SSL=ON
        -DPAHO_ENABLE_TESTING=OFF
        -DPAHO_HIGH_PERFORMANCE=ON
    BUILD_COMMAND cmake --build .
    INSTALL_COMMAND cmake --install .
)

# Download and build Paho MQTT C++ library
ExternalProject_Add(
    paho-mqtt-cpp
    DEPENDS paho-mqtt-c
    GIT_REPOSITORY https://github.com/eclipse/paho.mqtt.cpp.git
    GIT_TAG v1.2.0
    UPDATE_DISCONNECTED TRUE
    CMAKE_ARGS
        -DCMAKE_INSTALL_PREFIX=${EXTERNAL_DIR}/install
        -DCMAKE_PREFIX_PATH=${EXTERNAL_DIR}/install
        -DPAHO_BUILD_STATIC=ON
        -DPAHO_BUILD_SHARED=ON
    BUILD_COMMAND cmake --build .
    INSTALL_COMMAND cmake --install .
)

# Include directories
include_directories(${EXTERNAL_DIR}/install/include)
link_directories(${EXTERNAL_DIR}/install/lib)

# Main executable
add_executable(mqtt_client src/main.cpp src/MQTTClient.cpp)

# Add dependencies
add_dependencies(mqtt_client paho-mqtt-c paho-mqtt-cpp)

# Link libraries
target_link_libraries(mqtt_client
    paho-mqttpp3
    paho-mqtt3as
    ssl
    crypto
    pthread
)
