advancement revoke @s only ketket_furnitures:oak_stool_pilot/use
# Minecraft can fire item_used_on_block after a use that did not spawn a frame.
# Pilot assumption: a fresh pending frame was spawned by this synchronous call.
execute store result score #candidates fc.oak_pilot if entity @e[type=minecraft:item_frame,tag=fc.oak_pending,distance=..7,nbt={data:{furniture:1b,chair1:1b,oak:1b}}]
execute unless score #candidates fc.oak_pilot matches 1 run return 0
execute store result score #placed fc.oak_pilot as @e[type=minecraft:item_frame,tag=fc.oak_pending,distance=..7,nbt={data:{furniture:1b,chair1:1b,oak:1b}},limit=1] run function ketket_furnitures:oak_stool_pilot/process_frame
execute if score #placed fc.oak_pilot matches 1 run advancement grant @s only ketket_furnitures:adv_handmade
execute if score #placed fc.oak_pilot matches 0 if entity @s[gamemode=!creative] run function ketket_furnitures:oak_stool_pilot/refund
