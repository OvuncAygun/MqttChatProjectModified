# Install script for directory: /home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/runner/workspace/external/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set path to fallback-tool for dependency-resolution.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/nix/store/gnqvmr5fm2lpaq767834xc42z1qgx5ka-clang-wrapper-14.0.6/bin/objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/mqtt" TYPE FILE FILES
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/async_client.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/buffer_ref.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/buffer_view.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/callback.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/client.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/connect_options.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/create_options.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/delivery_token.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/disconnect_options.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/exception.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/iaction_listener.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/iasync_client.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/iclient_persistence.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/message.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/properties.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/response_options.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/server_response.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/ssl_options.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/string_collection.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/subscribe_options.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/thread_queue.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/token.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/topic.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/types.h"
    "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp/src/mqtt/will_options.h"
    )
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp-build/src/mqtt/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
