VAR test_int = 1
VAR test_bool = false

//GAME STATE
// 0 == None state, ready to enter new branch at any time
// 1 == NPC Dialogue, use the dialogue box of the current NPC
// 2 == Player Dialogue, use the player's dialogue
VAR state = 0

->CONTROL

==CONTROL==
~state = 0
*[c0] -> TEST_PLAYER_1 
->DONE


// Test debug lines to see if it works
==TEST_PLAYER_1==
~state = 2
*[Affirmative option!]->TEST_NPC_2_YES
*[Negative option...]->TEST_NPC_2_NO

==TEST_NPC_2_YES==
~state = 1
Yeah!
*[next]->CONTROL 

==TEST_NPC_2_NO==
~state = 1
Damn...
*[next]->CONTROL 

