# The caller owns this pivot and checked for existing unfinished chair1 parts.
tag @e[type=minecraft:block_display,tag=chair1,tag=justspawn,distance=..0.95] add fc.oak_part
tag @e[type=minecraft:interaction,tag=chair1,tag=justspawn,distance=..0.49] add fc.oak_part
execute as @e[type=minecraft:block_display,tag=fc.oak_part,tag=log,distance=..0.95] run function ketket_furnitures:internal/block_state/from_storage {storage:"typeholder",path:"type.oak.log"}
execute as @e[type=minecraft:block_display,tag=fc.oak_part,tag=planks,distance=..0.95] run function ketket_furnitures:internal/block_state/from_storage {storage:"typeholder",path:"type.oak.planks"}
execute as @e[type=minecraft:block_display,tag=fc.oak_part,distance=..0.95] run data modify entity @s view_range set value 0.70f
tag @e[type=minecraft:interaction,tag=fc.oak_part,distance=..0.49] add oak
