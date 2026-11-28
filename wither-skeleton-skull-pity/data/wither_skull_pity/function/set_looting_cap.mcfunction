# Highest looting level that still gives extra percentage points (0 - 100)
# Usage: /function wither_skull_pity:set_looting_cap {level:3}
$scoreboard players set #cap skullpity.config $(level)
execute if score #cap skullpity.config matches ..-1 run scoreboard players set #cap skullpity.config 0
execute if score #cap skullpity.config matches 101.. run scoreboard players set #cap skullpity.config 100
execute if entity @s run function wither_skull_pity:settings
