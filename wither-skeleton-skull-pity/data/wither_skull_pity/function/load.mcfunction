# Objectives
scoreboard objectives add skullpity.points dummy
scoreboard objectives add skullpity.kills minecraft.killed:minecraft.wither_skeleton
scoreboard objectives add skullpity.config dummy
scoreboard objectives add skullpity.tmp dummy

# Constants
scoreboard players set #ten skullpity.config 10
scoreboard players set #100 skullpity.config 100
scoreboard players set #1000 skullpity.config 1000

# Defaults (only set if nothing has been configured yet)
# Percent values are stored in thousandths of a percent (2500 = 2.5%)
execute unless score #max skullpity.config matches -2147483648.. run scoreboard players set #max skullpity.config 600
execute unless score #base skullpity.config matches -2147483648.. run scoreboard players set #base skullpity.config 2500
execute unless score #bonus skullpity.config matches -2147483648.. run scoreboard players set #bonus skullpity.config 1000
execute unless score #cap skullpity.config matches -2147483648.. run scoreboard players set #cap skullpity.config 3
function wither_skull_pity:update_threshold
