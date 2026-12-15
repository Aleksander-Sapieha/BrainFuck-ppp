#include <sourceguy/terminal.hpp>
#include <sourceguy/print.hpp>

template<typename... Args>
void printErrLn(Args&&... args) {
    terminal::set_color(TERMINAL_COLOR_RED);
    terminal::set_text_style(TERMINAL_TEXT_BOLD);
    print::errorln(std::forward<Args>(args)...);
    terminal::set_color(TERMINAL_COLOR_DEFAULT);
    terminal::set_text_style(TERMINAL_TEXT_DEFAULT);
}
