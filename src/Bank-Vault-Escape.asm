.model small
.stack 100h

.data

; =====================================
; ACCOUNT DATA
; =====================================

accountCreated db 0
accountEmail db 40 dup(0)
accountPass db 16 dup(0)

tempEmail db 40 dup(0)
tempPass db 16 dup(0)
confirmPass db 16 dup(0)

attempts db 3
userChoice db 0
signupMode db 0

; =====================================
; GAME TITLE AND LOGIN TEXT
; =====================================

title1 db "BANK VAULT ESCAPE",0
title2 db "THE ULTIMATE HEIST",0
subtitle db "ESCAPE THE BANK VAULT IF YOU CAN",0

loginTitle db "[ PLAYER LOGIN ]",0
userLabel db "EMAIL :",0
passLabel db "PASSWORD :",0

loginOptions db "[1] LOGIN    [2] SIGN UP    [0] EXIT",0
choiceLabel db "SELECT OPTION: ",0

loginError db "INVALID EMAIL OR PASSWORD!",0
noAccount db "NO ACCOUNT FOUND. PLEASE SIGN UP.",0
loginSuccess db "ACCESS GRANTED!",0
welcomeMsg db "WELCOME TO BANK VAULT ESCAPE!",0

; =====================================
; SIGN UP TEXT
; =====================================

signupTitle db "[ CREATE NEW ACCOUNT ]",0
newUserLabel db "EMAIL ADDRESS :",0
newPassLabel db "NEW PASSWORD :",0
confirmLabel db "CONFIRM PASS :",0

signupSuccess db "ACCOUNT CREATED SUCCESSFULLY!",0
signupError db "PASSWORDS DO NOT MATCH!",0
emptyError db "FIELDS CANNOT BE EMPTY!",0
emailError db "INVALID EMAIL FORMAT! USE NAME@DOMAIN.COM",0

; =====================================
; COMMON TEXT
; =====================================

pressKey db "PRESS ANY KEY TO CONTINUE...",0
exitMsg db "THANK YOU FOR PLAYING!",0
attemptMsg db "LOGIN ATTEMPTS LEFT: ",0

; =====================================
; PANEL DESIGN
; =====================================

topBorder db "+--------------------------------------+",0
midBorder db "|--------------------------------------|",0
bottomBorder db "+--------------------------------------+",0
screenTopBorder db "--------------------------------------------------------------------------------",0
screenBottomBorder db "--------------------------------------------------------------------------------",0
headerBoxBorder db "+----------------------------------+",0
headerBoxSide db "|",0

; =====================================
; MAIN MENU AND GAME INFORMATION
; =====================================

menuChoice db 0

mainTitle db "[ MAIN MENU ]",0
menuSubtitle db "ESCAPE THE BANK VAULT",0

option1 db "1. START GAME",0
option2 db "2. INSTRUCTIONS",0
option3 db "3. ABOUT GAME",0
option4 db "4. EXIT GAME",0
selectOption db "ENTER YOUR CHOICE: ",0

instructionTitle db "[ HOW TO PLAY ]",0
instruction1 db "1. Explore the bank security rooms.",0
instruction2 db "2. Search rooms for hidden objects.",0
instruction3 db "3. Collect keys and useful items.",0
instruction4 db "4. Solve puzzles to unlock the vault.",0
instruction5 db "5. Find the exit and escape!",0
instruction6 db "Press any key to return to menu.",0

aboutTitle db "[ ABOUT THE GAME ]",0
about1 db "BANK VAULT ESCAPE",0
about2 db "A thrilling bank escape adventure.",0
about3 db "Find clues, solve puzzles and escape.",0

startMessage db "YOUR ADVENTURE IS ABOUT TO BEGIN!",0
comingMessage db "YOUR FIRST CHALLENGE IS WAITING.",0

; =====================================
; ROOM DATA
; =====================================

roomChoice db 0
gameStarted db 0
bookAttempts db 3
clockAttempts db 3
keyFound db 0
room1Completed db 0
room2KeyFound db 0
room2BookSolved db 0
room2ClockSolved db 0

puzzleAnswer db 3 dup(0)
correctBookAnswer db "36",0
correctClockAnswer db "11",0

room2Code db 5 dup(0)
roomCode db 5 dup(0)

correctCode db "3142",0
correctRoom2Code db "3611",0

; =====================================
; ROOM 1: BANK SECURITY ROOM
; =====================================

roomTitle db "[ ROOM 1: BANK SECURITY ROOM ]",0
roomIntro db "The security room is locked.",0

roomOption1 db "1. SEARCH THE DESK",0
roomOption2 db "2. CHECK THE BOOKSHELF",0
roomOption3 db "3. INSPECT THE PAINTING",0
roomOption4 db "4. UNLOCK THE EXIT DOOR",0
roomOption5 db "5. RETURN TO MAIN MENU",0

roomPrompt db "CHOOSE AN ACTION: ",0

deskTitle db "[ SECURITY DESK ]",0
deskClue db "A note says: THE SECURITY CODE IS 3142.",0

shelfTitle db "[ SECURITY SHELF ]",0
shelfFound db "You found a security access card!",0
shelfAgain db "The shelf is empty now.",0

paintingTitle db "[ SECURITY NOTICE ]",0
paintingClue db "Behind it: THE BANK VAULT HAS A SECRET.",0

doorTitle db "[ LOCKED VAULT DOOR ]",0
doorNeedKey db "You need the security access card first!",0
doorCodePrompt db "ENTER THE 4-DIGIT CODE: ",0
doorWrong db "WRONG CODE! THE DOOR IS STILL LOCKED.",0
doorSuccess db "THE SECURITY LOCK IS DISABLED!",0

roomReturn db "Press any key to return to the room.",0
roomComplete db "ROOM 1 COMPLETE! SECURITY BYPASSED.",0

; =====================================
; ROOM 2: MAIN BANK VAULT
; =====================================

room2Title db "[ ROOM 2: THE MAIN BANK VAULT ]",0
room2Intro db "The main vault is protected by puzzles.",0

room2Option1 db "1. SEARCH THE GLOBE",0
room2Option2 db "2. EXAMINE THE BOOKS",0
room2Option3 db "3. INSPECT THE OLD CLOCK",0
room2Option4 db "4. UNLOCK THE VAULT DOOR",0
room2Option5 db "5. RETURN TO MAIN MENU",0

room2Prompt db "CHOOSE AN ACTION: ",0

globeTitle db "[ ANTIQUE GLOBE ]",0
globeKeyFound db "You found a silver vault key behind the globe!",0
globeEmpty db "There is nothing else behind the globe.",0

booksTitle db "[ SECURITY CODE PUZZLE ]",0
booksClue db "RIDDLE: 1, 4, 9, 16, 25, ? WHAT COMES NEXT?",0

clockTitle db "[ VAULT TIMER PUZZLE ]",0
clockClue db "CLOCK RIDDLE: 6 CHIMES TAKE 5 SECONDS.",0
clockClue2 db "HOW LONG WILL 12 CHIMES TAKE? ANSWER IN SECONDS.",0

puzzlePrompt db "ENTER YOUR 2-DIGIT ANSWER: ",0
puzzleCorrect db "CORRECT! YOU FOUND PART OF THE EXIT CODE.",0
puzzleWrong db "NOT CORRECT! THINK AGAIN AND RETRY.",0

bookSolvedMsg db "BOOK RIDDLE SOLVED: FIRST PART IS 36.",0
clockSolvedMsg db "CLOCK RIDDLE SOLVED: SECOND PART IS 11.",0

needPuzzlesMsg db "SOLVE BOTH VAULT PUZZLES FIRST!",0
needKeyAndPuzzles db "FIND THE KEY AND SOLVE BOTH PUZZLES.",0

libraryDoorTitle db "[ MAIN VAULT EXIT ]",0
libraryNeedKey db "The vault requires the silver key!",0
libraryCodePrompt db "ENTER THE FINAL 4-DIGIT CODE: ",0
libraryWrongCode db "INCORRECT CODE! TRY AGAIN.",0
libraryDoorOpen db "THE BANK VAULT EXIT IS OPEN!",0

room2Complete db "ROOM 2 COMPLETE! YOU ESCAPED THE VAULT.",0

; =====================================
; FINAL VICTORY SCREEN
; =====================================

gameVictory db "CONGRATULATIONS!",0
victoryLine1 db "YOU ESCAPED THE BANK VAULT!",0
victoryLine2 db "BOTH SECURITY ROOMS COMPLETED.",0
victoryLine3 db "EVERY CLUE FOUND. EVERY PUZZLE SOLVED.",0
victoryLine4 db "THANK YOU FOR PLAYING!",0
victoryDecor db "* * * * * * * * * * * * * * * * * *",0

; =====================================
; INVENTORY AND PUZZLE STATUS
; =====================================

room1KeyStatus db "INVENTORY: ACCESS CARD - NOT FOUND",0
room1KeyFoundStatus db "INVENTORY: ACCESS CARD - FOUND",0

room2KeyStatus db "INVENTORY: SILVER KEY - NOT FOUND",0
room2KeyFoundStatus db "INVENTORY: SILVER KEY - FOUND",0

bookPendingStatus db "BOOK RIDDLE: NOT SOLVED",0
bookDoneStatus db "BOOK RIDDLE: SOLVED",0

clockPendingStatus db "CLOCK RIDDLE: NOT SOLVED",0
clockDoneStatus db "CLOCK RIDDLE: SOLVED",0

attemptsLeftText db "ATTEMPTS LEFT: ",0
outOfAttemptsText db "NO ATTEMPTS LEFT! YOU MAY RETRY THIS PUZZLE.",0


.code

; =====================================
; MAIN PROGRAM
; =====================================

MAIN PROC

    mov ax, @data
    mov ds, ax

    ; CLEAR THE FULL SCREEN ONCE AT STARTUP
    mov ax, 0600h
    mov bh, 17h
    mov cx, 0000h
    mov dx, 184Fh
    int 10h

    ; DISPLAY THE GAME HEADER ONCE
    call PRINT_HEADER

