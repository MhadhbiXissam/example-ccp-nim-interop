#include "point.hpp"
#include <cmath>
#include <iostream>

Point::Point(float x, float y) : x(x), y(y) {}
Point::Point() {
    this->x = 0.0 ; this->y = 0.0 ; 
}

Point::~Point() {
    std::cout << "destructor called ...." << std::endl ; 
}
float Point::length() const {
    return std::sqrt(x * x + y * y);
}
