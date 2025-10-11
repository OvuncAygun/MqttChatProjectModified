# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/home/runner/workspace/build/paho-mqtt-c-prefix/src/paho-mqtt-c")
  file(MAKE_DIRECTORY "/home/runner/workspace/build/paho-mqtt-c-prefix/src/paho-mqtt-c")
endif()
file(MAKE_DIRECTORY
  "/home/runner/workspace/build/paho-mqtt-c-prefix/src/paho-mqtt-c-build"
  "/home/runner/workspace/build/paho-mqtt-c-prefix"
  "/home/runner/workspace/build/paho-mqtt-c-prefix/tmp"
  "/home/runner/workspace/build/paho-mqtt-c-prefix/src/paho-mqtt-c-stamp"
  "/home/runner/workspace/build/paho-mqtt-c-prefix/src"
  "/home/runner/workspace/build/paho-mqtt-c-prefix/src/paho-mqtt-c-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/runner/workspace/build/paho-mqtt-c-prefix/src/paho-mqtt-c-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/runner/workspace/build/paho-mqtt-c-prefix/src/paho-mqtt-c-stamp${cfgdir}") # cfgdir has leading slash
endif()