LOGIN_SCREEN:

    mov signupMode, 0
    call CLEAR_SCREEN

    ; LOGIN PANEL

    mov dh, 9
    mov dl, 20
    mov bl, 0Eh
    mov si, offset topBorder
    call PRINT_AT

    mov dh, 10
    mov dl, 32
    mov bl, 0Bh
    mov si, offset loginTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 20
    mov bl, 0Eh
    mov si, offset midBorder
    call PRINT_AT

    ; EMAIL LABEL

    mov dh, 13
    mov dl, 25
    mov bl, 0Fh
    mov si, offset userLabel
    call PRINT_AT

    ; PASSWORD LABEL

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset passLabel
    call PRINT_AT

    ; PANEL BOTTOM

    mov dh, 17
    mov dl, 20
    mov bl, 0Eh
    mov si, offset bottomBorder
    call PRINT_AT

    ; OPTIONS

    mov dh, 19
    mov dl, 22
    mov bl, 0Bh
    mov si, offset loginOptions
    call PRINT_AT

    mov dh, 21
    mov dl, 31
    mov bl, 0Fh
    mov si, offset choiceLabel
    call PRINT_AT

    ; READ MENU CHOICE

    mov ah, 08h
    int 21h

    mov userChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp userChoice, '1'
    je LOGIN_INPUT

    cmp userChoice, '2'
    je SIGNUP_SCREEN

    cmp userChoice, '0'
    je EXIT_GAME

    jmp LOGIN_SCREEN


; =====================================
; LOGIN INPUT
; =====================================

LOGIN_INPUT:

    ; EMAIL INPUT

    mov dh, 13
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempEmail
    mov cx, 35
    mov bl, 0
    call READ_FIELD

    mov si, offset tempEmail
    call VALIDATE_EMAIL
    cmp al, 1
    jne EMAIL_FORMAT_ERROR

    ; PASSWORD INPUT

    mov dh, 15
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempPass
    mov cx, 15
    mov bl, 1
    call READ_FIELD

    jmp CHECK_LOGIN


; =====================================
; CHECK LOGIN DETAILS
; =====================================

CHECK_LOGIN:

    cmp accountCreated, 1
    jne ACCOUNT_NOT_FOUND

    mov si, offset tempEmail
    mov di, offset accountEmail
    call COMPARE_STRINGS

    cmp al, 1
    jne WRONG_LOGIN

    mov si, offset tempPass
    mov di, offset accountPass
    call COMPARE_STRINGS

    cmp al, 1
    jne WRONG_LOGIN

    jmp SUCCESS_SCREEN


ACCOUNT_NOT_FOUND:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 23
    mov bl, 0Ch
    mov si, offset noAccount
    call PRINT_AT

    call WAIT_KEY
    jmp LOGIN_SCREEN


; =====================================
; INVALID EMAIL FORMAT
; =====================================

EMAIL_FORMAT_ERROR:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 20
    mov bl, 0Ch
    mov si, offset emailError
    call PRINT_AT

    call WAIT_KEY

    cmp signupMode, 1
    je SIGNUP_SCREEN
    jmp LOGIN_SCREEN


; =====================================
; WRONG LOGIN
; =====================================

WRONG_LOGIN:

    dec attempts

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 25
    mov bl, 0Ch
    mov si, offset loginError
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Eh
    mov si, offset attemptMsg
    call PRINT_AT

    mov al, attempts
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    cmp attempts, 0
    je EXIT_GAME

    call WAIT_KEY
    jmp LOGIN_SCREEN


; =====================================
; SIGN UP SCREEN
; =====================================

SIGNUP_SCREEN:

    mov signupMode, 1
    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 20
    mov bl, 0Eh
    mov si, offset topBorder
    call PRINT_AT

    mov dh, 8
    mov dl, 29
    mov bl, 0Bh
    mov si, offset signupTitle
    call PRINT_AT

    mov dh, 9
    mov dl, 20
    mov bl, 0Eh
    mov si, offset midBorder
    call PRINT_AT

    ; EMAIL

    mov dh, 11
    mov dl, 23
    mov bl, 0Fh
    mov si, offset newUserLabel
    call PRINT_AT

    mov dh, 11
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempEmail
    mov cx, 35
    mov bl, 0
    call READ_FIELD

    mov si, offset tempEmail
    call VALIDATE_EMAIL
    cmp al, 1
    jne EMAIL_FORMAT_ERROR

    ; PASSWORD

    mov dh, 13
    mov dl, 23
    mov bl, 0Fh
    mov si, offset newPassLabel
    call PRINT_AT

    mov dh, 13
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempPass
    mov cx, 15
    mov bl, 1
    call READ_FIELD

    ; CONFIRM PASSWORD

    mov dh, 15
    mov dl, 23
    mov bl, 0Fh
    mov si, offset confirmLabel
    call PRINT_AT

    mov dh, 15
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset confirmPass
    mov cx, 15
    mov bl, 1
    call READ_FIELD

    ; BOTTOM BORDER

    mov dh, 17
    mov dl, 20
    mov bl, 0Eh
    mov si, offset bottomBorder
    call PRINT_AT

    cmp byte ptr tempEmail, 0
    je EMPTY_FIELDS

    cmp byte ptr tempPass, 0
    je EMPTY_FIELDS

    ; COMPARE PASSWORDS

    mov si, offset tempPass
    mov di, offset confirmPass
    call COMPARE_STRINGS

    cmp al, 1
    jne PASSWORD_MISMATCH

    ; SAVE ACCOUNT

    mov si, offset tempEmail
    mov di, offset accountEmail
    call COPY_STRING

    mov si, offset tempPass
    mov di, offset accountPass
    call COPY_STRING

    mov accountCreated, 1
    mov attempts, 3

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 25
    mov bl, 0Ah
    mov si, offset signupSuccess
    call PRINT_AT

    call WAIT_KEY
    jmp LOGIN_SCREEN


; =====================================
; PASSWORD MISMATCH
; =====================================

PASSWORD_MISMATCH:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 25
    mov bl, 0Ch
    mov si, offset signupError
    call PRINT_AT

    call WAIT_KEY
    jmp SIGNUP_SCREEN


; =====================================
; EMPTY FIELDS
; =====================================

EMPTY_FIELDS:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 29
    mov bl, 0Ch
    mov si, offset emptyError
    call PRINT_AT

    call WAIT_KEY
    jmp SIGNUP_SCREEN


; =====================================
; LOGIN SUCCESS
; =====================================

SUCCESS_SCREEN:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 32
    mov bl, 0Ah
    mov si, offset loginSuccess
    call PRINT_AT

    mov dh, 11
    mov dl, 24
    mov bl, 0Eh
    mov si, offset welcomeMsg
    call PRINT_AT

    call WAIT_KEY
    jmp MAIN_MENU


; =====================================
; MAIN MENU SCREEN
; =====================================

MAIN_MENU:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 20
    mov bl, 0Eh
    mov si, offset topBorder
    call PRINT_AT

    mov dh, 9
    mov dl, 32
    mov bl, 0Bh
    mov si, offset mainTitle
    call PRINT_AT

    mov dh, 10
    mov dl, 20
    mov bl, 0Eh
    mov si, offset midBorder
    call PRINT_AT

    mov dh, 12
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option1
    call PRINT_AT

    mov dh, 14
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option2
    call PRINT_AT

    mov dh, 16
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option3
    call PRINT_AT

    mov dh, 18
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option4
    call PRINT_AT

    mov dh, 20
    mov dl, 20
    mov bl, 0Eh
    mov si, offset bottomBorder
    call PRINT_AT

    mov dh, 21
    mov dl, 30
    mov bl, 0Bh
    mov si, offset selectOption
    call PRINT_AT

    mov ah, 08h
    int 21h
    mov menuChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp menuChoice, '1'
    je START_GAME_SCREEN

    cmp menuChoice, '2'
    je INSTRUCTIONS_SCREEN

    cmp menuChoice, '3'
    je ABOUT_SCREEN

    cmp menuChoice, '4'
    je EXIT_GAME

    jmp MAIN_MENU


; =====================================
; INSTRUCTIONS SCREEN
; =====================================

INSTRUCTIONS_SCREEN:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 31
    mov bl, 0Eh
    mov si, offset instructionTitle
    call PRINT_AT

    mov dh, 10
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction1
    call PRINT_AT

    mov dh, 12
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction2
    call PRINT_AT

    mov dh, 14
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction3
    call PRINT_AT

    mov dh, 16
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction4
    call PRINT_AT

    mov dh, 18
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction5
    call PRINT_AT

    mov dh, 21
    mov dl, 25
    mov bl, 0Bh
    mov si, offset instruction6
    call PRINT_AT

    mov ah, 00h
    int 16h
    jmp MAIN_MENU


; =====================================
; ABOUT GAME SCREEN
; =====================================

ABOUT_SCREEN:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 32
    mov bl, 0Eh
    mov si, offset aboutTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 32
    mov bl, 0Bh
    mov si, offset about1
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset about2
    call PRINT_AT

    mov dh, 16
    mov dl, 23
    mov bl, 0Fh
    mov si, offset about3
    call PRINT_AT

    call WAIT_KEY
    jmp MAIN_MENU


; =====================================
; ROOM 1: BANK SECURITY ROOM
; =====================================

START_GAME_SCREEN:

    cmp room1Completed, 1
    je START_ROOM_TWO

    cmp gameStarted, 1
    je ROOM_ONE

    mov gameStarted, 1
    mov keyFound, 0
    jmp ROOM_ONE

ROOM_ONE:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 25
    mov bl, 0Eh
    mov si, offset roomTitle
    call PRINT_AT

    mov dh, 9
    mov dl, 21
    mov bl, 0Bh
    mov si, offset roomIntro
    call PRINT_AT

    mov dh, 11
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption1
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption2
    call PRINT_AT

    mov dh, 13
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption3
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption4
    call PRINT_AT

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption5
    call PRINT_AT

    ; INVENTORY STATUS

    cmp keyFound, 1
    jne ROOM_SHOW_NO_KEY

    mov dh, 18
    mov dl, 24
    mov bl, 0Ah
    mov si, offset room1KeyFoundStatus
    call PRINT_AT
    jmp ROOM_GET_CHOICE

ROOM_SHOW_NO_KEY:

    mov dh, 18
    mov dl, 24
    mov bl, 0Ch
    mov si, offset room1KeyStatus
    call PRINT_AT

