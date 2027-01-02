scoreboard players set @s gb.badges 0
execute if entity @s[advancements={gymbadges:badges/bug=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/dark=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/dragon=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/electric=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/fairy=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/fighting=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/fire=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/flying=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/ghost=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/grass=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/ground=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/ice=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/normal=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/poison=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/psychic=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/rock=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/steel=true}] run scoreboard players add @s gb.badges 1
execute if entity @s[advancements={gymbadges:badges/water=true}] run scoreboard players add @s gb.badges 1
execute if score @s gb.badges matches 0 run scoreboard players set @s gb.cap 20
execute if score @s gb.badges matches 1 run scoreboard players set @s gb.cap 30
execute if score @s gb.badges matches 2 run scoreboard players set @s gb.cap 40
execute if score @s gb.badges matches 3 run scoreboard players set @s gb.cap 50
execute if score @s gb.badges matches 4 run scoreboard players set @s gb.cap 60
execute if score @s gb.badges matches 5 run scoreboard players set @s gb.cap 70
execute if score @s gb.badges matches 6 run scoreboard players set @s gb.cap 80
execute if score @s gb.badges matches 7 run scoreboard players set @s gb.cap 90
execute if score @s gb.badges matches 8.. run scoreboard players set @s gb.cap 100
scoreboard players operation @s gb.req = @s gb.cap
scoreboard players remove @s gb.req 5
tag @s remove gb_cap_30
tag @s remove gb_cap_40
tag @s remove gb_cap_50
tag @s remove gb_cap_60
tag @s remove gb_cap_70
tag @s remove gb_cap_80
tag @s remove gb_cap_90
tag @s remove gb_cap_100
execute if score @s gb.cap matches 30 run tag @s add gb_cap_30
execute if score @s gb.cap matches 40 run tag @s add gb_cap_40
execute if score @s gb.cap matches 50 run tag @s add gb_cap_50
execute if score @s gb.cap matches 60 run tag @s add gb_cap_60
execute if score @s gb.cap matches 70 run tag @s add gb_cap_70
execute if score @s gb.cap matches 80 run tag @s add gb_cap_80
execute if score @s gb.cap matches 90 run tag @s add gb_cap_90
execute if score @s gb.cap matches 100 run tag @s add gb_cap_100
execute if score @s gb.badges matches 6.. unless entity @s[advancements={gymbadges:badges/flight=true}] run advancement grant @s only gymbadges:badges/flight
execute unless score @s gb.badges matches 6.. if entity @s[advancements={gymbadges:badges/flight=true}] run advancement revoke @s only gymbadges:badges/flight
