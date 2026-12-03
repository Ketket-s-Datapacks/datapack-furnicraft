# A frame outside its synchronous player callback is kept for inspection.
execute as @e[type=minecraft:item_frame,tag=fc.oak_pending] if data entity @s data{furniture:1b,chair1:1b,oak:1b} run tag @s add fc.oak_unresolved
tag @e[type=minecraft:item_frame,tag=fc.oak_unresolved,tag=fc.oak_pending] remove fc.oak_pending