ROOM_GET_CHOICE:

    mov dh, 21
    mov dl, 29
    mov bl, 0Bh
    mov si, offset roomPrompt
    call PRINT_AT

    mov ah, 08h
    int 21h
    mov roomChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp roomChoice, '1'
    je ROOM_SEARCH_DESK

    cmp roomChoice, '2'
    je ROOM_BOOKSHELF

    cmp roomChoice, '3'
    je ROOM_PAINTING

    cmp roomChoice, '4'
    je ROOM_EXIT_DOOR

    cmp roomChoice, '5'
    je MAIN_MENU

    jmp ROOM_ONE


ROOM_SEARCH_DESK:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 34
    mov bl, 0Eh
    mov si, offset deskTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 22
    mov bl, 0Ah
    mov si, offset deskClue
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_BOOKSHELF:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 32
    mov bl, 0Eh
    mov si, offset shelfTitle
    call PRINT_AT

    cmp keyFound, 1
    je SHELF_ALREADY_EMPTY

    mov keyFound, 1
    call SOUND_SUCCESS

    mov dh, 11
    mov dl, 24
    mov bl, 0Ah
    mov si, offset shelfFound
    call PRINT_AT
    jmp SHELF_WAIT

SHELF_ALREADY_EMPTY:

    mov dh, 11
    mov dl, 29
    mov bl, 0Ch
    mov si, offset shelfAgain
    call PRINT_AT

SHELF_WAIT:

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_PAINTING:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 33
    mov bl, 0Eh
    mov si, offset paintingTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 20
    mov bl, 0Bh
    mov si, offset paintingClue
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_EXIT_DOOR:

    cmp keyFound, 1
    jne ROOM_DOOR_NEEDS_KEY

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 34
    mov bl, 0Eh
    mov si, offset doorTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 24
    mov bl, 0Bh
    mov si, offset doorCodePrompt
    call PRINT_AT

    ; Read a four-digit code

    mov di, offset roomCode
    mov cx, 4
    mov bl, 0
    call READ_FIELD

    mov si, offset roomCode
    mov di, offset correctCode
    call COMPARE_STRINGS

    cmp al, 1
    je ROOM_DOOR_OPEN

    call SOUND_ERROR

    mov dh, 15
    mov dl, 23
    mov bl, 0Ch
    mov si, offset doorWrong
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_DOOR_NEEDS_KEY:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 34
    mov bl, 0Eh
    mov si, offset doorTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 25
    mov bl, 0Ch
    mov si, offset doorNeedKey
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_DOOR_OPEN:

    call SOUND_SUCCESS
    mov room1Completed, 1

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 25
    mov bl, 0Ah
    mov si, offset doorSuccess
    call PRINT_AT

    mov dh, 12
    mov dl, 26
    mov bl, 0Eh
    mov si, offset roomComplete
    call PRINT_AT

    call ROOM_WAIT
    jmp START_ROOM_TWO


; =====================================
; WAIT ON A ROOM MESSAGE SCREEN
; =====================================

ROOM_WAIT:

    mov dh, 22
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomReturn
    call PRINT_AT

    mov ah, 00h
    int 16h
    ret


; =====================================
; ROOM 2: MAIN BANK VAULT
; =====================================

START_ROOM_TWO:

ROOM_TWO:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 24
    mov bl, 0Eh
    mov si, offset room2Title
    call PRINT_AT

    mov dh, 9
    mov dl, 19
    mov bl, 0Bh
    mov si, offset room2Intro
    call PRINT_AT

    mov dh, 11
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option1
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option2
    call PRINT_AT

    mov dh, 13
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option3
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option4
    call PRINT_AT

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option5
    call PRINT_AT

    ; INVENTORY AND PUZZLE STATUS

    cmp room2KeyFound, 1
    jne ROOM_TWO_SHOW_NO_KEY

    mov dh, 17
    mov dl, 24
    mov bl, 0Ah
    mov si, offset room2KeyFoundStatus
    call PRINT_AT
    jmp ROOM_TWO_BOOK_STATUS

ROOM_TWO_SHOW_NO_KEY:

    mov dh, 17
    mov dl, 24
    mov bl, 0Ch
    mov si, offset room2KeyStatus
    call PRINT_AT

ROOM_TWO_BOOK_STATUS:

    cmp room2BookSolved, 1
    jne ROOM_TWO_BOOK_PENDING

    mov dh, 18
    mov dl, 29
    mov bl, 0Ah
    mov si, offset bookDoneStatus
    call PRINT_AT
    jmp ROOM_TWO_CLOCK_STATUS

ROOM_TWO_BOOK_PENDING:

    mov dh, 18
    mov dl, 29
    mov bl, 0Eh
    mov si, offset bookPendingStatus
    call PRINT_AT

ROOM_TWO_CLOCK_STATUS:

    cmp room2ClockSolved, 1
    jne ROOM_TWO_CLOCK_PENDING

    mov dh, 19
    mov dl, 29
    mov bl, 0Ah
    mov si, offset clockDoneStatus
    call PRINT_AT
    jmp ROOM_TWO_GET_CHOICE

ROOM_TWO_CLOCK_PENDING:

    mov dh, 19
    mov dl, 29
    mov bl, 0Eh
    mov si, offset clockPendingStatus
    call PRINT_AT

ROOM_TWO_GET_CHOICE:

    mov dh, 21
    mov dl, 29
    mov bl, 0Bh
    mov si, offset room2Prompt
    call PRINT_AT

    mov ah, 08h
    int 21h
    mov roomChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp roomChoice, '1'
    je ROOM_TWO_GLOBE

    cmp roomChoice, '2'
    je ROOM_TWO_BOOKS

    cmp roomChoice, '3'
    je ROOM_TWO_CLOCK

    cmp roomChoice, '4'
    je ROOM_TWO_EXIT_DOOR

    cmp roomChoice, '5'
    je MAIN_MENU

    jmp ROOM_TWO


ROOM_TWO_GLOBE:

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 32
    mov bl, 0Eh
    mov si, offset globeTitle
    call PRINT_AT

    cmp room2KeyFound, 1
    je ROOM_TWO_GLOBE_EMPTY

    mov room2KeyFound, 1
    call SOUND_SUCCESS

    mov dh, 12
    mov dl, 21
    mov bl, 0Ah
    mov si, offset globeKeyFound
    call PRINT_AT
    jmp ROOM_TWO_GLOBE_WAIT

ROOM_TWO_GLOBE_EMPTY:

    mov dh, 12
    mov dl, 24
    mov bl, 0Bh
    mov si, offset globeEmpty
    call PRINT_AT

ROOM_TWO_GLOBE_WAIT:

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; PUZZLE 1: BOOK SEQUENCE
; =====================================

ROOM_TWO_BOOKS:

    cmp room2BookSolved, 1
    je ROOM_TWO_BOOK_ALREADY_SOLVED

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 34
    mov bl, 0Eh
    mov si, offset booksTitle
    call PRINT_AT

    mov dh, 12
    mov dl, 17
    mov bl, 0Bh
    mov si, offset booksClue
    call PRINT_AT

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset puzzlePrompt
    call PRINT_AT

    mov di, offset puzzleAnswer
    mov cx, 2
    mov bl, 0
    call READ_FIELD

    mov si, offset puzzleAnswer
    mov di, offset correctBookAnswer
    call COMPARE_STRINGS

    cmp al, 1
    jne ROOM_TWO_BOOK_WRONG

    mov room2BookSolved, 1
    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 22
    mov bl, 0Ah
    mov si, offset bookSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_BOOK_WRONG:

    call SOUND_ERROR
    dec bookAttempts

    mov dh, 18
    mov dl, 24
    mov bl, 0Ch
    mov si, offset puzzleWrong
    call PRINT_AT

    mov dh, 19
    mov dl, 32
    mov bl, 0Eh
    mov si, offset attemptsLeftText
    call PRINT_AT

    mov al, bookAttempts
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    cmp bookAttempts, 0
    jne ROOM_TWO_BOOK_WAIT_AFTER_WRONG

    mov dh, 20
    mov dl, 18
    mov bl, 0Ch
    mov si, offset outOfAttemptsText
    call PRINT_AT

    mov bookAttempts, 3

ROOM_TWO_BOOK_WAIT_AFTER_WRONG:

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_BOOK_ALREADY_SOLVED:

    call CLEAR_SCREEN

    mov dh, 12
    mov dl, 22
    mov bl, 0Ah
    mov si, offset bookSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; PUZZLE 2: CLOCK TIMER
; =====================================

ROOM_TWO_CLOCK:

    cmp room2ClockSolved, 1
    je ROOM_TWO_CLOCK_ALREADY_SOLVED

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 28
    mov bl, 0Eh
    mov si, offset clockTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 20
    mov bl, 0Bh
    mov si, offset clockClue
    call PRINT_AT

    mov dh, 13
    mov dl, 17
    mov bl, 0Bh
    mov si, offset clockClue2
    call PRINT_AT

    mov dh, 16
    mov dl, 25
    mov bl, 0Fh
    mov si, offset puzzlePrompt
    call PRINT_AT

    mov di, offset puzzleAnswer
    mov cx, 2
    mov bl, 0
    call READ_FIELD

    mov si, offset puzzleAnswer
    mov di, offset correctClockAnswer
    call COMPARE_STRINGS

    cmp al, 1
    jne ROOM_TWO_CLOCK_WRONG

    mov room2ClockSolved, 1
    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 22
    mov bl, 0Ah
    mov si, offset clockSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_CLOCK_WRONG:

    call SOUND_ERROR
    dec clockAttempts

    mov dh, 18
    mov dl, 24
    mov bl, 0Ch
    mov si, offset puzzleWrong
    call PRINT_AT

    mov dh, 19
    mov dl, 32
    mov bl, 0Eh
    mov si, offset attemptsLeftText
    call PRINT_AT

    mov al, clockAttempts
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    cmp clockAttempts, 0
    jne ROOM_TWO_CLOCK_WAIT_AFTER_WRONG

    mov dh, 20
    mov dl, 18
    mov bl, 0Ch
    mov si, offset outOfAttemptsText
    call PRINT_AT

    mov clockAttempts, 3

ROOM_TWO_CLOCK_WAIT_AFTER_WRONG:

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_CLOCK_ALREADY_SOLVED:

    call CLEAR_SCREEN

    mov dh, 12
    mov dl, 22
    mov bl, 0Ah
    mov si, offset clockSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; ROOM 2 EXIT DOOR
; =====================================

