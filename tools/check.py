"""Validate files and local Markdown links, then optionally assemble a user ZIP."""
from pathlib import Path
from urllib.parse import unquote
import re
import sys
import zipfile

root = Path(__file__).resolve().parents[1]
presets = sorted(p.relative_to(root).as_posix() for p in (root / "Presets").rglob("*.setting"))
fuses = sorted(p.name for p in (root / "Fuses").glob("*.fuse"))
if fuses != ["EmberHorizon.fuse", "EmberLeader.fuse", "EmberPlanet.fuse", "EmberStar.fuse"]:
    sys.exit("Unexpected Fuse inventory")
if len(presets) != 43 or presets != (root / "tests/presets.txt").read_text(encoding="utf8").splitlines():
    sys.exit("Check tests/presets.txt against Presets")
gallery = (root / "docs/gallery.md").read_text(encoding="utf8")
for path in presets:
    if gallery.count("(../" + path + ")") != 1:
        sys.exit("Missing or duplicate gallery link: " + path)

checked = 0
pages = [*root.glob("*.md"), *(root / "docs").glob("*.md")]
for page in pages:
    content = page.read_text(encoding="utf8")
    for link in re.findall(r'(?:\]\(|(?:href|src)=")([^)"\s]+)', content):
        if link.startswith(("https://", "http://")):
            continue
        checked += 1
        path, _, anchor = unquote(link).partition("#")
        target = (page.parent / path).resolve() if path else page
        if not target.is_relative_to(root) or not target.exists():
            sys.exit(f"{page.name}: missing {link}")
        if anchor:
            headings = re.findall(r"^#+ (.+)$", target.read_text(encoding="utf8"), re.M)
            ids = [re.sub(r"[^\w -]", "", s.lower()).replace(" ", "-") for s in headings]
            if anchor not in ids:
                sys.exit(f"{page.name}: bad anchor {link}")
print(f"OK: {len(fuses)} Fuses, {len(presets)} presets, {checked} local links")
if "--package" in sys.argv:
    dest = root / "build/Ember_Fusion_v5.zip"
    dest.parent.mkdir(exist_ok=True)
    files = [root / "FONT_LICENSE.txt", *pages, *[root / p for p in presets]]
    files += [root / "Fuses" / n for n in fuses]
    files += [p for p in (root / "assets").iterdir() if p.is_file()]
    with zipfile.ZipFile(dest, "w", compression=zipfile.ZIP_DEFLATED) as archive:
        for p in sorted(files):
            archive.write(p, "Ember-Fusion/" + p.relative_to(root).as_posix())
    with zipfile.ZipFile(dest) as archive:
        if archive.testzip():
            sys.exit("Archive verification failed")
    print(dest)
