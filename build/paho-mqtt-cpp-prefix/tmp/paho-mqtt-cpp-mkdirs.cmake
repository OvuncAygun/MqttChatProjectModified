# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp")
  file(MAKE_DIRECTORY "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp")
endif()
file(MAKE_DIRECTORY
  "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp-build"
  "/home/runner/workspace/build/paho-mqtt-cpp-prefix"
  "/home/runner/workspace/build/paho-mqtt-cpp-prefix/tmp"
  "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp-stamp"
  "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src"
  "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/runner/workspace/build/paho-mqtt-cpp-prefix/src/paho-mqtt-cpp-stamp${cfgdir}") # cfgdir has leading slash
endif()