ROOM_TWO_EXIT_DOOR:

    cmp room2KeyFound, 1
    jne ROOM_TWO_NEEDS_KEY

    cmp room2BookSolved, 1
    jne ROOM_TWO_NEEDS_PUZZLES

    cmp room2ClockSolved, 1
    jne ROOM_TWO_NEEDS_PUZZLES

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 32
    mov bl, 0Eh
    mov si, offset libraryDoorTitle
    call PRINT_AT

    mov dh, 12
    mov dl, 24
    mov bl, 0Bh
    mov si, offset libraryCodePrompt
    call PRINT_AT

    mov di, offset room2Code
    mov cx, 4
    mov bl, 0
    call READ_FIELD

    mov si, offset room2Code
    mov di, offset correctRoom2Code
    call COMPARE_STRINGS

    cmp al, 1
    je ROOM_TWO_DOOR_OPEN

    call SOUND_ERROR

    mov dh, 16
    mov dl, 27
    mov bl, 0Ch
    mov si, offset libraryWrongCode
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_NEEDS_KEY:

    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 26
    mov bl, 0Ch
    mov si, offset libraryNeedKey
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_NEEDS_PUZZLES:

    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 20
    mov bl, 0Ch
    mov si, offset needPuzzlesMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; ROOM 2 COMPLETED
; =====================================

ROOM_TWO_DOOR_OPEN:

    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 30
    mov bl, 0Ah
    mov si, offset libraryDoorOpen
    call PRINT_AT

    mov dh, 13
    mov dl, 24
    mov bl, 0Eh
    mov si, offset room2Complete
    call PRINT_AT

    call ROOM_WAIT

    ; FINAL VICTORY SCREEN

    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 32
    mov bl, 0Eh
    mov si, offset gameVictory
    call PRINT_AT

    mov dh, 10
    mov dl, 23
    mov bl, 0Bh
    mov si, offset victoryDecor
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Ah
    mov si, offset victoryLine1
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset victoryLine2
    call PRINT_AT

    mov dh, 16
    mov dl, 22
    mov bl, 0Fh
    mov si, offset victoryLine3
    call PRINT_AT

    mov dh, 18
    mov dl, 30
    mov bl, 0Eh
    mov si, offset victoryLine4
    call PRINT_AT

    mov dh, 20
    mov dl, 23
    mov bl, 0Bh
    mov si, offset victoryDecor
    call PRINT_AT

    call WAIT_KEY
    jmp EXIT_GAME


; =====================================
; EXIT GAME
; =====================================

EXIT_GAME:

    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 30
    mov bl, 0Eh
    mov si, offset exitMsg
    call PRINT_AT

    mov ah, 4Ch
    int 21h

MAIN ENDP


; =====================================
; SIMPLE PC SPEAKER SOUND EFFECTS
; =====================================

SOUND_TONE PROC

    push ax
    push dx

    mov ah, 02h
    mov dl, 07h
    int 21h

    pop dx
    pop ax
    ret

SOUND_TONE ENDP


SOUND_SUCCESS PROC

    push cx
    mov cx, 2

SOUND_SUCCESS_LOOP:

    call SOUND_TONE
    loop SOUND_SUCCESS_LOOP

    pop cx
    ret

SOUND_SUCCESS ENDP


SOUND_ERROR PROC

    call SOUND_TONE
    ret

SOUND_ERROR ENDP


; =====================================
; CLEAR SCREEN
; =====================================

CLEAR_SCREEN PROC

    push ax
    push bx
    push cx
    push dx

    ; CLEAR ONLY THE AREA BELOW THE FIXED GAME HEADER
    ; Rows 0-6 contain the permanent header.
    ; Row 24 contains the permanent bottom border.
    mov ax, 0600h
    mov bh, 17h
    mov cx, 0700h
    mov dx, 174Fh
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax

    ret

CLEAR_SCREEN ENDP


; =====================================
; COMMON HEADER FOR ALL SCREENS
; =====================================

PRINT_HEADER PROC

    push ax
    push bx
    push dx
    push si

    ; TOP HORIZONTAL SCREEN BOUNDARY

    mov dh, 0
    mov dl, 0
    mov bl, 0Bh
    mov si, offset screenTopBorder
    call PRINT_AT

    ; BOTTOM HORIZONTAL SCREEN BOUNDARY

    mov dh, 24
    mov dl, 0
    mov bl, 0Bh
    mov si, offset screenBottomBorder
    call PRINT_AT

    ; RED TITLE PANEL - TOP AND BOTTOM

    mov dh, 2
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxBorder
    call PRINT_AT

    mov dh, 6
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxBorder
    call PRINT_AT

    ; RED TITLE PANEL - LEFT AND RIGHT SIDES

    mov dh, 3
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 3
    mov dl, 57
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 4
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 4
    mov dl, 57
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 5
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 5
    mov dl, 57
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    ; FIXED GAME TITLE AND SUBTITLE

    mov dh, 3
    mov dl, 30
    mov bl, 0Eh
    mov si, offset title1
    call PRINT_AT

    mov dh, 4
    mov dl, 29
    mov bl, 0Ch
    mov si, offset title2
    call PRINT_AT

    mov dh, 5
    mov dl, 29
    mov bl, 0Bh
    mov si, offset menuSubtitle
    call PRINT_AT

    pop si
    pop dx
    pop bx
    pop ax

    ret

PRINT_HEADER ENDP


; =====================================
; PRINT COLORED STRING
; DH = ROW
; DL = COLUMN
; BL = COLOR
; SI = STRING ADDRESS
; =====================================

PRINT_AT PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push bp
    push es

    mov di, si
    xor cx, cx

COUNT_CHARS:

    cmp byte ptr [di], 0
    je PRINT_STRING

    inc cx
    inc di
    jmp COUNT_CHARS

PRINT_STRING:

    mov ax, ds
    mov es, ax

    mov bp, si
    mov ah, 13h
    mov al, 01h
    mov bh, 00h
    int 10h

    pop es
    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

PRINT_AT ENDP


; =====================================
; READ USER INPUT
; DI = BUFFER ADDRESS
; CX = MAX CHARACTERS
; BL = 0 NORMAL / 1 PASSWORD
; =====================================

READ_FIELD PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    xor si, si

READ_LOOP:

    mov ah, 08h
    int 21h

    cmp al, 13
    je INPUT_DONE

    cmp al, 8
    je HANDLE_BACKSPACE

    cmp si, cx
    jae READ_LOOP

    mov [di], al
    inc di
    inc si

    cmp bl, 1
    je SHOW_STAR

    mov dl, al
    jmp DISPLAY_CHAR

SHOW_STAR:

    mov dl, '*'

DISPLAY_CHAR:

    mov ah, 02h
    int 21h

    jmp READ_LOOP


HANDLE_BACKSPACE:

    cmp si, 0
    je READ_LOOP

    dec si
    dec di

    mov dl, 8
    mov ah, 02h
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 8
    int 21h

    jmp READ_LOOP


INPUT_DONE:

    mov byte ptr [di], 0

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

READ_FIELD ENDP


; =====================================
; BASIC EMAIL FORMAT VALIDATION
; =====================================

VALIDATE_EMAIL PROC

    push bx
    push cx
    push dx
    push si

    mov bl, 0
    mov bh, 0

EMAIL_CHECK_LOOP:

    mov al, [si]
    cmp al, 0
    je EMAIL_CHECK_END

    cmp al, ' '
    je EMAIL_INVALID

    cmp al, '@'
    je EMAIL_AT_SIGN

    cmp al, '.'
    je EMAIL_DOT

    inc bh
    inc si
    jmp EMAIL_CHECK_LOOP

EMAIL_AT_SIGN:

    cmp bl, 0
    jne EMAIL_INVALID

    cmp bh, 0
    je EMAIL_INVALID

    mov bl, 1
    mov bh, 0

    inc si
    jmp EMAIL_CHECK_LOOP

EMAIL_DOT:

    cmp bl, 1
    jne EMAIL_INVALID

    cmp bh, 0
    je EMAIL_INVALID

    mov bl, 2
    mov bh, 0

    inc si
    jmp EMAIL_CHECK_LOOP

EMAIL_CHECK_END:

    cmp bl, 2
    jne EMAIL_INVALID

    cmp bh, 0
    je EMAIL_INVALID

    mov al, 1
    jmp EMAIL_VALIDATOR_DONE

EMAIL_INVALID:

    mov al, 0

EMAIL_VALIDATOR_DONE:

    pop si
    pop dx
    pop cx
    pop bx

    ret

VALIDATE_EMAIL ENDP


; =====================================
; COMPARE TWO STRINGS
; SI = FIRST STRING
; DI = SECOND STRING
; AL = 1 SAME / 0 DIFFERENT
; =====================================

COMPARE_STRINGS PROC

COMPARE_LOOP:

    mov al, [si]
    cmp al, [di]
    jne STRINGS_DIFFERENT

    cmp al, 0
    je STRINGS_SAME

    inc si
    inc di
    jmp COMPARE_LOOP

STRINGS_SAME:

    mov al, 1
    ret

STRINGS_DIFFERENT:

    mov al, 0
    ret

COMPARE_STRINGS ENDP


; =====================================
; COPY STRING
; SI = SOURCE
; DI = DESTINATION
; =====================================

COPY_STRING PROC

COPY_LOOP:

    mov al, [si]
    mov [di], al

    inc si
    inc di

    cmp al, 0
    jne COPY_LOOP

    ret

COPY_STRING ENDP


; =====================================
; WAIT FOR KEY
; =====================================

WAIT_KEY PROC

    mov dh, 22
    mov dl, 25
    mov bl, 0Fh
    mov si, offset pressKey
    call PRINT_AT

    mov ah, 00h
    int 16h

    ret

WAIT_KEY ENDP

END MAIN.model small
.stack 100h

.data

; =====================================
; ACCOUNT DATA
; =====================================

accountCreated db 0
accountEmail db 40 dup(0)
accountPass db 16 dup(0)

tempEmail db 40 dup(0)
tempPass db 16 dup(0)
confirmPass db 16 dup(0)

attempts db 3
userChoice db 0
signupMode db 0

; =====================================
; GAME TITLE AND LOGIN TEXT
; =====================================

title1 db "BANK VAULT ESCAPE",0
title2 db "THE ULTIMATE HEIST",0
subtitle db "ESCAPE THE BANK VAULT IF YOU CAN",0

loginTitle db "[ PLAYER LOGIN ]",0
userLabel db "EMAIL :",0
passLabel db "PASSWORD :",0

