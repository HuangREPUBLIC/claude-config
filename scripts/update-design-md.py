"""用法：update-design-md.py <上游 design-md 目录> <本地 design-md skill 目录>"""
import re
import shutil
import sys
from pathlib import Path

upstream, skill = Path(sys.argv[1]), Path(sys.argv[2])
refs = skill / "references"
md = skill / "SKILL.md"
text = md.read_text(encoding="utf-8")

ROW = re.compile(r"^\| `([^`]+)` \|.*$", re.M)
rows = {m[1]: m[0] for m in ROW.finditer(text)}

for src in sorted(upstream.glob("*/DESIGN.md")):
    slug = src.parent.name
    shutil.copyfile(src, refs / f"{slug}.md")
    if slug in rows:
        continue
    m = re.search(r"^description: *(.+)$", src.read_text(encoding="utf-8"), re.M)
    if not m:
        sys.exit(f"{slug} 没有 description，没法写进索引")
    desc = m[1].strip().strip("\"'").replace('\\"', '"').replace("|", "\\|")
    if len(desc) > 200:
        desc = desc[:200].rsplit(" ", 1)[0] + "..."
    rows[slug] = f"| `{slug}` | {desc} |"
    print(f"新品牌：{slug}")

for f in refs.glob("*.md"):
    if not (upstream / f.stem / "DESIGN.md").is_file():
        print(f"警告：上游没有 {f.stem} 了，保留现有版本", file=sys.stderr)

found = list(ROW.finditer(text))
table = "\n".join(rows[k] for k in sorted(rows))
text = text[: found[0].start()] + table + text[found[-1].end() :]
n = len(rows)
text = re.sub(r"collection of \d+ DESIGN\.md", f"collection of {n} DESIGN.md", text)
text = re.sub(r"bundles \d+ of these", f"bundles {n} of these", text)
md.write_text(text, encoding="utf-8")
