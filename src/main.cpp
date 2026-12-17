#include <cstdlib>
#include <iostream>
#include <span>
#include <string_view>

namespace {

constexpr std::string_view kVersion = TIMBER_VERSION;

int run(std::span<char*> args) {
    if (args.size() == 2 && std::string_view{args[1]} == "--version") {
        std::cout << "timber " << kVersion << '\n';
        return EXIT_SUCCESS;
    }
    std::cerr << "usage: timber --version\n";
    return EXIT_FAILURE;
}

} // namespace

int main(int argc, char** argv) { return run(std::span{argv, static_cast<std::size_t>(argc)}); }
