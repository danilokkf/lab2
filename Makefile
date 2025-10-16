# Визначаємо компілятор та прапорці
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17

# Назва виконуваного файлу та бібліотеки
TARGET = calculator
LIB = libcalculator.a

# Вихідні файли
SOURCES_EXE = main.cpp
SOURCES_LIB = functions.cpp
OBJECTS_EXE = $(SOURCES_EXE:.cpp=.o)
OBJECTS_LIB = $(SOURCES_LIB:.cpp=.o)

# Правило за замовчуванням
all: $(TARGET)

# Правило для створення виконуваного файлу
$(TARGET): $(OBJECTS_EXE) $(LIB)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS_EXE) -L. -lcalculator

# Правило для створення статичної бібліотеки
$(LIB): $(OBJECTS_LIB)
	ar rcs $(LIB) $(OBJECTS_LIB)

# Загальне правило для компіляції .cpp в .o
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Правило для очищення
clean:
	rm -f $(TARGET) $(LIB) $(OBJECTS_EXE) $(OBJECTS_LIB)

.PHONY: all clean
