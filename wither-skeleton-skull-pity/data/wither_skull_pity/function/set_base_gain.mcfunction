# Base percentage gain of the required points per kill (0 - 100, up to 3 decimals)
# Usage: /function wither_skull_pity:set_base_gain {percent:2.5}
$data modify storage wither_skull_pity:config tmp set value $(percent)d
execute store result score #base skullpity.config run data get storage wither_skull_pity:config tmp 10000
data remove storage wither_skull_pity:config tmp
# Round to thousandths of a percent
scoreboard players add #base skullpity.config 5
scoreboard players operation #base skullpity.config /= #ten skullpity.config
execute if score #base skullpity.config matches ..0 run scoreboard players set #base skullpity.config 0
execute if score #base skullpity.config matches 100001.. run scoreboard players set #base skullpity.config 100000
execute if entity @s run function wither_skull_pity:settings
