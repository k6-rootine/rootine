{ 
Cette unite gere tout ce qui est relatif aux minuteurs : la creation, la mise en pause, la reprise et l'avancement.
}
unit TimerManager;

interface 
    { Un minuteur contenant le temps ecoule, la duree totale et un booleen indiquant si le minuteur est en pause. }
    type 
        TTimer = record 
            elapsedTime, duration: LongInt;
            isPaused: Boolean;
        end;

    {   
        @abstract(Cree un minuteur avec une duree donnee)
        Prend en entree la duree @code(duration) puis initialise un minuteur dans @code(TTimer).
        @param(duration La duree du minuteur.)
        @returns(Un minuteur dans @code(TTimer) initialise.)
    }
    function initialiseTimer(duration: LongInt): TTimer;
    
    {   
        @abstract(Retourne le temps ecoule du minuteur)
        Prend en entree un minuteur @code(timer) et retourne le temps ecoule depuis son initialisation.
        @param(timer Le minuteur duquel on veut recuperer le temps ecoule.)
        @returns(Le temps ecoule du minuteur.)
    }
    function getElapsedTime(timer: TTimer): LongInt;
    
    {   
        @abstract(Retourne la duree totale du minuteur)
        Prend en entree un minuteur @code(timer) et retourne sa duree totale.
        @param(timer Le minuteur duquel on veut recuperer la duree totale.)
        @returns(La duree totale du minuteur.)
    }
    function getDuration(timer: TTimer): LongInt;
    
    {   
        @abstract(Retourne le temps restant du minuteur)
        Prend en entree un minuteur @code(timer) et retourne le temps restant avant la fin du minuteur.
        @param(timer Le minuteur duquel on veut recuperer le temps restant.)
        @returns(Le temps restant du minuteur.)
    }
    function getRemainingTime(timer: TTimer): LongInt;
    
    {   
        @abstract(Verifie si le minuteur est en pause)
        Prend en entree un minuteur @code(timer) et retourne un booleen indiquant si le minuteur est en pause.
        @param(timer Le minuteur a verifier.)
        @returns(Un booleen indiquant si le minuteur est en pause.)
    }
    function isPaused(timer: TTimer): Boolean;
    
    {   
        @abstract(Verifie si le minuteur est termine)
        Prend en entree un minuteur @code(timer) et retourne un booleen indiquant si le minuteur est termine.
        @param(timer Le minuteur a verifier.)
        @returns(Un booleen indiquant si le minuteur est termine.)
    }
    function isFinished(timer: TTimer): Boolean;
    
    {   
        @abstract(Avance le minuteur d'un certain temps)
        Prend en entree un minuteur @code(timer) et un temps @code(step) puis avance le minuteur de ce temps. Sans effet si le minuteur est en pause ou termine, ou si le temps d'avancement est negatif. Si le temps d'avancement depasse le temps restant, le minuteur est mis a jour pour etre termine.
        @param(timer Le minuteur a avancer.)
        @param(step Le temps d'avancement du minuteur.)
    }
    procedure tick(var timer: TTimer; step: LongInt);
    
    {   
        @abstract(Met le minuteur en pause)
        Prend en entree un minuteur @code(timer) et le met en pause. Sans effet si le minuteur est deja en pause ou termine.
        @param(timer Le minuteur a mettre en pause.)
    }
    procedure pauseTimer(var timer: TTimer);
    
    {   
        @abstract(Reprend le minuteur)
        Prend en entree un minuteur @code(timer) et le reprend. Sans effet si le minuteur n'est pas en pause.
        @param(timer Le minuteur a reprendre.)
    }
    procedure resumeTimer(var timer: TTimer);

implementation 
    function initialiseTimer(duration: LongInt): TTimer;
    var 
        timer: TTimer;
    begin 

        timer.elapsedTime := 0;
        timer.duration := duration;
        timer.isPaused := False;
        initialiseTimer := timer;

    end; 

    function getElapsedTime(timer: TTimer): LongInt;
    begin 

        getElapsedTime := timer.elapsedTime;
    end; 

    function getDuration(timer: TTimer): LongInt;
    begin 
        getDuration := timer.duration;
    end;

    function getRemainingTime(timer: TTimer): LongInt;
    begin 
        getRemainingTime := timer.duration - timer.elapsedTime;
    end; 

    function isPaused(timer: TTimer): Boolean;
    begin 
        isPaused := timer.isPaused;
    end; 

    function isFinished(timer: TTimer): Boolean;
    begin 
        isFinished := timer.elapsedTime >= timer.duration;
    end;

    procedure tick(var timer: TTimer; step: LongInt);
    begin 
        if not timer.isPaused and not isFinished(timer) and (step > 0) and (step <= (timer.duration - timer.elapsedTime)) then
            timer.elapsedTime := timer.elapsedTime + step
        else if not timer.isPaused and not isFinished(timer) and (step > 0) and (step > (timer.duration - timer.elapsedTime)) then
            timer.elapsedTime := timer.duration;
    end;

    procedure pauseTimer(var timer: TTimer);
    begin 
    if not timer.isPaused and not isFinished(timer) then
        timer.isPaused := True;

    end;

    procedure resumeTimer(var timer: TTimer);
    begin 
    if not isFinished(timer) then
        timer.isPaused := False;
    end;

end.