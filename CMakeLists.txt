# Мінімальна необхідна версія CMake
cmake_minimum_required(VERSION 3.10)

# Назва проекту
project(CalculatorProject)

# Встановлюємо стандарт C++
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Додаємо статичну бібліотеку з файлу functions.cpp
add_library(calculator_lib STATIC functions.cpp)

# Додаємо виконуваний файл з main.cpp
add_executable(calculator main.cpp)

# Пов'язуємо наш виконуваний файл з нашою бібліотекою
target_link_libraries(calculator PRIVATE calculator_lib)