loginOptions db "[1] LOGIN    [2] SIGN UP    [0] EXIT",0
choiceLabel db "SELECT OPTION: ",0

loginError db "INVALID EMAIL OR PASSWORD!",0
noAccount db "NO ACCOUNT FOUND. PLEASE SIGN UP.",0
loginSuccess db "ACCESS GRANTED!",0
welcomeMsg db "WELCOME TO BANK VAULT ESCAPE!",0

; =====================================
; SIGN UP TEXT
; =====================================

signupTitle db "[ CREATE NEW ACCOUNT ]",0
newUserLabel db "EMAIL ADDRESS :",0
newPassLabel db "NEW PASSWORD :",0
confirmLabel db "CONFIRM PASS :",0

signupSuccess db "ACCOUNT CREATED SUCCESSFULLY!",0
signupError db "PASSWORDS DO NOT MATCH!",0
emptyError db "FIELDS CANNOT BE EMPTY!",0
emailError db "INVALID EMAIL FORMAT! USE NAME@DOMAIN.COM",0

; =====================================
; COMMON TEXT
; =====================================

pressKey db "PRESS ANY KEY TO CONTINUE...",0
exitMsg db "THANK YOU FOR PLAYING!",0
attemptMsg db "LOGIN ATTEMPTS LEFT: ",0

; =====================================
; PANEL DESIGN
; =====================================

topBorder db "+--------------------------------------+",0
midBorder db "|--------------------------------------|",0
bottomBorder db "+--------------------------------------+",0
screenTopBorder db "--------------------------------------------------------------------------------",0
screenBottomBorder db "--------------------------------------------------------------------------------",0
headerBoxBorder db "+----------------------------------+",0
headerBoxSide db "|",0

; =====================================
; MAIN MENU AND GAME INFORMATION
; =====================================

menuChoice db 0

mainTitle db "[ MAIN MENU ]",0
menuSubtitle db "ESCAPE THE BANK VAULT",0

option1 db "1. START GAME",0
option2 db "2. INSTRUCTIONS",0
option3 db "3. ABOUT GAME",0
option4 db "4. EXIT GAME",0
selectOption db "ENTER YOUR CHOICE: ",0

instructionTitle db "[ HOW TO PLAY ]",0
instruction1 db "1. Explore the bank security rooms.",0
instruction2 db "2. Search rooms for hidden objects.",0
instruction3 db "3. Collect keys and useful items.",0
instruction4 db "4. Solve puzzles to unlock the vault.",0
instruction5 db "5. Find the exit and escape!",0
instruction6 db "Press any key to return to menu.",0

aboutTitle db "[ ABOUT THE GAME ]",0
about1 db "BANK VAULT ESCAPE",0
about2 db "A thrilling bank escape adventure.",0
about3 db "Find clues, solve puzzles and escape.",0

startMessage db "YOUR ADVENTURE IS ABOUT TO BEGIN!",0
comingMessage db "YOUR FIRST CHALLENGE IS WAITING.",0

; =====================================
; ROOM DATA
; =====================================

roomChoice db 0
gameStarted db 0
bookAttempts db 3
clockAttempts db 3
keyFound db 0
room1Completed db 0
room2KeyFound db 0
room2BookSolved db 0
room2ClockSolved db 0

puzzleAnswer db 3 dup(0)
correctBookAnswer db "36",0
correctClockAnswer db "11",0

room2Code db 5 dup(0)
roomCode db 5 dup(0)

correctCode db "3142",0
correctRoom2Code db "3611",0

; =====================================
; ROOM 1: BANK SECURITY ROOM
; =====================================

roomTitle db "[ ROOM 1: BANK SECURITY ROOM ]",0
roomIntro db "The security room is locked.",0

roomOption1 db "1. SEARCH THE DESK",0
roomOption2 db "2. CHECK THE BOOKSHELF",0
roomOption3 db "3. INSPECT THE PAINTING",0
roomOption4 db "4. UNLOCK THE EXIT DOOR",0
roomOption5 db "5. RETURN TO MAIN MENU",0

roomPrompt db "CHOOSE AN ACTION: ",0

deskTitle db "[ SECURITY DESK ]",0
deskClue db "A note says: THE SECURITY CODE IS 3142.",0

shelfTitle db "[ SECURITY SHELF ]",0
shelfFound db "You found a security access card!",0
shelfAgain db "The shelf is empty now.",0

paintingTitle db "[ SECURITY NOTICE ]",0
paintingClue db "Behind it: THE BANK VAULT HAS A SECRET.",0

doorTitle db "[ LOCKED VAULT DOOR ]",0
doorNeedKey db "You need the security access card first!",0
doorCodePrompt db "ENTER THE 4-DIGIT CODE: ",0
doorWrong db "WRONG CODE! THE DOOR IS STILL LOCKED.",0
doorSuccess db "THE SECURITY LOCK IS DISABLED!",0

roomReturn db "Press any key to return to the room.",0
roomComplete db "ROOM 1 COMPLETE! SECURITY BYPASSED.",0

; =====================================
; ROOM 2: MAIN BANK VAULT
; =====================================

room2Title db "[ ROOM 2: THE MAIN BANK VAULT ]",0
room2Intro db "The main vault is protected by puzzles.",0

room2Option1 db "1. SEARCH THE GLOBE",0
room2Option2 db "2. EXAMINE THE BOOKS",0
room2Option3 db "3. INSPECT THE OLD CLOCK",0
room2Option4 db "4. UNLOCK THE VAULT DOOR",0
room2Option5 db "5. RETURN TO MAIN MENU",0

room2Prompt db "CHOOSE AN ACTION: ",0

globeTitle db "[ ANTIQUE GLOBE ]",0
globeKeyFound db "You found a silver vault key behind the globe!",0
globeEmpty db "There is nothing else behind the globe.",0

booksTitle db "[ SECURITY CODE PUZZLE ]",0
booksClue db "RIDDLE: 1, 4, 9, 16, 25, ? WHAT COMES NEXT?",0

clockTitle db "[ VAULT TIMER PUZZLE ]",0
clockClue db "CLOCK RIDDLE: 6 CHIMES TAKE 5 SECONDS.",0
clockClue2 db "HOW LONG WILL 12 CHIMES TAKE? ANSWER IN SECONDS.",0

puzzlePrompt db "ENTER YOUR 2-DIGIT ANSWER: ",0
puzzleCorrect db "CORRECT! YOU FOUND PART OF THE EXIT CODE.",0
puzzleWrong db "NOT CORRECT! THINK AGAIN AND RETRY.",0

bookSolvedMsg db "BOOK RIDDLE SOLVED: FIRST PART IS 36.",0
clockSolvedMsg db "CLOCK RIDDLE SOLVED: SECOND PART IS 11.",0

needPuzzlesMsg db "SOLVE BOTH VAULT PUZZLES FIRST!",0
needKeyAndPuzzles db "FIND THE KEY AND SOLVE BOTH PUZZLES.",0

libraryDoorTitle db "[ MAIN VAULT EXIT ]",0
libraryNeedKey db "The vault requires the silver key!",0
libraryCodePrompt db "ENTER THE FINAL 4-DIGIT CODE: ",0
libraryWrongCode db "INCORRECT CODE! TRY AGAIN.",0
libraryDoorOpen db "THE BANK VAULT EXIT IS OPEN!",0

room2Complete db "ROOM 2 COMPLETE! YOU ESCAPED THE VAULT.",0

; =====================================
; FINAL VICTORY SCREEN
; =====================================

gameVictory db "CONGRATULATIONS!",0
victoryLine1 db "YOU ESCAPED THE BANK VAULT!",0
victoryLine2 db "BOTH SECURITY ROOMS COMPLETED.",0
victoryLine3 db "EVERY CLUE FOUND. EVERY PUZZLE SOLVED.",0
victoryLine4 db "THANK YOU FOR PLAYING!",0
victoryDecor db "* * * * * * * * * * * * * * * * * *",0

; =====================================
; INVENTORY AND PUZZLE STATUS
; =====================================

room1KeyStatus db "INVENTORY: ACCESS CARD - NOT FOUND",0
room1KeyFoundStatus db "INVENTORY: ACCESS CARD - FOUND",0

room2KeyStatus db "INVENTORY: SILVER KEY - NOT FOUND",0
room2KeyFoundStatus db "INVENTORY: SILVER KEY - FOUND",0

bookPendingStatus db "BOOK RIDDLE: NOT SOLVED",0
bookDoneStatus db "BOOK RIDDLE: SOLVED",0

clockPendingStatus db "CLOCK RIDDLE: NOT SOLVED",0
clockDoneStatus db "CLOCK RIDDLE: SOLVED",0

attemptsLeftText db "ATTEMPTS LEFT: ",0
outOfAttemptsText db "NO ATTEMPTS LEFT! YOU MAY RETRY THIS PUZZLE.",0


.code

; =====================================
; MAIN PROGRAM
; =====================================

MAIN PROC

    mov ax, @data
    mov ds, ax

    ; CLEAR THE FULL SCREEN ONCE AT STARTUP
    mov ax, 0600h
    mov bh, 17h
    mov cx, 0000h
    mov dx, 184Fh
    int 10h

    ; DISPLAY THE GAME HEADER ONCE
    call PRINT_HEADER

LOGIN_SCREEN:

    mov signupMode, 0
    call CLEAR_SCREEN

    ; LOGIN PANEL

    mov dh, 9
    mov dl, 20
    mov bl, 0Eh
    mov si, offset topBorder
    call PRINT_AT

    mov dh, 10
    mov dl, 32
    mov bl, 0Bh
    mov si, offset loginTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 20
    mov bl, 0Eh
    mov si, offset midBorder
    call PRINT_AT

    ; EMAIL LABEL

    mov dh, 13
    mov dl, 25
    mov bl, 0Fh
    mov si, offset userLabel
    call PRINT_AT

    ; PASSWORD LABEL

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset passLabel
    call PRINT_AT

    ; PANEL BOTTOM

    mov dh, 17
    mov dl, 20
    mov bl, 0Eh
    mov si, offset bottomBorder
    call PRINT_AT

    ; OPTIONS

    mov dh, 19
    mov dl, 22
    mov bl, 0Bh
    mov si, offset loginOptions
    call PRINT_AT

    mov dh, 21
    mov dl, 31
    mov bl, 0Fh
    mov si, offset choiceLabel
    call PRINT_AT

    ; READ MENU CHOICE

    mov ah, 08h
    int 21h

    mov userChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp userChoice, '1'
    je LOGIN_INPUT

    cmp userChoice, '2'
    je SIGNUP_SCREEN

    cmp userChoice, '0'
    je EXIT_GAME

    jmp LOGIN_SCREEN


