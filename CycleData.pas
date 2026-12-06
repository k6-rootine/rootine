{
Cette unite stocke les parametres du cycle et sa progression (session, phase, etat).
}
unit CycleData;

interface 
    type 
        {Le type de cycle.
            CUSTOM : les durees sont choisies par l'utilisateur.
            POMODORO : le cycle Pomodoro classique. L'unite ne definit pas elle-meme de valeurs par defaut, l'appelant doit les passer a initialiseCycle. }
        TMode = (CUSTOM, POMODORO, NONE_MODE);

        {La phase de la session dans laquelle se trouve actuellement l'utilisateur. (Avec LONG_BREAK toutes les N sessions de concentration)}
        TPhaseSession = (FOCUS, SHORT_BREAK, LONG_BREAK, NONE_PHASESESSION);

        {L'etat du cycle dans lequel se trouve actuellement l'utilisateur.}
        TState = (NOT_STARTED, IN_PROGRESS, FINISHED, ABANDONED, NONE_STATE);

        {Description complete d'un cycle.}
        TCycle = Record
            mode: TMode;
            focusDuration, shortBreakDuration, longBreakDuration,
            nbSessionsBeforeLongBreak, currentSession: LongInt;
            currentPhase: TPhaseSession;
            state: TState;
        end;

    {Cree un nouveau cycle, pret a etre demarre.
    Le cycle commence a l'etat NOT_STARTED, a la session 0 et a la phase FOCUS.
    @param mode                       Le mode du cycle (CUSTOM ou POMODORO).
    @param focusDuration              Duree d'une phase de concentration (doit etre > 0 pour pouvoir demarrer le cycle).
    @param shortBreakDuration         Duree d'une pause courte.
    @param longBreakDuration          Duree d'une pause longue.
    @param nbSessionsBeforeLongBreak  Nombre de sessions de concentration avant chaque pause longue (0 = pas de pause longue).
    @returns le cycle initialise.}
    function initialiseCycle(mode: TMode; focusDuration, shortBreakDuration, longBreakDuration,
            nbSessionsBeforeLongBreak: LongInt): TCycle;
    
    { @param cycle  Le cycle a consulter.
    @returns le mode (CUSTOM ou POMODORO) du cycle. }
    function getMode(cycle: Tcycle): TMode;

    { @param cycle  Le cycle a consulter.
    @returns Le numero de la session de concentration en cours (0 si le cycle n'est pas demarre). }
    function getCurrentSession(cycle: TCycle): LongInt;

    { @param cycle  Le cycle a consulter.
    @returns La phase en cours (FOCUS, SHORT_BREAK ou LONG_BREAK). }
    function getCurrentPhase(cycle: Tcycle): TPhaseSession;

    { @param cycle  Le cycle a consulter.
    @returns La duree de la phase en cours, tiree du parametre correspondant (concentration, pause courte ou pause longue). }
    function getCurrentPhaseDuration(cycle: Tcycle): LongInt;

    { @param cycle  Le cycle a consulter.
    @returns L'etat global du cycle (NOT_STARTED, IN_PROGRESS ou FINISHED). }
    function getState(cycle: Tcycle): TState;

    { Demarre le cycle : passe a la session 1, a la phase FOCUS et a l'etat IN_PROGRESS.
    Ne fait rien si l'etat n'est pas NOT_STARTED ou si focusDuration n'est pas strictement positif.
    @param cycle Le cycle a demarrer (modifie)}
    procedure startCycle(var cycle: TCycle);

    { Passe a la phase suivante. Ne fait rien si l'etat n'est pas IN_PROGRESS.
    Depuis FOCUS : passe a LONG_BREAK si nbSessionsBeforeLongBreak > 0 et que currentSession est un multiple de cette valeur, sinon a SHORT_BREAK.
    Depuis une pause : retourne a FOCUS et incremente currentSession.
    @param cycle Le cycle a faire avancer (modifie). }
    procedure nextPhase(var cycle: TCycle);

    { Marque le cycle comme FINISHED. Ne fait rien si l'etat n'est pas IN_PROGRESS.
    @param cycle Le cycle a terminer (modifie). }
    procedure finishCycle(var cycle: TCycle);

    { Abandonne le cycle : retour a NOT_STARTED, session 0, phase FOCUS.
    Les parametres (mode et durees) sont conserves, le cycle peut donc etre redemarre.
    @param cycle Le cycle a reinitialiser (modifie). }
    procedure abandonCycle(var cycle: Tcycle);





implementation 

    function initialiseCycle(mode: TMode; focusDuration, shortBreakDuration, longBreakDuration, nbSessionsBeforeLongBreak: LongInt): TCycle;
    var cycle: Tcycle;
    begin 
        cycle.mode := mode;
        cycle.focusDuration := focusDuration;
        cycle.shortBreakDuration := shortBreakDuration;
        cycle.longBreakDuration := longBreakDuration;
        cycle.nbSessionsBeforeLongBreak := nbSessionsBeforeLongBreak;
        cycle.currentSession := 0;
        cycle.state := NOT_STARTED;
        cycle.currentPhase := FOCUS;

        initialiseCycle := cycle;
    end;

{---ACCESSEURS---}
    function getMode(cycle: Tcycle): TMode;
    begin
        getMode := cycle.mode;
    end;

    function getCurrentSession(cycle: TCycle): LongInt;
    begin
        getCurrentSession := cycle.currentSession;                  
    end;

    function getCurrentPhase(cycle: Tcycle): TPhaseSession;
    begin
        getCurrentPhase := cycle.currentPhase;
    end;

    function getCurrentPhaseDuration(cycle: Tcycle): LongInt;
    begin
        if getCurrentPhase(cycle) = FOCUS then
            getCurrentPhaseDuration := cycle.focusDuration
        else if getCurrentPhase(cycle) = SHORT_BREAK then
            getCurrentPhaseDuration := cycle.shortBreakDuration
        else 
            getCurrentPhaseDuration := cycle.longBreakDuration;
    end;

    function getState(cycle: Tcycle): TState;
    begin
        getState := cycle.state;
    end;

{---MANIPULATIONS---}
    procedure startCycle(var cycle: TCycle);
    begin
        {on ne demarre que depuis NOT_STARTED, et seulement si la duree de concentration est valide}
        if (cycle.state = NOT_STARTED) and (cycle.focusDuration > 0) then
        begin
            cycle.currentSession := 1;
            cycle.currentPhase := FOCUS;
            cycle.state := IN_PROGRESS;
        end;
    end;

    procedure nextPhase(var cycle: TCycle);
    begin
        if cycle.state = IN_PROGRESS then
        begin
            if cycle.currentPhase = FOCUS then
            begin
                {pause longue apres chaque Nieme session de concentration, pause courte sinon}
                if (cycle.nbSessionsBeforeLongBreak > 0) and
                   (cycle.currentSession mod cycle.nbSessionsBeforeLongBreak = 0) then
                    cycle.currentPhase := LONG_BREAK
                else
                    cycle.currentPhase := SHORT_BREAK;
            end
            else
            begin
                {retour d'une pause quelconque : nouvelle session de concentration }
                cycle.currentPhase := FOCUS;
                cycle.currentSession := cycle.currentSession + 1;
            end;
        end;
    end;

    procedure finishCycle(var cycle: TCycle);
    begin
    if cycle.state = IN_PROGRESS then
            cycle.state := FINISHED;
    end;

    procedure abandonCycle(var cycle: Tcycle);
    begin
        {abandon : retour a l'etat initial, les parametres sont conserves }
        cycle.currentSession := 0;
        cycle.currentPhase := FOCUS;
        cycle.state := NOT_STARTED;
    end;

    end.