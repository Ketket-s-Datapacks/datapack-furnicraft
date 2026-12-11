"""Build the Oak Stool pilot as a separate datapack directory."""

import argparse
import hashlib
import json
import shutil
from pathlib import Path


PILOT = Path(__file__).resolve().parent
SOURCE = PILOT.parents[2]
NAMESPACE = Path("data/ketket_furnitures")
OAK_STOOL = Path("chairs/chair1/oak.json")
SET_TYPE = "function ketket_furnitures:place/settype/findtype"


def write_json(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def furniture_manifest(source):
    manifest = {}
    for file in sorted((source / NAMESPACE / "loot_table").rglob("*.json")):
        relative = file.relative_to(source / NAMESPACE / "loot_table")
        if relative.parts[0] == "benchmenu":
            continue
        modifier = source / NAMESPACE / "item_modifier" / relative
        manifest[relative.as_posix()] = {
            "loot_sha256": hashlib.sha256(file.read_bytes()).hexdigest(),
            "modifier_sha256": hashlib.sha256(modifier.read_bytes()).hexdigest(),
        }
    return manifest


def prepare(source, destination, baseline):
    if destination.exists() or destination.is_relative_to(SOURCE) or destination.is_relative_to(source) or destination.parent == SOURCE.parent:
        raise SystemExit("Choose a new destination inside a separate test world's datapacks directory.")
    if not baseline:
        original_loot = source / NAMESPACE / "loot_table" / OAK_STOOL
        loot = json.loads(original_loot.read_text(encoding="utf-8-sig"))
        entry = loot["pools"][0]["entries"][0]
        if entry["name"] != "minecraft:player_head" or entry["modifier"] != "ketket_furnitures:chairs/chair1/oak":
            raise SystemExit("Use --source to provide the historical player-head baseline for this pilot.")
    destination.mkdir(parents=True)
    shutil.copy2(source / "pack.mcmeta", destination)
    shutil.copytree(source / "data", destination / "data")
    if baseline:
        return

    namespace = destination / NAMESPACE
    loot_path = namespace / "loot_table" / OAK_STOOL
    entry["name"] = "minecraft:item_frame"
    write_json(loot_path, loot)

    modifier_path = namespace / "item_modifier" / OAK_STOOL
    modifier = json.loads(modifier_path.read_text(encoding="utf-8-sig"))
    components, = (step["components"] for step in modifier["functions"] if step["type"] == "set_components")
    components.update({
        "minecraft:item_model": "minecraft:player_head",
        "minecraft:entity_data": {"id": "minecraft:item_frame", "Tags": ["fc.oak_pending"]},
    })
    write_json(modifier_path, modifier)

    model = namespace / "function/place/chairs/chair1.mcfunction"
    original = model.read_text(encoding="utf-8-sig")
    assert original.count(SET_TYPE) == 1
    model.write_text(
        original.replace(SET_TYPE, (
            "execute if entity @s[type=minecraft:marker,tag=fc.oak_context] "
            "run return run function ketket_furnitures:oak_stool_pilot/finish_model\n"
            + SET_TYPE
        )),
        encoding="utf-8",
    )
    for entrypoint in ("load", "tick"):
        path = namespace / f"function/{entrypoint}.mcfunction"
        with path.open("a", encoding="utf-8") as file:
            file.write(f"\nfunction ketket_furnitures:oak_stool_pilot/{entrypoint}\n")
    shutil.copytree(PILOT / "data", destination / "data", dirs_exist_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("destination", type=Path)
    parser.add_argument("--source", type=Path, default=SOURCE, help="Source pack to copy.")
    parser.add_argument("--baseline", action="store_true", help="Copy the selected source without the historical pilot overlay.")
    parser.add_argument("--manifest", type=Path, help="Write the source furniture inventory outside the source pack.")
    args = parser.parse_args()
    destination = args.destination.resolve()
    if args.manifest:
        manifest = args.manifest.resolve()
        if manifest.exists() or manifest.is_relative_to(SOURCE):
            parser.error("Choose a new manifest path outside the source FurniCraft pack.")
    source = args.source.resolve()
    prepare(source, destination, args.baseline)
    if args.manifest:
        write_json(manifest, furniture_manifest(source))


if __name__ == "__main__":
    main()
