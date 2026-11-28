# Runs as a player who killed a wither skeleton (one pass per kill)
scoreboard players remove @s skullpity.kills 1

# Looting level of the main hand item (0 if none)
scoreboard players set #looting skullpity.tmp 0
execute store result score #looting skullpity.tmp run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:looting"

# Find the wither skeleton that just died and has not been counted yet (nearest to the player)
tag @e[type=minecraft:wither_skeleton,tag=!skullpity.counted,nbt={Health:0.0f},sort=nearest,limit=1] add skullpity.current

# Evaluate at the death position (fallback: the player's position)
execute if entity @e[tag=skullpity.current,limit=1] at @e[tag=skullpity.current,limit=1] run function wither_skull_pity:resolve
execute unless entity @e[tag=skullpity.current] run function wither_skull_pity:resolve

tag @e[tag=skullpity.current] add skullpity.counted
tag @e[tag=skullpity.current] remove skullpity.current

# Multiple kills in the same tick
execute if score @s skullpity.kills matches 1.. run function wither_skull_pity:process_kill
