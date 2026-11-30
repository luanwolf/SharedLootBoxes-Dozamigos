import os
import shutil
import zipfile

root = os.path.join(os.path.dirname(__file__), "mods-unpacked")
out = os.path.join(os.path.dirname(__file__), "DozamigosSharedLootBoxes.zip")
# Workshop mode ignores Brotato/mods. Zips load only from a subscribed item folder.
mods_dir = r"C:\Program Files (x86)\Steam\steamapps\workshop\content\1942280\3723159730"
dest = os.path.join(mods_dir, "Dozamigos Shared Loot Boxes.zip")

with zipfile.ZipFile(out, "w", compression=zipfile.ZIP_DEFLATED) as zipped:
    for dirpath, _, files in os.walk(root):
        for name in files:
            full = os.path.join(dirpath, name)
            arc = os.path.relpath(full, os.path.dirname(root)).replace("\\", "/")
            zipped.write(full, arc)
            print(arc)

os.makedirs(mods_dir, exist_ok=True)
shutil.copyfile(out, dest)
print("installed", dest, os.path.getsize(dest))
