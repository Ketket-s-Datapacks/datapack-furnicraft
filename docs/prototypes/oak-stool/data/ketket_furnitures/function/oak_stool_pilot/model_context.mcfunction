tag @s add fc.oak_context
function ketket_furnitures:place/chairs/chair1
execute store result score #displays fc.oak_pilot if entity @e[type=minecraft:block_display,tag=fc.oak_part,distance=..0.95]
execute store result score #interactions fc.oak_pilot if entity @e[type=minecraft:interaction,tag=fc.oak_part,distance=..0.95]
execute if score #displays fc.oak_pilot matches 7 if score #interactions fc.oak_pilot matches 1 run return run function ketket_furnitures:oak_stool_pilot/commit_model
kill @e[tag=fc.oak_part,distance=..0.95]
kill @s
return 0
