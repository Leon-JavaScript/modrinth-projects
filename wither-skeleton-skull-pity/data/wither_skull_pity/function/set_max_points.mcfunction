# Points needed for a guaranteed skull (1 - 10000)
# Usage: /function wither_skull_pity:set_max_points {points:600}
$scoreboard players set #max skullpity.config $(points)
execute if score #max skullpity.config matches ..0 run scoreboard players set #max skullpity.config 1
execute if score #max skullpity.config matches 10001.. run scoreboard players set #max skullpity.config 10000
function wither_skull_pity:update_threshold
execute if entity @s run function wither_skull_pity:settings
