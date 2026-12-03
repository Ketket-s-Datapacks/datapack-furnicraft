# Keep the old model pivot and avoid touching an occupied block or existing stool.
execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air run return 0
execute if entity @e[type=minecraft:interaction,tag=furniture,distance=..0.49] run return 0
execute if entity @e[type=minecraft:block_display,tag=chair1,tag=justspawn,distance=..0.95] run return 0
return run execute summon minecraft:marker run function ketket_furnitures:oak_stool_pilot/model_context