; =====================================
; LOGIN INPUT
; =====================================

LOGIN_INPUT:

    ; EMAIL INPUT

    mov dh, 13
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempEmail
    mov cx, 35
    mov bl, 0
    call READ_FIELD

    mov si, offset tempEmail
    call VALIDATE_EMAIL
    cmp al, 1
    jne EMAIL_FORMAT_ERROR

    ; PASSWORD INPUT

    mov dh, 15
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempPass
    mov cx, 15
    mov bl, 1
    call READ_FIELD

    jmp CHECK_LOGIN


; =====================================
; CHECK LOGIN DETAILS
; =====================================

CHECK_LOGIN:

    cmp accountCreated, 1
    jne ACCOUNT_NOT_FOUND

    mov si, offset tempEmail
    mov di, offset accountEmail
    call COMPARE_STRINGS

    cmp al, 1
    jne WRONG_LOGIN

    mov si, offset tempPass
    mov di, offset accountPass
    call COMPARE_STRINGS

    cmp al, 1
    jne WRONG_LOGIN

    jmp SUCCESS_SCREEN


ACCOUNT_NOT_FOUND:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 23
    mov bl, 0Ch
    mov si, offset noAccount
    call PRINT_AT

    call WAIT_KEY
    jmp LOGIN_SCREEN


; =====================================
; INVALID EMAIL FORMAT
; =====================================

EMAIL_FORMAT_ERROR:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 20
    mov bl, 0Ch
    mov si, offset emailError
    call PRINT_AT

    call WAIT_KEY

    cmp signupMode, 1
    je SIGNUP_SCREEN
    jmp LOGIN_SCREEN


; =====================================
; WRONG LOGIN
; =====================================

WRONG_LOGIN:

    dec attempts

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 25
    mov bl, 0Ch
    mov si, offset loginError
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Eh
    mov si, offset attemptMsg
    call PRINT_AT

    mov al, attempts
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    cmp attempts, 0
    je EXIT_GAME

    call WAIT_KEY
    jmp LOGIN_SCREEN


; =====================================
; SIGN UP SCREEN
; =====================================

SIGNUP_SCREEN:

    mov signupMode, 1
    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 20
    mov bl, 0Eh
    mov si, offset topBorder
    call PRINT_AT

    mov dh, 8
    mov dl, 29
    mov bl, 0Bh
    mov si, offset signupTitle
    call PRINT_AT

    mov dh, 9
    mov dl, 20
    mov bl, 0Eh
    mov si, offset midBorder
    call PRINT_AT

    ; EMAIL

    mov dh, 11
    mov dl, 23
    mov bl, 0Fh
    mov si, offset newUserLabel
    call PRINT_AT

    mov dh, 11
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempEmail
    mov cx, 35
    mov bl, 0
    call READ_FIELD

    mov si, offset tempEmail
    call VALIDATE_EMAIL
    cmp al, 1
    jne EMAIL_FORMAT_ERROR

    ; PASSWORD

    mov dh, 13
    mov dl, 23
    mov bl, 0Fh
    mov si, offset newPassLabel
    call PRINT_AT

    mov dh, 13
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset tempPass
    mov cx, 15
    mov bl, 1
    call READ_FIELD

    ; CONFIRM PASSWORD

    mov dh, 15
    mov dl, 23
    mov bl, 0Fh
    mov si, offset confirmLabel
    call PRINT_AT

    mov dh, 15
    mov dl, 42
    mov ah, 02h
    mov bh, 0
    int 10h

    mov di, offset confirmPass
    mov cx, 15
    mov bl, 1
    call READ_FIELD

    ; BOTTOM BORDER

    mov dh, 17
    mov dl, 20
    mov bl, 0Eh
    mov si, offset bottomBorder
    call PRINT_AT

    cmp byte ptr tempEmail, 0
    je EMPTY_FIELDS

    cmp byte ptr tempPass, 0
    je EMPTY_FIELDS

    ; COMPARE PASSWORDS

    mov si, offset tempPass
    mov di, offset confirmPass
    call COMPARE_STRINGS

    cmp al, 1
    jne PASSWORD_MISMATCH

    ; SAVE ACCOUNT

    mov si, offset tempEmail
    mov di, offset accountEmail
    call COPY_STRING

    mov si, offset tempPass
    mov di, offset accountPass
    call COPY_STRING

    mov accountCreated, 1
    mov attempts, 3

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 25
    mov bl, 0Ah
    mov si, offset signupSuccess
    call PRINT_AT

    call WAIT_KEY
    jmp LOGIN_SCREEN


; =====================================
; PASSWORD MISMATCH
; =====================================

PASSWORD_MISMATCH:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 25
    mov bl, 0Ch
    mov si, offset signupError
    call PRINT_AT

    call WAIT_KEY
    jmp SIGNUP_SCREEN


; =====================================
; EMPTY FIELDS
; =====================================

EMPTY_FIELDS:

    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 29
    mov bl, 0Ch
    mov si, offset emptyError
    call PRINT_AT

    call WAIT_KEY
    jmp SIGNUP_SCREEN


; =====================================
; LOGIN SUCCESS
; =====================================

SUCCESS_SCREEN:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 32
    mov bl, 0Ah
    mov si, offset loginSuccess
    call PRINT_AT

    mov dh, 11
    mov dl, 24
    mov bl, 0Eh
    mov si, offset welcomeMsg
    call PRINT_AT

    call WAIT_KEY
    jmp MAIN_MENU


; =====================================
; MAIN MENU SCREEN
; =====================================

MAIN_MENU:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 20
    mov bl, 0Eh
    mov si, offset topBorder
    call PRINT_AT

    mov dh, 9
    mov dl, 32
    mov bl, 0Bh
    mov si, offset mainTitle
    call PRINT_AT

    mov dh, 10
    mov dl, 20
    mov bl, 0Eh
    mov si, offset midBorder
    call PRINT_AT

    mov dh, 12
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option1
    call PRINT_AT

    mov dh, 14
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option2
    call PRINT_AT

    mov dh, 16
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option3
    call PRINT_AT

    mov dh, 18
    mov dl, 32
    mov bl, 0Fh
    mov si, offset option4
    call PRINT_AT

    mov dh, 20
    mov dl, 20
    mov bl, 0Eh
    mov si, offset bottomBorder
    call PRINT_AT

    mov dh, 21
    mov dl, 30
    mov bl, 0Bh
    mov si, offset selectOption
    call PRINT_AT

    mov ah, 08h
    int 21h
    mov menuChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp menuChoice, '1'
    je START_GAME_SCREEN

    cmp menuChoice, '2'
    je INSTRUCTIONS_SCREEN

    cmp menuChoice, '3'
    je ABOUT_SCREEN

    cmp menuChoice, '4'
    je EXIT_GAME

    jmp MAIN_MENU


; =====================================
; INSTRUCTIONS SCREEN
; =====================================

INSTRUCTIONS_SCREEN:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 31
    mov bl, 0Eh
    mov si, offset instructionTitle
    call PRINT_AT

    mov dh, 10
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction1
    call PRINT_AT

    mov dh, 12
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction2
    call PRINT_AT

    mov dh, 14
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction3
    call PRINT_AT

    mov dh, 16
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction4
    call PRINT_AT

    mov dh, 18
    mov dl, 22
    mov bl, 0Fh
    mov si, offset instruction5
    call PRINT_AT

    mov dh, 21
    mov dl, 25
    mov bl, 0Bh
    mov si, offset instruction6
    call PRINT_AT

    mov ah, 00h
    int 16h
    jmp MAIN_MENU


; =====================================
; ABOUT GAME SCREEN
; =====================================

ABOUT_SCREEN:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 32
    mov bl, 0Eh
    mov si, offset aboutTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 32
    mov bl, 0Bh
    mov si, offset about1
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset about2
    call PRINT_AT

    mov dh, 16
    mov dl, 23
    mov bl, 0Fh
    mov si, offset about3
    call PRINT_AT

    call WAIT_KEY
    jmp MAIN_MENU


; =====================================
; ROOM 1: BANK SECURITY ROOM
; =====================================

START_GAME_SCREEN:

    cmp room1Completed, 1
    je START_ROOM_TWO

    cmp gameStarted, 1
    je ROOM_ONE

    mov gameStarted, 1
    mov keyFound, 0
    jmp ROOM_ONE

ROOM_ONE:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 25
    mov bl, 0Eh
    mov si, offset roomTitle
    call PRINT_AT

    mov dh, 9
    mov dl, 21
    mov bl, 0Bh
    mov si, offset roomIntro
    call PRINT_AT

    mov dh, 11
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption1
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption2
    call PRINT_AT

    mov dh, 13
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption3
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption4
    call PRINT_AT

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomOption5
    call PRINT_AT

    ; INVENTORY STATUS

    cmp keyFound, 1
    jne ROOM_SHOW_NO_KEY

    mov dh, 18
    mov dl, 24
    mov bl, 0Ah
    mov si, offset room1KeyFoundStatus
    call PRINT_AT
    jmp ROOM_GET_CHOICE

ROOM_SHOW_NO_KEY:

    mov dh, 18
    mov dl, 24
    mov bl, 0Ch
    mov si, offset room1KeyStatus
    call PRINT_AT

ROOM_GET_CHOICE:

    mov dh, 21
    mov dl, 29
    mov bl, 0Bh
    mov si, offset roomPrompt
    call PRINT_AT

    mov ah, 08h
    int 21h
    mov roomChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp roomChoice, '1'
    je ROOM_SEARCH_DESK

    cmp roomChoice, '2'
    je ROOM_BOOKSHELF

    cmp roomChoice, '3'
    je ROOM_PAINTING

    cmp roomChoice, '4'
    je ROOM_EXIT_DOOR

    cmp roomChoice, '5'
    je MAIN_MENU

    jmp ROOM_ONE


