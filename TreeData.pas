{ 
Cette unite stoke les informations d'une espece d'arbre ainsi que ses differentes phases de croissance (de la graine a la maturite)
}
unit TreeData;

interface

const 
    MAX_VERTICAL = 35; //< Nombre de lignes de la grille d'affichage d'une phase.
    MAX_HORIZONTAL = 80; //< Nombre de colonnes de la grille d'affichage d'une phase.
    MAX_PHASE = 10; //< Nombre maximal de phases de croissance pour un arbre.

type 
    { Couleur d'un caractere affiche a l'ecran
    
    L'ordre des valeurs correspond exactement a celui de l'unite @code(crt) afin de pouvoir convertir directement une @code(TColor) en argument de @code(TextColor).}
    TColor = (BLACK, BLUE, GREEN, CYAN, RED, MAGENTA, BROWN, LIGHT_GRAY, DARK_GRAY, 
    LIGHT_BLUE, LIGHT_GREEN, LIGHT_CYAN, LIGHT_RED, LIGHT_MAGENTA, YELLOW, WHITE);

    { Une "image" de l'arbre a un instant donne de sa croissance. Chaque case de la grille contient un caractere (@code(elem)) et sa couleur (@code(couleur)). }
    TPhase = record 
        elem: Array[1..MAX_VERTICAL, 1..MAX_HORIZONTAL] of Char;
        colour: Array[1..MAX_VERTICAL, 1..MAX_HORIZONTAL] of TColor;
    end;

    { Une espece d'arbre complete, avec son nom, sa description, et l'ensemble de ses phases de croissance. }
    TTree = record 
        speciesName, description: String;
        phase: Array[1..MAX_PHASE] of TPhase;
        nbPhase: LongInt;
    end;

{   
    @abstract(Construit une phase vide.)
    Toutes les cases de la grille contiennent une espace @code(' '), de couleur @code(BLACK) par defaut.
    @returns(Une nouvelle @code(TPhase) vierge.)
}
function initialisePhase(): TPhase;


{ 
    @abstract(Retourne le caractere affiche a une position de la phase.)
    @param(phase La phase consultee.)
    @param(horizontal Colonne consultee.)
    @param(vertical Ligne consultee.)
    @returns(Le caractere a cette position, ou une espece si la position est en dehors de la grille.)
}
function getElement(phase: TPhase; horizontal, vertical: LongInt): Char;


{
    @abstract(Modifie le caractere affiche a une position de la phase.)
    Ne fait rien si la position est en dehors de la grille.
    @param(phase La phase modifiee (passee par reference))
    @param(horizontal Colonne modifiee.)
    @param(vertical Ligne modifiee.)
    @param(character Nouveau caractere a afficher a cette position.)
}
procedure setElement(var phase: TPhase; horizontal, vertical: LongInt; character: Char);


{ 
    @abstract(Retourne la couleur du caractere a une position de la phase.)
    @param(phase La phase consultee.)
    @param(horizontal Colonne consultee.)
    @param(vertical Ligne consultee.)
    @returns(La couleur a cette position, ou @code(RED) si la position est en dehors de la grille.)
}
function getColor(phase: TPhase; horizontal, vertical: LongInt): TColor;


{
    @abstract(Modifie la couleur du caractere a une position de la phase.)
    @param(phase La phase modifiee (passee par reference).)
    @param(horizontal Colonne modifiee.)
    @param(vertital Ligne modifiee.)
    @param(color Nouvelle couleur a appliquer a cette position.)
}
procedure setColor(var phase: TPhase; horizontal, vertical: LongInt; color: TColor);


{
    @abstract(Construit un arbre vide.)
    Le nom et la description sont vides, et aucune phase n'est encore definie (@code(nbPhase) = 0). Chaque case du tableau @code(phase) est pre-initialisee (phase vide).
    @returns(Un nouvel arbre vierge.)
}
function initialiseTree(): TTree;


{
    @abstract(Retourne le nom de l'espece de l'arbre.)
    @param(tree L'arbre consulte.)
    @returns(Le nom de l'espece.)
}
function getSpeciesName(tree: TTree): String;


{
    @abstract(Modifie le nom de l'espece de l'arbre.)
    @param(tree L'arbre modifie (passe par reference).)
    @param(speciesName Nouveau nom de l'espece.)
}
procedure setSpeciesName(var tree: TTree; speciesName: String);


{
    @abstract(Retourne la description de l'espece de l'arbre.)
    @param(tree L'arbre consulte.)
    @returns(La description de l'espece.)
}
function getTreeDescription(tree: TTree): String;


{
    @abstract(Modifie la description de l'espece de l'arbre.)
    @param(tree L'arbre modifie (passe par reference).)
    @param(description Nouvelle description de l'espece.)
}
procedure setTreeDescription(var tree: TTree; description: String);


{
    @abstract(Retourne une phase de croissance de l'arbre.)
    @param(tree L'arbre consulte.)
    @param(phaseNb Numero de la phase demandee.)
    @returns(La phase demandee, ou une phase vide si @code(phaseNb) est en dehors de l'intervalle [1, @code(nbPhase)].)
}
function getPhase(tree: TTree; phaseNb: LongInt): TPhase;


{
    @abstract(Definit une phase de croissance de l'arbre.)
    Si @code(phaseNb) depasse @code(nbPhase), celui-ci est automatiquememt etendu jusqu'a @code(phaseNb). Ne fait rien si @code(phaseNb) depasse @code(MAX_PHASE).
    @param(tree L'arbre modifie (passe par reference).)
    @param(phaseNb Numero de la phase definie.)
    @param(phase Contenu de la phase a enregistrer.)
}
procedure setPhase(var tree: TTree; phaseNb: LongInt; phase: TPhase);


{
    @abstract(Retourne le nombre total de phases de croissance definies.)
    @param(tree L'arbre consulte.)
    @returns(Le nombre de phases actuellement definies pour cet arbre.)
}
function getNbPhases(tree: TTree): LongInt;


implementation
function initialisePhase(): TPhase;
var 
    vertical, horizontal: LongInt;
begin 
    for vertical := 1 to MAX_VERTICAL do
    begin
        for horizontal := 1 to MAX_HORIZONTAL do
        begin
            initialisePhase.elem[vertical][horizontal] := ' ';
            initialisePhase.colour[vertical][horizontal] := TColor(0);
        end;
    end;
end;

function getElement(phase: TPhase; horizontal, vertical: LongInt): Char;
begin
    if (horizontal >= 1) and (horizontal <= MAX_HORIZONTAL) and
       (vertical >= 1) and (vertical <= MAX_VERTICAL) then
        getElement := phase.elem[vertical][horizontal]
    else
        getElement := ' ';
end;

procedure setElement(var phase: TPhase; horizontal, vertical: LongInt; character: Char);
begin
    if (horizontal >= 1) and (horizontal <= MAX_HORIZONTAL) and
       (vertical >= 1) and (vertical <= MAX_VERTICAL) then
        phase.elem[vertical][horizontal] := character;
end;

function getColor(phase: TPhase; horizontal, vertical: LongInt): TColor;
begin
    if (horizontal >= 1) and (horizontal <= MAX_HORIZONTAL) and
       (vertical >= 1) and (vertical <= MAX_VERTICAL) then
        getColor := TColor(phase.colour[vertical][horizontal])
    else
        getColor := Red;
end;

procedure setColor(var phase: TPhase; horizontal, vertical: LongInt; color: TColor);
begin
    if (horizontal >= 1) and (horizontal <= MAX_HORIZONTAL) and
       (vertical >= 1) and (vertical <= MAX_VERTICAL) then
        phase.colour[vertical][horizontal] := color;
end;

function initialiseTree(): TTree;
var
    phaseNb: LongInt;
begin
    initialiseTree.speciesName := '';
    initialiseTree.description := '';
    initialiseTree.nbPhase := 0;

    for phaseNb := 1 to MAX_PHASE do
        initialiseTree.phase[phaseNb] := initialisePhase();
end;

function getSpeciesName(tree: TTree): String;
begin
    getSpeciesName := tree.speciesName;
end;

procedure setSpeciesName(var tree: TTree; speciesName: String);
begin
    tree.speciesName := speciesName;
end;

function getTreeDescription(tree: TTree): String;
begin
    getTreeDescription := tree.description;
end;

procedure setTreeDescription(var tree: TTree; description: String);
begin
    tree.description := description;
end;

function getPhase(tree: TTree; phaseNb: LongInt): TPhase;
begin
    if (phaseNb >= 1) and (phaseNb <= tree.nbPhase) then
        getPhase := tree.phase[phaseNb]
    else
        getPhase := initialisePhase();
end;

procedure setPhase(var tree: TTree; phaseNb: LongInt; phase: TPhase);
begin
    if (phaseNb >= 1) and (phaseNb <= MAX_PHASE) then
    begin
        if phaseNb > tree.nbPhase then
            tree.nbPhase := phaseNb;

        tree.phase[phaseNb] := phase;
    end;
end;

function getNbPhases(tree: TTree): LongInt;
begin
    getNbPhases := tree.nbPhase;
end;

end.