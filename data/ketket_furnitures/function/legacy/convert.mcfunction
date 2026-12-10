scoreboard players set @s fc.convert 0
execute unless predicate ketket_furnitures:legacy/held_item run return run tellraw @s {"text":"Hold a legacy FurniCraft item in your main hand.","color":"yellow"}
execute if items entity @s weapon.mainhand minecraft:player_head[minecraft:custom_data~{furniture:1,carpenterbench:1}] run return run function ketket_furnitures:legacy/convert_bench
function ketket_furnitures:legacy/convert_head
