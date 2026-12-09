# No item is stored inside this frame. Preserve unexpected contents for inspection.
execute if data entity @s Item run return -1
tag @s remove fc.oak_pending
data remove storage ketket_furnitures:oak_stool_pilot anchor
data modify storage ketket_furnitures:oak_stool_pilot anchor.x set from entity @s block_pos[0]
data modify storage ketket_furnitures:oak_stool_pilot anchor.y set from entity @s block_pos[1]
data modify storage ketket_furnitures:oak_stool_pilot anchor.z set from entity @s block_pos[2]
scoreboard players set #model fc.oak_pilot 0
# A vanilla skull can use the floor or wall, so the pilot rejects the underside.
execute unless data entity @s {Facing:0b} store result score #model fc.oak_pilot run function ketket_furnitures:oak_stool_pilot/at_anchor with storage ketket_furnitures:oak_stool_pilot anchor
data remove storage ketket_furnitures:oak_stool_pilot anchor
kill @s
return run scoreboard players get #model fc.oak_pilot
