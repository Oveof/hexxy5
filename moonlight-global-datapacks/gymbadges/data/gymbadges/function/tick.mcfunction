scoreboard players enable @a badges
execute as @a[scores={badges=1..}] run function gymbadges:show
execute as @a if items entity @s weapon.mainhand rad_gyms:gym_key run function gymbadges:key_hint
