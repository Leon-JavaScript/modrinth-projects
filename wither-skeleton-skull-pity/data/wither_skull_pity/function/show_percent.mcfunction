# Prints a percentage stored in thousandths of a percent (#show) with a label,
# showing only as many decimals as needed (2500 -> 2.5%, 1000 -> 1%, 4350 -> 4.35%, 5 -> 0.005%)
# Usage: function wither_skull_pity:show_percent {label:"Base chance: "}
scoreboard players operation #w skullpity.tmp = #show skullpity.tmp
scoreboard players operation #w skullpity.tmp /= #1000 skullpity.config
scoreboard players operation #f skullpity.tmp = #show skullpity.tmp
scoreboard players operation #f skullpity.tmp %= #1000 skullpity.config
scoreboard players operation #f1 skullpity.tmp = #f skullpity.tmp
scoreboard players operation #f1 skullpity.tmp /= #100 skullpity.config
scoreboard players operation #f2 skullpity.tmp = #f skullpity.tmp
scoreboard players operation #f2 skullpity.tmp /= #ten skullpity.config
scoreboard players operation #m100 skullpity.tmp = #f skullpity.tmp
scoreboard players operation #m100 skullpity.tmp %= #100 skullpity.config
scoreboard players operation #m10 skullpity.tmp = #f skullpity.tmp
scoreboard players operation #m10 skullpity.tmp %= #ten skullpity.config

# No decimals
$execute if score #f skullpity.tmp matches 0 run tellraw @s [{"text":"$(label)","color":"gray"},{"score":{"name":"#w","objective":"skullpity.tmp"},"color":"gold"},{"text":"%","color":"gold"}]
# One decimal
$execute if score #m100 skullpity.tmp matches 0 unless score #f skullpity.tmp matches 0 run tellraw @s [{"text":"$(label)","color":"gray"},{"score":{"name":"#w","objective":"skullpity.tmp"},"color":"gold"},{"text":".","color":"gold"},{"score":{"name":"#f1","objective":"skullpity.tmp"},"color":"gold"},{"text":"%","color":"gold"}]
# Two decimals
$execute if score #m10 skullpity.tmp matches 0 unless score #m100 skullpity.tmp matches 0 if score #f2 skullpity.tmp matches ..9 run tellraw @s [{"text":"$(label)","color":"gray"},{"score":{"name":"#w","objective":"skullpity.tmp"},"color":"gold"},{"text":".0","color":"gold"},{"score":{"name":"#f2","objective":"skullpity.tmp"},"color":"gold"},{"text":"%","color":"gold"}]
$execute if score #m10 skullpity.tmp matches 0 unless score #m100 skullpity.tmp matches 0 if score #f2 skullpity.tmp matches 10.. run tellraw @s [{"text":"$(label)","color":"gray"},{"score":{"name":"#w","objective":"skullpity.tmp"},"color":"gold"},{"text":".","color":"gold"},{"score":{"name":"#f2","objective":"skullpity.tmp"},"color":"gold"},{"text":"%","color":"gold"}]
# Three decimals
$execute unless score #m10 skullpity.tmp matches 0 if score #f skullpity.tmp matches ..9 run tellraw @s [{"text":"$(label)","color":"gray"},{"score":{"name":"#w","objective":"skullpity.tmp"},"color":"gold"},{"text":".00","color":"gold"},{"score":{"name":"#f","objective":"skullpity.tmp"},"color":"gold"},{"text":"%","color":"gold"}]
$execute unless score #m10 skullpity.tmp matches 0 if score #f skullpity.tmp matches 10..99 run tellraw @s [{"text":"$(label)","color":"gray"},{"score":{"name":"#w","objective":"skullpity.tmp"},"color":"gold"},{"text":".0","color":"gold"},{"score":{"name":"#f","objective":"skullpity.tmp"},"color":"gold"},{"text":"%","color":"gold"}]
$execute unless score #m10 skullpity.tmp matches 0 if score #f skullpity.tmp matches 100.. run tellraw @s [{"text":"$(label)","color":"gray"},{"score":{"name":"#w","objective":"skullpity.tmp"},"color":"gold"},{"text":".","color":"gold"},{"score":{"name":"#f","objective":"skullpity.tmp"},"color":"gold"},{"text":"%","color":"gold"}]
