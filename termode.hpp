/* disable terminal line buffer and restore normal function
 */

class
termode
{
    private:
    struct termios t_saved;

    public:
    void
    nolinebuf()
    {
        struct termios t;

        /* Set terminal to single character mode */
        tcgetattr(fileno(stdin), &t);
        t_saved = t;
        t.c_lflag &= (~ICANON & ~ECHO);
        t.c_cc[VTIME] = 0;
        t.c_cc[VMIN] = 1;
        if (tcsetattr(fileno(stdin), TCSANOW, &t) < 0)
        {
            cerr << "Unable to set terminal to single character mode" << endl;
            exit(-1);
        }
    }

    void
    termrestore()
    {
        /* Restore terminal mode */
        if (tcsetattr(fileno(stdin), TCSANOW, &t_saved) < 0)
        {
            cerr << "Unable to restore terminal mode" << endl;
            exit(-1);
        }
    }
};
