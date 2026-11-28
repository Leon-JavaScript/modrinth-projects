# Runs as the player at the position of the killed wither skeleton
# 1) Did the kill drop a skull normally?
scoreboard players set #dropped skullpity.tmp 0
execute if entity @e[type=minecraft:item,distance=..4,tag=!skullpity.item,nbt={Age:0s,Item:{id:"minecraft:wither_skeleton_skull"}}] run scoreboard players set #dropped skullpity.tmp 1
execute if entity @e[type=minecraft:item,distance=..4,tag=!skullpity.item,nbt={Age:1s,Item:{id:"minecraft:wither_skeleton_skull"}}] run scoreboard players set #dropped skullpity.tmp 1

# 2) Drop -> reset pity, otherwise award points
execute if score #dropped skullpity.tmp matches 1 run scoreboard players set @s skullpity.points 0
execute if score #dropped skullpity.tmp matches 0 run function wither_skull_pity:gain
