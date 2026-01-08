/* compile with $ g++ -Os -o s s.cpp
 * Blank the screen in Linux console/terminal
 * warn: does no preserve what is on the screen
 * Project Crew™ 1/8/2026
 */

#include <iostream>
#include <termios.h>
using namespace std;

#include "termode.hpp"

inline void
cursor(const bool show)
{
    cout << (show ? "\033[?25h" : "\033[?25l");
}

inline void
clearscreen()
{
    cout << "\033[2J\033[1;1H";         // ANSI
}

int
main()
{
    termode tm;

    tm.nolinebuf();
    cursor(false);
    clearscreen();
    cin.get();
    cursor(true);
    tm.termrestore();
}
