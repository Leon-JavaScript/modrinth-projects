# Shows the executing player their current pity
scoreboard players add @s skullpity.points 0
scoreboard players operation #whole skullpity.tmp = @s skullpity.points
scoreboard players operation #whole skullpity.tmp /= #1000 skullpity.config
scoreboard players operation #frac skullpity.tmp = @s skullpity.points
scoreboard players operation #frac skullpity.tmp %= #1000 skullpity.config
scoreboard players operation #frac skullpity.tmp /= #100 skullpity.config
tellraw @s [{"text":"Wither Skull Pity: ","color":"gray"},{"score":{"name":"#whole","objective":"skullpity.tmp"},"color":"gold"},{"text":".","color":"gold"},{"score":{"name":"#frac","objective":"skullpity.tmp"},"color":"gold"},{"text":" / ","color":"gray"},{"score":{"name":"#max","objective":"skullpity.config"},"color":"gold"}]
