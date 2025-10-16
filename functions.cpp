#include <iostream>
#include "functions.h"

void print_hello() {
    std::cout << "Hello from the calculator library!" << std::endl;
}

int add(int a, int b) {
    return a + b;
}

int subtract(int a, int b) {
    return a - b;
}

int multiply(int a, int b) {
    return a * b;
}

float divide(int a, int b) {
    if (b == 0) {
        std::cerr << "Error: Division by zero!" << std::endl;
        return 0;
    }
    return static_cast<float>(a) / b;
}
