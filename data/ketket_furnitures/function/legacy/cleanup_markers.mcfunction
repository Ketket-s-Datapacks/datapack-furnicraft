
# Remove historical placement helpers and any interrupted model context.
kill @e[type=minecraft:marker,tag=fc.legacy_detector,limit=1024]
kill @e[type=minecraft:marker,tag=fc.legacy_head,limit=1024]
kill @e[type=minecraft:marker,tag=sumfurniture,limit=1024]
kill @e[type=minecraft:marker,tag=fc.frame_context,limit=1024]
schedule function ketket_furnitures:legacy/cleanup_markers 1s replace
