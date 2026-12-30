# -*- coding: utf-8 -*-
"""Wandelt TraktInstaller.xmp2 in das MpeIndex-Template-Schema um."""
import os
import re
import xml.etree.ElementTree as ET

ROOT = r"C:\OpenCode\Trakt"
SRC = os.path.join(ROOT, "MPEI", "TraktInstaller.xmp2")
OUT = os.path.join(ROOT, "packaging", "template.xml")
os.makedirs(os.path.join(ROOT, "packaging"), exist_ok=True)

tree = ET.parse(SRC)
root = tree.getroot()
print("Kinder:", [c.tag for c in root])

# Projektspezifisches raus
for tag in ("ProjectSettings", "PluginDependencies", "IsSkin"):
    el = root.find(tag)
    if el is not None:
        root.remove(el)

# Version aus dem Build
ver = root.find("GeneralInfo/Version")
if ver is not None:
    for k, v in zip(("Major", "Minor", "Build", "Revision"), (6, 0, 7, 999)):
        e = ver.find(k)
        if e is None:
            e = ET.SubElement(ver, k)
        e.text = str(v)

# Version 2.0 (Template-Schema)
v = root.find("Version")
if v is not None:
    v.text = "2.0"

# Root als Template schreiben (ohne Deklaration/Formatierung wie ET)
tree.write(OUT, encoding="utf-8", xml_declaration=True)
print("geschrieben:", OUT, os.path.getsize(OUT))

# Kontrolle
r2 = ET.parse(OUT).getroot()
groups = r2.findall("./Groups/Items/GroupItem")
print("Gruppen:", [(g.get("Name"), len(g.findall("./Files/Items/FileItem"))) for g in groups])
print("Sections:", len(r2.findall("./Sections/Items/SectionItem")))
print("GeneralInfo-Felder:", [c.tag for c in r2.find("GeneralInfo")][:14])
