#pragma once

// Standard headers
#include <iostream>
#include <string>

namespace utils {
    template<typename... Args>
    void errorln(Args... args) {
        ((std::cerr << " " << args), ...);
        std::cerr << "\n";
    }

    template<typename... Args>
    void error(Args... args) {
        ((std::cerr << " " << args), ...);
    }

    template<typename... Args>
    void println(Args... args) {
        ((std::cout << " " << args), ...);
        std::cout << "\n";
    }

    template<typename... Args>
    void print(Args... args) {
        ((std::cout << " " << args), ...);
    }

    std::string in(std::string prompt = ""){
        if (!prompt.empty()) {
            std::cout << prompt;
        }
        std::string input;
        std::getline(std::cin, input);
        return input;
    }
}