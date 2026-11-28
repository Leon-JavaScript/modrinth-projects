# Points are stored internally in thousandths of a point.
# gain = max points * (base% + bonus% * min(looting, cap)) / 100

# Effective looting level = min(looting, cap)
scoreboard players operation #lvl skullpity.tmp = #looting skullpity.tmp
scoreboard players operation #lvl skullpity.tmp < #cap skullpity.config

# Total chance in thousandths of a percent, capped at 100%
scoreboard players operation #chance skullpity.tmp = #lvl skullpity.tmp
scoreboard players operation #chance skullpity.tmp *= #bonus skullpity.config
scoreboard players operation #chance skullpity.tmp += #base skullpity.config
execute if score #chance skullpity.tmp matches 100001.. run scoreboard players set #chance skullpity.tmp 100000

# Gain in thousandths of a point
scoreboard players operation #gain skullpity.tmp = #max skullpity.config
scoreboard players operation #gain skullpity.tmp *= #chance skullpity.tmp
scoreboard players operation #gain skullpity.tmp /= #100 skullpity.config
scoreboard players operation @s skullpity.points += #gain skullpity.tmp

# Pity full -> guaranteed skull
execute if score @s skullpity.points >= #threshold skullpity.config run function wither_skull_pity:pity_drop