ROOM_SEARCH_DESK:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 34
    mov bl, 0Eh
    mov si, offset deskTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 22
    mov bl, 0Ah
    mov si, offset deskClue
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_BOOKSHELF:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 32
    mov bl, 0Eh
    mov si, offset shelfTitle
    call PRINT_AT

    cmp keyFound, 1
    je SHELF_ALREADY_EMPTY

    mov keyFound, 1
    call SOUND_SUCCESS

    mov dh, 11
    mov dl, 24
    mov bl, 0Ah
    mov si, offset shelfFound
    call PRINT_AT
    jmp SHELF_WAIT

SHELF_ALREADY_EMPTY:

    mov dh, 11
    mov dl, 29
    mov bl, 0Ch
    mov si, offset shelfAgain
    call PRINT_AT

SHELF_WAIT:

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_PAINTING:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 33
    mov bl, 0Eh
    mov si, offset paintingTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 20
    mov bl, 0Bh
    mov si, offset paintingClue
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_EXIT_DOOR:

    cmp keyFound, 1
    jne ROOM_DOOR_NEEDS_KEY

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 34
    mov bl, 0Eh
    mov si, offset doorTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 24
    mov bl, 0Bh
    mov si, offset doorCodePrompt
    call PRINT_AT

    ; Read a four-digit code

    mov di, offset roomCode
    mov cx, 4
    mov bl, 0
    call READ_FIELD

    mov si, offset roomCode
    mov di, offset correctCode
    call COMPARE_STRINGS

    cmp al, 1
    je ROOM_DOOR_OPEN

    call SOUND_ERROR

    mov dh, 15
    mov dl, 23
    mov bl, 0Ch
    mov si, offset doorWrong
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_DOOR_NEEDS_KEY:

    call CLEAR_SCREEN

    mov dh, 7
    mov dl, 34
    mov bl, 0Eh
    mov si, offset doorTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 25
    mov bl, 0Ch
    mov si, offset doorNeedKey
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_ONE


ROOM_DOOR_OPEN:

    call SOUND_SUCCESS
    mov room1Completed, 1

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 25
    mov bl, 0Ah
    mov si, offset doorSuccess
    call PRINT_AT

    mov dh, 12
    mov dl, 26
    mov bl, 0Eh
    mov si, offset roomComplete
    call PRINT_AT

    call ROOM_WAIT
    jmp START_ROOM_TWO


; =====================================
; WAIT ON A ROOM MESSAGE SCREEN
; =====================================

ROOM_WAIT:

    mov dh, 22
    mov dl, 25
    mov bl, 0Fh
    mov si, offset roomReturn
    call PRINT_AT

    mov ah, 00h
    int 16h
    ret


; =====================================
; ROOM 2: MAIN BANK VAULT
; =====================================

START_ROOM_TWO:

ROOM_TWO:

    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 24
    mov bl, 0Eh
    mov si, offset room2Title
    call PRINT_AT

    mov dh, 9
    mov dl, 19
    mov bl, 0Bh
    mov si, offset room2Intro
    call PRINT_AT

    mov dh, 11
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option1
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option2
    call PRINT_AT

    mov dh, 13
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option3
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option4
    call PRINT_AT

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset room2Option5
    call PRINT_AT

    ; INVENTORY AND PUZZLE STATUS

    cmp room2KeyFound, 1
    jne ROOM_TWO_SHOW_NO_KEY

    mov dh, 17
    mov dl, 24
    mov bl, 0Ah
    mov si, offset room2KeyFoundStatus
    call PRINT_AT
    jmp ROOM_TWO_BOOK_STATUS

ROOM_TWO_SHOW_NO_KEY:

    mov dh, 17
    mov dl, 24
    mov bl, 0Ch
    mov si, offset room2KeyStatus
    call PRINT_AT

ROOM_TWO_BOOK_STATUS:

    cmp room2BookSolved, 1
    jne ROOM_TWO_BOOK_PENDING

    mov dh, 18
    mov dl, 29
    mov bl, 0Ah
    mov si, offset bookDoneStatus
    call PRINT_AT
    jmp ROOM_TWO_CLOCK_STATUS

ROOM_TWO_BOOK_PENDING:

    mov dh, 18
    mov dl, 29
    mov bl, 0Eh
    mov si, offset bookPendingStatus
    call PRINT_AT

ROOM_TWO_CLOCK_STATUS:

    cmp room2ClockSolved, 1
    jne ROOM_TWO_CLOCK_PENDING

    mov dh, 19
    mov dl, 29
    mov bl, 0Ah
    mov si, offset clockDoneStatus
    call PRINT_AT
    jmp ROOM_TWO_GET_CHOICE

ROOM_TWO_CLOCK_PENDING:

    mov dh, 19
    mov dl, 29
    mov bl, 0Eh
    mov si, offset clockPendingStatus
    call PRINT_AT

ROOM_TWO_GET_CHOICE:

    mov dh, 21
    mov dl, 29
    mov bl, 0Bh
    mov si, offset room2Prompt
    call PRINT_AT

    mov ah, 08h
    int 21h
    mov roomChoice, al

    mov dl, al
    mov ah, 02h
    int 21h

    cmp roomChoice, '1'
    je ROOM_TWO_GLOBE

    cmp roomChoice, '2'
    je ROOM_TWO_BOOKS

    cmp roomChoice, '3'
    je ROOM_TWO_CLOCK

    cmp roomChoice, '4'
    je ROOM_TWO_EXIT_DOOR

    cmp roomChoice, '5'
    je MAIN_MENU

    jmp ROOM_TWO


ROOM_TWO_GLOBE:

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 32
    mov bl, 0Eh
    mov si, offset globeTitle
    call PRINT_AT

    cmp room2KeyFound, 1
    je ROOM_TWO_GLOBE_EMPTY

    mov room2KeyFound, 1
    call SOUND_SUCCESS

    mov dh, 12
    mov dl, 21
    mov bl, 0Ah
    mov si, offset globeKeyFound
    call PRINT_AT
    jmp ROOM_TWO_GLOBE_WAIT

ROOM_TWO_GLOBE_EMPTY:

    mov dh, 12
    mov dl, 24
    mov bl, 0Bh
    mov si, offset globeEmpty
    call PRINT_AT

ROOM_TWO_GLOBE_WAIT:

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; PUZZLE 1: BOOK SEQUENCE
; =====================================

ROOM_TWO_BOOKS:

    cmp room2BookSolved, 1
    je ROOM_TWO_BOOK_ALREADY_SOLVED

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 34
    mov bl, 0Eh
    mov si, offset booksTitle
    call PRINT_AT

    mov dh, 12
    mov dl, 17
    mov bl, 0Bh
    mov si, offset booksClue
    call PRINT_AT

    mov dh, 15
    mov dl, 25
    mov bl, 0Fh
    mov si, offset puzzlePrompt
    call PRINT_AT

    mov di, offset puzzleAnswer
    mov cx, 2
    mov bl, 0
    call READ_FIELD

    mov si, offset puzzleAnswer
    mov di, offset correctBookAnswer
    call COMPARE_STRINGS

    cmp al, 1
    jne ROOM_TWO_BOOK_WRONG

    mov room2BookSolved, 1
    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 22
    mov bl, 0Ah
    mov si, offset bookSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_BOOK_WRONG:

    call SOUND_ERROR
    dec bookAttempts

    mov dh, 18
    mov dl, 24
    mov bl, 0Ch
    mov si, offset puzzleWrong
    call PRINT_AT

    mov dh, 19
    mov dl, 32
    mov bl, 0Eh
    mov si, offset attemptsLeftText
    call PRINT_AT

    mov al, bookAttempts
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    cmp bookAttempts, 0
    jne ROOM_TWO_BOOK_WAIT_AFTER_WRONG

    mov dh, 20
    mov dl, 18
    mov bl, 0Ch
    mov si, offset outOfAttemptsText
    call PRINT_AT

    mov bookAttempts, 3

ROOM_TWO_BOOK_WAIT_AFTER_WRONG:

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_BOOK_ALREADY_SOLVED:

    call CLEAR_SCREEN

    mov dh, 12
    mov dl, 22
    mov bl, 0Ah
    mov si, offset bookSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; PUZZLE 2: CLOCK TIMER
; =====================================

ROOM_TWO_CLOCK:

    cmp room2ClockSolved, 1
    je ROOM_TWO_CLOCK_ALREADY_SOLVED

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 28
    mov bl, 0Eh
    mov si, offset clockTitle
    call PRINT_AT

    mov dh, 11
    mov dl, 20
    mov bl, 0Bh
    mov si, offset clockClue
    call PRINT_AT

    mov dh, 13
    mov dl, 17
    mov bl, 0Bh
    mov si, offset clockClue2
    call PRINT_AT

    mov dh, 16
    mov dl, 25
    mov bl, 0Fh
    mov si, offset puzzlePrompt
    call PRINT_AT

    mov di, offset puzzleAnswer
    mov cx, 2
    mov bl, 0
    call READ_FIELD

    mov si, offset puzzleAnswer
    mov di, offset correctClockAnswer
    call COMPARE_STRINGS

    cmp al, 1
    jne ROOM_TWO_CLOCK_WRONG

    mov room2ClockSolved, 1
    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 22
    mov bl, 0Ah
    mov si, offset clockSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_CLOCK_WRONG:

    call SOUND_ERROR
    dec clockAttempts

    mov dh, 18
    mov dl, 24
    mov bl, 0Ch
    mov si, offset puzzleWrong
    call PRINT_AT

    mov dh, 19
    mov dl, 32
    mov bl, 0Eh
    mov si, offset attemptsLeftText
    call PRINT_AT

    mov al, clockAttempts
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    cmp clockAttempts, 0
    jne ROOM_TWO_CLOCK_WAIT_AFTER_WRONG

    mov dh, 20
    mov dl, 18
    mov bl, 0Ch
    mov si, offset outOfAttemptsText
    call PRINT_AT

    mov clockAttempts, 3

ROOM_TWO_CLOCK_WAIT_AFTER_WRONG:

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_CLOCK_ALREADY_SOLVED:

    call CLEAR_SCREEN

    mov dh, 12
    mov dl, 22
    mov bl, 0Ah
    mov si, offset clockSolvedMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; ROOM 2 EXIT DOOR
; =====================================

