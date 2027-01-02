# Called by Rad Gyms leader rewards: function gymbadges:won {type:"<type>",level:<gym level>}
function gymbadges:recount
$scoreboard players set @s gb.gymlvl $(level)
$execute if entity @s[advancements={gymbadges:badges/$(type)=true}] run return run tellraw @s {"text":"You already have this gym's badge.","color":"gray"}
execute if score @s gb.gymlvl < @s gb.req run return run tellraw @s [{"text":"No badge: this gym was level ","color":"red"},{"score":{"name":"@s","objective":"gb.gymlvl"}},{"text":". Badges need level "},{"score":{"name":"@s","objective":"gb.req"}},{"text":"+ at your current cap."}]
$advancement grant @s only gymbadges:badges/$(type)
tellraw @s [{"text":"Badges: ","color":"gold"},{"score":{"name":"@s","objective":"gb.badges"}},{"text":" | Level cap: "},{"score":{"name":"@s","objective":"gb.cap"}}]
tellraw @s [{"text":"Pokémon up to level ","color":"green"},{"score":{"name":"@s","objective":"gb.cap"},"bold":true},{"text":" obey you. Higher ones won't listen in battle."}]
tellraw @s [{"text":"Next badge: beat a new type's gym at level ","color":"yellow"},{"score":{"name":"@s","objective":"gb.req"},"color":"gold","bold":true},{"text":"+","color":"gold","bold":true}]
