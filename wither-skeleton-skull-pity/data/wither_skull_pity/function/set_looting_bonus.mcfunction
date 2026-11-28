# Extra percentage points gain per looting level (0 - 100, up to 3 decimals)
# Usage: /function wither_skull_pity:set_looting_bonus {percent:1}
$data modify storage wither_skull_pity:config tmp set value $(percent)d
execute store result score #bonus skullpity.config run data get storage wither_skull_pity:config tmp 10000
data remove storage wither_skull_pity:config tmp
# Round to thousandths of a percent
scoreboard players add #bonus skullpity.config 5
scoreboard players operation #bonus skullpity.config /= #ten skullpity.config
execute if score #bonus skullpity.config matches ..0 run scoreboard players set #bonus skullpity.config 0
execute if score #bonus skullpity.config matches 100001.. run scoreboard players set #bonus skullpity.config 100000
execute if entity @s run function wither_skull_pity:settings
