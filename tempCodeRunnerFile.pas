procedure RootineLogo(X, Y: LongInt);
begin
    enterArea(X, Y, BORDER_WIDTH - 1, Y + 10);

    { Ligne 1 }
    TextColor(LightGreen); write('     . * # * .     ');
    write('                                                    ');
    TextColor(Green);      writeln('       /^\       ');

    { Ligne 2 }
    TextColor(LightGreen); write('   * '); TextColor(Green); write('# '); TextColor(LightGreen); write('@ ');
    TextColor(Green);      write('# '); TextColor(LightGreen); write('@ '); TextColor(Green); write('# ');
    TextColor(LightGreen); write('*   ');
    TextColor(White);      write('  ______                 _                          ');
    TextColor(Green);      write('      / '); TextColor(LightGreen); write('* '); TextColor(Green); writeln('\      ');

    { Ligne 3 }
    TextColor(Green);      write('  # '); TextColor(LightGreen); write('@ * '); TextColor(Green); write('# ');
    TextColor(LightGreen); write('@ * @ '); TextColor(Green); write('#  ');
    TextColor(White);      write(' | ___ \               | |      ');
    TextColor(LightGreen); write('\_/');
    TextColor(White);      write('                 ');
    TextColor(Green);      write('     / /'); TextColor(Brown); write('|'); TextColor(Green); writeln('\ \     ');

    { Ligne 4 }
    TextColor(LightGreen); write(' * '); TextColor(Green); write('# '); TextColor(LightGreen); write('@ ');
    TextColor(Green);      write('# '); TextColor(LightGreen); write('* '); TextColor(Green); write('# ');
    TextColor(LightGreen); write('@ '); TextColor(Green); write('# '); TextColor(LightGreen); write('* ');
    TextColor(White);      write(' | |_/ /  ___    ___   | |_      _   _ __     ___   ');
    TextColor(Green);      write('    / '); TextColor(LightGreen); write('* '); TextColor(Brown); write('|');
    TextColor(LightGreen); write(' * '); TextColor(Green); writeln('\    ');

    { Ligne 5 }
    TextColor(LightGreen); write('  * '); TextColor(Green); write('# '); TextColor(LightGreen); write('* ');
    TextColor(Brown);      write('\ | /');
    TextColor(LightGreen); write(' * '); TextColor(Green); write('#  ');
    TextColor(White);      write(' |    /  / _ \  / _ \  | __|    | | | ''_ \   / _ \  ');
    TextColor(Green);      write('   / / /'); TextColor(Brown); write('|'); TextColor(Green); writeln('\ \ \   ');

    { Ligne 6 }
    TextColor(Green);      write('     ` - '); TextColor(Brown); write('\|/'); TextColor(Green); write(' - ''   ');
    TextColor(White);      write(' | |\ \ | (_) || (_) | | |_     | | | | | | |  __/  ');
    TextColor(Green);      write('  /_/_/_'); TextColor(Brown); write('|'); TextColor(Green); writeln('\_\_\  ');

    { Ligne 7 }
    TextColor(Brown);      write('         | |       ');
    TextColor(White);      write(' \_| \_| \___/  \___/   \__|    |_| |_| |_|  \___|  ');
    TextColor(Brown);      writeln('       | |       ');

    { Ligne 8 }
    TextColor(Brown);      write('       _/   \_     ');
    TextColor(Green);      write(' ~^~._.~^~._.~^~._.~^~._.~^~._.~^~._.~^~._.~^~._.~^~');
    TextColor(Brown);      writeln('      _| |_      ');

    { Ligne 9 }
    TextColor(Brown);      write('     _/  / \  \_   ');
    TextColor(DarkGray);   write('  \___/   \_____/   \___/   \_____/   \___/   \___/ ');
    TextColor(Brown);      writeln('    _/ / \ \_    ');

    TextColor(White);
    leaveArea();
end;