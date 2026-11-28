# Shows the current settings to the executing player
tellraw @s [{"text":"Wither Skull Pity settings","color":"gold","bold":true}]
tellraw @s [{"text":"Max points: ","color":"gray"},{"score":{"name":"#max","objective":"skullpity.config"},"color":"gold"}]
scoreboard players operation #show skullpity.tmp = #base skullpity.config
function wither_skull_pity:show_percent {label:"Base point gain: "}
scoreboard players operation #show skullpity.tmp = #bonus skullpity.config
function wither_skull_pity:show_percent {label:"Looting bonus gain per level: "}
tellraw @s [{"text":"Looting bonus up to level: ","color":"gray"},{"score":{"name":"#cap","objective":"skullpity.config"},"color":"gold"}]
