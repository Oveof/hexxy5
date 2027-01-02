scoreboard players set @s badges 0
function gymbadges:recount
tellraw @s [{"text":"Badges: ","color":"gold"},{"score":{"name":"@s","objective":"gb.badges"}},{"text":" | Level cap: "},{"score":{"name":"@s","objective":"gb.cap"}}]
tellraw @s [{"text":"Next badge: beat a new type's gym at level ","color":"yellow"},{"score":{"name":"@s","objective":"gb.req"},"color":"gold","bold":true},{"text":"+","color":"gold","bold":true}]
execute if score @s gb.badges matches 6.. run tellraw @s {"text":"Flying on Pokémon: unlocked","color":"aqua"}
execute unless score @s gb.badges matches 6.. run tellraw @s {"text":"Flying on Pokémon: needs 6 badges","color":"gray"}
tellraw @s [{"text":"Pokémon up to level ","color":"green"},{"score":{"name":"@s","objective":"gb.cap"},"bold":true},{"text":" obey you. Higher ones won't listen in battle."}]
tellraw @s {"text":"Badges | Pokémon obey up to | Next badge needs gym level","color":"gold","underlined":true}
execute if score @s gb.badges matches 0 run tellraw @s {"text":">   0  |  level  20  |  15+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 0 run tellraw @s {"text":"     0  |  level  20  |  15+","color":"gray"}
execute if score @s gb.badges matches 1 run tellraw @s {"text":">   1  |  level  30  |  25+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 1 run tellraw @s {"text":"     1  |  level  30  |  25+","color":"gray"}
execute if score @s gb.badges matches 2 run tellraw @s {"text":">   2  |  level  40  |  35+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 2 run tellraw @s {"text":"     2  |  level  40  |  35+","color":"gray"}
execute if score @s gb.badges matches 3 run tellraw @s {"text":">   3  |  level  50  |  45+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 3 run tellraw @s {"text":"     3  |  level  50  |  45+","color":"gray"}
execute if score @s gb.badges matches 4 run tellraw @s {"text":">   4  |  level  60  |  55+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 4 run tellraw @s {"text":"     4  |  level  60  |  55+","color":"gray"}
execute if score @s gb.badges matches 5 run tellraw @s {"text":">   5  |  level  70  |  65+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 5 run tellraw @s {"text":"     5  |  level  70  |  65+","color":"gray"}
execute if score @s gb.badges matches 6 run tellraw @s {"text":">   6  |  level  80  |  75+  (flying unlocked)","color":"yellow","bold":true}
execute unless score @s gb.badges matches 6 run tellraw @s {"text":"     6  |  level  80  |  75+  (flying unlocked)","color":"gray"}
execute if score @s gb.badges matches 7 run tellraw @s {"text":">   7  |  level  90  |  85+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 7 run tellraw @s {"text":"     7  |  level  90  |  85+","color":"gray"}
execute if score @s gb.badges matches 8.. run tellraw @s {"text":">  8+  |  level 100  |  95+","color":"yellow","bold":true}
execute unless score @s gb.badges matches 8.. run tellraw @s {"text":"    8+  |  level 100  |  95+","color":"gray"}
