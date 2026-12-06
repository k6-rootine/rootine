{
Cette unite stocke et manipule les informations de l'utilisateur telles que la date d'inscription, l'identite et les statistiques, ainsi que la foret d'arbres cultives grace aux sessions terminees.
}
unit UserData;

interface
    uses SysUtils;

    { Nombre maximum d'especes d'arbres differentes qu'une foret peut contenir. }
    const MAX_SPECIES = 100;

   { Une date calendaire (jour/mois/annee).
    Utilisee pour la date d'inscription de l'utilisateur. }      
    type TDate = Record
        day, month, year : LongInt;
    end;
    
    { La foret de l'utilisateur : pour chaque espece d'arbre, le nombre d'arbres cultives et son nom.
    nbTreesGrown[i] et speciesName[i] decrivent la meme espece.
    Seuls les indices 1..nbSpecies sont significatifs, le reste vaut '' et 0. }
    type TForest = Record
            speciesName : Array[1..MAX_SPECIES] of string;
            nbTreesGrown : Array[1..MAX_SPECIES] of LongInt;
            nbSpecies : LongInt;
        end;
    
   {le profil de l'utilisateur avec sa foret et ses statistiques}
    type TUser = Record
        name, username, description : string;
        joinDate : TDate;
        nbSessionsDone, nbCyclesDone, totalFocusTime : LongInt;
        forest : TForest;
        end;


    {--- DATE ---}

    { Construit une date a partir de ses trois parties.
    Aucune verification de validite (par exemple mois entre 1 et 12) n'est faite.
    @param day    Le jour du mois (1..31).
    @param month  Le mois (1..12).
    @param year   L'annee (par exemple 2026).
    @returns le TDate correspondant. }
    function initialiseDate(day, month, year: LongInt): TDate;
    
    { @param date  La date a consulter.
    @returns Le jour du mois de la date. }
    function getDay(date: TDate): LongInt;

    { @param date  La date a consulter.
    @returns Le mois de la date. }
    function getMonth(date: TDate): LongInt;

    { @param date  La date a consulter.
    @returns L'annee de la date. }
    function getYear(date: TDate): LongInt;


    {----FORET---}

    { Cree une foret vide : aucune espece, tous les noms '' et tous les compteurs a 0.
        @returns Une nouvelle foret vide. }
    function initialiseForest(): TForest;

    { Donne le nombre d'arbres cultives pour une espece.
        @param forest  La foret a lire.
        @param n       Position de l'espece (1..nbSpecies).
        @returns Le nombre d'arbres de l'espece n, ou 0 si n est hors limites.}
    function getNbTreesGrown(forest: TForest; n: LongInt): LongInt;

    { @param forest  La foret a consulter.
    @returns Le nombre d'especes differentes dans la foret. }
    function getNbSpecies(forest: TForest): LongInt;
    
    {  Recherche une espece par son nom (sensible a la casse, correspondance exacte).
        @param forest  La foret dans laquelle chercher.
        @param tree    Nom de l'espece recherchee.
        @returns La position (1..nbSpecies) de l'espece, ou 0 si elle n'est pas dans la foret. }
    function findSpecies(forest: TForest; tree: string): LongInt;

    { Donne le nom de l'espece a une position donnee.
        @param forest  La foret a lire.
        @param n       Position de l'espece (1..nbSpecies).
        @returns Le nom de l'espece, ou une espace simple ' ' si n est hors limites. }
    function getForestSpeciesName(forest: TForest; n: LongInt): string;

    {--UTILISATEUR--}

    { Cree un nouvel utilisateur vierge.
        Le nom, le nom d'utilisateur et la description sont vides, tous les compteurs valent 0,
        la foret est vide, et joinDate est fixee a la date systeme du jour.
        @returns Un nouvel utilisateur. }
    function initialiseUser(): TUser;

    { @param user  L'utilisateur a consulter.
    @returns Le nom affiche de l'utilisateur. }
    function getName(user: TUser): string;

    { Definit le nom affiche de l'utilisateur.
        @param user  L'utilisateur a modifier.
        @param name  Le nouveau nom. }
    procedure setName(var user: TUser; name: string);

    { Definit le nom d'utilisateur. Aucune verification d'unicite ni de format n'est faite ici.
        @param user      L'utilisateur a modifier.
        @param username  Le nouveau nom d'utilisateur. }
    procedure setUsername(var user: TUser; username: string);

    { @param user  L'utilisateur a consulter.
    @returns Le nom d'utilisateur (identifiant de connexion) de l'utilisateur. }
    function getUsername(user: TUser): string;

    { Definit la description.
        @param user         L'utilisateur a modifier.
        @param description  La nouvelle description. }
    procedure setUserDescription(var user: TUser; description: string);

    { @param user  L'utilisateur a consulter.
    @returns La description (biographie) de l'utilisateur. }
    function getUserDescription(user: TUser): string;

    { Definit le nombre de sessions terminees.
        @param user  L'utilisateur a modifier.
        @param nb    Le nouveau total (devrait etre >= 0, non verifie). }
    procedure setNbSessionsDone(var user: TUser; nb: LongInt);

    { @param user  L'utilisateur a consulter.
    @returns Le nombre total de sessions de concentration terminees par l'utilisateur. }
    function getNbSessionsDone(user: TUser): LongInt;

    { Definit le nombre de cycles termines.
        @param user  L'utilisateur a modifier.
        @param nb    Le nouveau total (devrait etre >= 0, non verifie). }
    procedure setNbCyclesDone(var user: TUser; nb: LongInt);

    { @param user  L'utilisateur a consulter.
    @returns Le nombre total de cycles termines par l'utilisateur. }
    function getNbCyclesDone(user: TUser): LongInt;

    { Definit le temps de concentration total.
        @param user  L'utilisateur a modifier.
        @param nb    Le nouveau total, dans la meme unite que les durees des cycles (devrait etre >= 0, non verifie). }
    procedure setTotalFocusTime(var user: TUser; nb: LongInt);

    { @param user  L'utilisateur a consulter.
    @returns Le temps de concentration total, dans l'unite utilisee pour les durees des cycles. }
    function getTotalFocusTime(user: TUser): LongInt;

    { @param user  L'utilisateur dont on veut la foret.
    @returns Une copie de la foret de l'utilisateur. Modifier la copie ne change pas l'utilisateur ; utiliser addTree pour cultiver des arbres. }
    function getForest(user: TUser): TForest;

    { @param user  L'utilisateur a consulter.
    @returns La date de creation du compte.}
    function getJoinDate(user: TUser): TDate;

    {Ajoute un arbre cultive de l'espece donnee a la foret de l'utilisateur.
        Si l'espece est nouvelle, elle est d'abord ajoutee a la fin de la liste.
        Si l'espece est nouvelle et que la foret contient deja MAX_SPECIES especes, il ne se passe rien.
        @param user  L'utilisateur a modifier.
        @param tree  Nom de l'espece (sensible a la casse). }
    procedure addTree(var user: TUser; tree: string);

implementation

    {--DATE--}

    function initialiseDate(day, month, year: LongInt): TDate;
    var 
        date: TDate;
    begin
        date.day := day;
        date.month := month;
        date.year := year;

        initialiseDate := date;
    end;
 
    function getDay(date: TDate): LongInt;
    begin
        getDay := date.day;
    end;
 
    function getMonth(date: TDate): LongInt;
    begin
        getMonth := date.month;
    end;
 
    function getYear(date: TDate): LongInt;
    begin
        getYear := date.year;
    end;


    {--FORET-- }

    function initialiseForest(): TForest;
    var
        forest : TForest;
        i : LongInt;
    begin
        forest.nbSpecies := 0;
        for i := 1 to MAX_SPECIES do
        begin
            forest.speciesName[i] := '';
            forest.nbTreesGrown[i] := 0;
        end;
        initialiseForest:= forest;
    end;

    function getNbTreesGrown(forest: TForest; n: LongInt): LongInt;
    begin
        if (n >= 1) and (n <= forest.nbSpecies) then
            getNbTreesGrown := forest.nbTreesGrown[n]
        else
            getNbTreesGrown := 0;
    end;

    function getNbSpecies(forest: TForest): LongInt;
    begin
        getNbSpecies := forest.nbSpecies;
    end;

     {on parcourt de i = 1 a nbSpecies pour voir si l'arbre existe. S'il est trouve, on renvoie sa position. S'il n'existe pas, on renvoie 0}
    function findSpecies(forest: TForest; tree: string): LongInt;
    var 
        i : LongInt;
        found : Boolean;
    begin
        i := 1;
        found := False;
        while (i <= forest.nbSpecies) and (not found) do
        begin
            if forest.speciesName[i] = tree then
                found := True
            else 
                i := i + 1;
        end;

        if found then
            findSpecies := i 
        else
            findSpecies := 0;
    end;
    
    function getForestSpeciesName(forest: TForest; n: LongInt): string;
    begin
        if (n >= 1) and (n <= forest.nbSpecies) then
            getForestSpeciesName := forest.speciesName[n]
        else
            getForestSpeciesName := ' ';
    end;

    {--UTILISATEUR--}

    function initialiseUser(): TUser;
    var
        user : TUser;
        dd, mm, yy : Word;
    begin
        DecodeDate(Date, yy, mm, dd);

        user.name := '';
        user.username := '';
        user.description := '';
        user.joinDate := initialiseDate(dd, mm, yy);
        user.nbSessionsDone := 0;
        user.nbCyclesDone := 0;
        user.totalFocusTime := 0;
        user.forest := initialiseForest();
        
        initialiseUser := user;
    end;

    function getName(user: TUser): string;
    begin
        getName := user.name;
    end;
 
    procedure setName(var user: TUser; name: string);
    begin
        user.name := name;
    end;
 
    function getUsername(user: TUser): string;
    begin
        getUsername := user.username;
    end;
 
    procedure setUsername(var user: TUser; username: string);
    begin
        user.username := username;
    end;
 
    function getUserDescription(user: TUser): string;
    begin
        getUserDescription := user.description;
    end;
 
    procedure setUserDescription(var user: TUser; description: string);
    begin
        user.description := description;
    end;
 
    function getNbSessionsDone(user: TUser): LongInt;
    begin
        getNbSessionsDone := user.nbSessionsDone;
    end;
 
    procedure setNbSessionsDone(var user: TUser; nb: LongInt);
    begin
        user.nbSessionsDone := nb;
    end;
 
    function getNbCyclesDone(user: TUser): LongInt;
    begin
        getNbCyclesDone := user.nbCyclesDone;
    end;
 
    procedure setNbCyclesDone(var user: TUser; nb: LongInt);
    begin
        user.nbCyclesDone := nb;
    end;
 
    function getTotalFocusTime(user: TUser): LongInt;
    begin
        getTotalFocusTime := user.totalFocusTime;
    end;
 
    procedure setTotalFocusTime(var user: TUser; nb: LongInt);
    begin
        user.totalFocusTime := nb;
    end;
 
    function getJoinDate(user: TUser): TDate;
    begin
        getJoinDate := user.joinDate;
    end;
 
    function getForest(user: TUser): TForest;
    begin
        getForest := user.forest;
    end;
 
    procedure addTree(var user: TUser; tree: string);
    var
        n : LongInt;
    begin
        n := findSpecies(user.forest, tree);
 
        {si c'est une nouvelle espece, elle est creee a la fin de la liste (on verifie qu'il reste de la place)}
        if n = 0 then
        begin
            if user.forest.nbSpecies < MAX_SPECIES then
            begin
                user.forest.nbSpecies := user.forest.nbSpecies + 1;
                n := user.forest.nbSpecies;
                user.forest.speciesName[n] := tree;
                user.forest.nbTreesGrown[n] := 0;
            end;
        end;
 
        
        if (n <> 0) then
            user.forest.nbTreesGrown[n] := user.forest.nbTreesGrown[n] + 1;
    end;
    
end.