ROOM_TWO_EXIT_DOOR:

    cmp room2KeyFound, 1
    jne ROOM_TWO_NEEDS_KEY

    cmp room2BookSolved, 1
    jne ROOM_TWO_NEEDS_PUZZLES

    cmp room2ClockSolved, 1
    jne ROOM_TWO_NEEDS_PUZZLES

    call CLEAR_SCREEN

    mov dh, 9
    mov dl, 32
    mov bl, 0Eh
    mov si, offset libraryDoorTitle
    call PRINT_AT

    mov dh, 12
    mov dl, 24
    mov bl, 0Bh
    mov si, offset libraryCodePrompt
    call PRINT_AT

    mov di, offset room2Code
    mov cx, 4
    mov bl, 0
    call READ_FIELD

    mov si, offset room2Code
    mov di, offset correctRoom2Code
    call COMPARE_STRINGS

    cmp al, 1
    je ROOM_TWO_DOOR_OPEN

    call SOUND_ERROR

    mov dh, 16
    mov dl, 27
    mov bl, 0Ch
    mov si, offset libraryWrongCode
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_NEEDS_KEY:

    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 26
    mov bl, 0Ch
    mov si, offset libraryNeedKey
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


ROOM_TWO_NEEDS_PUZZLES:

    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 20
    mov bl, 0Ch
    mov si, offset needPuzzlesMsg
    call PRINT_AT

    call ROOM_WAIT
    jmp ROOM_TWO


; =====================================
; ROOM 2 COMPLETED
; =====================================

ROOM_TWO_DOOR_OPEN:

    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 10
    mov dl, 30
    mov bl, 0Ah
    mov si, offset libraryDoorOpen
    call PRINT_AT

    mov dh, 13
    mov dl, 24
    mov bl, 0Eh
    mov si, offset room2Complete
    call PRINT_AT

    call ROOM_WAIT

    ; FINAL VICTORY SCREEN

    call SOUND_SUCCESS
    call CLEAR_SCREEN

    mov dh, 8
    mov dl, 32
    mov bl, 0Eh
    mov si, offset gameVictory
    call PRINT_AT

    mov dh, 10
    mov dl, 23
    mov bl, 0Bh
    mov si, offset victoryDecor
    call PRINT_AT

    mov dh, 12
    mov dl, 25
    mov bl, 0Ah
    mov si, offset victoryLine1
    call PRINT_AT

    mov dh, 14
    mov dl, 25
    mov bl, 0Fh
    mov si, offset victoryLine2
    call PRINT_AT

    mov dh, 16
    mov dl, 22
    mov bl, 0Fh
    mov si, offset victoryLine3
    call PRINT_AT

    mov dh, 18
    mov dl, 30
    mov bl, 0Eh
    mov si, offset victoryLine4
    call PRINT_AT

    mov dh, 20
    mov dl, 23
    mov bl, 0Bh
    mov si, offset victoryDecor
    call PRINT_AT

    call WAIT_KEY
    jmp EXIT_GAME


; =====================================
; EXIT GAME
; =====================================

EXIT_GAME:

    call CLEAR_SCREEN

    mov dh, 11
    mov dl, 30
    mov bl, 0Eh
    mov si, offset exitMsg
    call PRINT_AT

    mov ah, 4Ch
    int 21h

MAIN ENDP


; =====================================
; SIMPLE PC SPEAKER SOUND EFFECTS
; =====================================

SOUND_TONE PROC

    push ax
    push dx

    mov ah, 02h
    mov dl, 07h
    int 21h

    pop dx
    pop ax
    ret

SOUND_TONE ENDP


SOUND_SUCCESS PROC

    push cx
    mov cx, 2

SOUND_SUCCESS_LOOP:

    call SOUND_TONE
    loop SOUND_SUCCESS_LOOP

    pop cx
    ret

SOUND_SUCCESS ENDP


SOUND_ERROR PROC

    call SOUND_TONE
    ret

SOUND_ERROR ENDP


; =====================================
; CLEAR SCREEN
; =====================================

CLEAR_SCREEN PROC

    push ax
    push bx
    push cx
    push dx

    ; CLEAR ONLY THE AREA BELOW THE FIXED GAME HEADER
    ; Rows 0-6 contain the permanent header.
    ; Row 24 contains the permanent bottom border.
    mov ax, 0600h
    mov bh, 17h
    mov cx, 0700h
    mov dx, 174Fh
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax

    ret

CLEAR_SCREEN ENDP


; =====================================
; COMMON HEADER FOR ALL SCREENS
; =====================================

PRINT_HEADER PROC

    push ax
    push bx
    push dx
    push si

    ; TOP HORIZONTAL SCREEN BOUNDARY

    mov dh, 0
    mov dl, 0
    mov bl, 0Bh
    mov si, offset screenTopBorder
    call PRINT_AT

    ; BOTTOM HORIZONTAL SCREEN BOUNDARY

    mov dh, 24
    mov dl, 0
    mov bl, 0Bh
    mov si, offset screenBottomBorder
    call PRINT_AT

    ; RED TITLE PANEL - TOP AND BOTTOM

    mov dh, 2
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxBorder
    call PRINT_AT

    mov dh, 6
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxBorder
    call PRINT_AT

    ; RED TITLE PANEL - LEFT AND RIGHT SIDES

    mov dh, 3
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 3
    mov dl, 57
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 4
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 4
    mov dl, 57
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 5
    mov dl, 22
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    mov dh, 5
    mov dl, 57
    mov bl, 0Ch
    mov si, offset headerBoxSide
    call PRINT_AT

    ; FIXED GAME TITLE AND SUBTITLE

    mov dh, 3
    mov dl, 30
    mov bl, 0Eh
    mov si, offset title1
    call PRINT_AT

    mov dh, 4
    mov dl, 29
    mov bl, 0Ch
    mov si, offset title2
    call PRINT_AT

    mov dh, 5
    mov dl, 29
    mov bl, 0Bh
    mov si, offset menuSubtitle
    call PRINT_AT

    pop si
    pop dx
    pop bx
    pop ax

    ret

PRINT_HEADER ENDP


; =====================================
; PRINT COLORED STRING
; DH = ROW
; DL = COLUMN
; BL = COLOR
; SI = STRING ADDRESS
; =====================================

PRINT_AT PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push bp
    push es

    mov di, si
    xor cx, cx

COUNT_CHARS:

    cmp byte ptr [di], 0
    je PRINT_STRING

    inc cx
    inc di
    jmp COUNT_CHARS

PRINT_STRING:

    mov ax, ds
    mov es, ax

    mov bp, si
    mov ah, 13h
    mov al, 01h
    mov bh, 00h
    int 10h

    pop es
    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

PRINT_AT ENDP


; =====================================
; READ USER INPUT
; DI = BUFFER ADDRESS
; CX = MAX CHARACTERS
; BL = 0 NORMAL / 1 PASSWORD
; =====================================

READ_FIELD PROC

    push ax
    push bx
    push cx
    push dx
    push si
    push di

    xor si, si

READ_LOOP:

    mov ah, 08h
    int 21h

    cmp al, 13
    je INPUT_DONE

    cmp al, 8
    je HANDLE_BACKSPACE

    cmp si, cx
    jae READ_LOOP

    mov [di], al
    inc di
    inc si

    cmp bl, 1
    je SHOW_STAR

    mov dl, al
    jmp DISPLAY_CHAR

SHOW_STAR:

    mov dl, '*'

DISPLAY_CHAR:

    mov ah, 02h
    int 21h

    jmp READ_LOOP


HANDLE_BACKSPACE:

    cmp si, 0
    je READ_LOOP

    dec si
    dec di

    mov dl, 8
    mov ah, 02h
    int 21h

    mov dl, ' '
    int 21h

    mov dl, 8
    int 21h

    jmp READ_LOOP


INPUT_DONE:

    mov byte ptr [di], 0

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

READ_FIELD ENDP


; =====================================
; BASIC EMAIL FORMAT VALIDATION
; =====================================

VALIDATE_EMAIL PROC

    push bx
    push cx
    push dx
    push si

    mov bl, 0
    mov bh, 0

EMAIL_CHECK_LOOP:

    mov al, [si]
    cmp al, 0
    je EMAIL_CHECK_END

    cmp al, ' '
    je EMAIL_INVALID

    cmp al, '@'
    je EMAIL_AT_SIGN

    cmp al, '.'
    je EMAIL_DOT

    inc bh
    inc si
    jmp EMAIL_CHECK_LOOP

EMAIL_AT_SIGN:

    cmp bl, 0
    jne EMAIL_INVALID

    cmp bh, 0
    je EMAIL_INVALID

    mov bl, 1
    mov bh, 0

    inc si
    jmp EMAIL_CHECK_LOOP

EMAIL_DOT:

    cmp bl, 1
    jne EMAIL_INVALID

    cmp bh, 0
    je EMAIL_INVALID

    mov bl, 2
    mov bh, 0

    inc si
    jmp EMAIL_CHECK_LOOP

EMAIL_CHECK_END:

    cmp bl, 2
    jne EMAIL_INVALID

    cmp bh, 0
    je EMAIL_INVALID

    mov al, 1
    jmp EMAIL_VALIDATOR_DONE

EMAIL_INVALID:

    mov al, 0

EMAIL_VALIDATOR_DONE:

    pop si
    pop dx
    pop cx
    pop bx

    ret

VALIDATE_EMAIL ENDP


; =====================================
; COMPARE TWO STRINGS
; SI = FIRST STRING
; DI = SECOND STRING
; AL = 1 SAME / 0 DIFFERENT
; =====================================

COMPARE_STRINGS PROC

COMPARE_LOOP:

    mov al, [si]
    cmp al, [di]
    jne STRINGS_DIFFERENT

    cmp al, 0
    je STRINGS_SAME

    inc si
    inc di
    jmp COMPARE_LOOP

STRINGS_SAME:

    mov al, 1
    ret

STRINGS_DIFFERENT:

    mov al, 0
    ret

COMPARE_STRINGS ENDP


; =====================================
; COPY STRING
; SI = SOURCE
; DI = DESTINATION
; =====================================

COPY_STRING PROC

COPY_LOOP:

    mov al, [si]
    mov [di], al

    inc si
    inc di

    cmp al, 0
    jne COPY_LOOP

    ret

COPY_STRING ENDP


; =====================================
; WAIT FOR KEY
; =====================================

WAIT_KEY PROC

    mov dh, 22
    mov dl, 25
    mov bl, 0Fh
    mov si, offset pressKey
    call PRINT_AT

    mov ah, 00h
    int 16h

    ret

WAIT_KEY ENDP

END MAIN