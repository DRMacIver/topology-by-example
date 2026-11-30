"""Preparing a new space outside ``content/``: scaffold, check, promote (``tools/new_space.py``).

A space is prepared in ``staging/spaces/<id>/``, laid out exactly like ``content/spaces/<id>/``
(``index.md``, one file per asserted value, ``results/``). The content loader never reads
``staging/``, so the shared ``content check`` (and every other agent's) passes while spaces are
half-written, and a parcel can commit its progress at any point. Three steps:

    uv run tools/new_space.py <id> --name "…" [--pibase S…] [--book N] [--lean-type "…"]
        writes staging/spaces/<id>/index.md (cross-ids, construction, a description to write) and a
        Lean stub lean/TopologyByExample/Wip/<Name>.lean (text only: nothing builds it)
    uv run tools/new_space.py <id> --check
        runs the full content check on a copy of content/ with the staged space added, and the
        "what remains" report (`python -m topology_by_example.remaining <id>`) on it
    uv run tools/new_space.py <id> --promote
        moves the space into content/spaces/<id>/ (``git mv``) once the check passes apart from the
        source differences still to pin, every main cell is settled (or open with a problem) and the
        description is written; then prints the integrator's remaining steps
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

from . import REPO_ROOT
from .content import CONTENT_DIR, ID_RE, PIBASE_S_RE, STAGING_DIR, load_content, load_staged_spaces, parse_expr

#: Marks text the scaffold leaves to be written; promotion refuses while any staged file has it.
PLACEHOLDER = "TODO-NEW-SPACE"
WIP_DIR = REPO_ROOT / "lean" / "TopologyByExample" / "Wip"


def lean_name(sid: str) -> str:
    """``michael-line`` -> ``MichaelLine`` (the Wip module's name)."""
    return "".join(w[:1].upper() + w[1:] for w in sid.split("-"))


def _yaml_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def index_text(sid: str, name: str, pibase: str | None, book: list[int], lean_type: str | None,
               construction: str | None) -> str:
    """The scaffold's ``index.md``: front matter with the cross-ids (from which the site derives the
    references: "Example N", the π-Base page), the construction and the Lean type, and a body to
    write."""
    lines = ["---", f"name: {_yaml_str(name)}", "aliases: []"]
    xids = []
    if book:
        xids.append(f"  steen-seebach: [{', '.join(str(n) for n in book)}]")
    if pibase:
        xids.append(f"  pi-base: {pibase}")
    if xids:
        lines += ["cross_ids:"] + xids
    if construction:
        e = parse_expr(construction)
        if isinstance(e, str):
            raise ValueError("--construction must be an operator applied to spaces, e.g. 'product(a, b)'")
        args = ", ".join(a if isinstance(a, str) else "?" for a in e[1])
        lines += ["construction:", f"  operator: {e[0]}", f"  args: [{args}]"]
    else:
        lines.append("construction: base")
    lines.append("# Side conditions the theorems need, once proved, e.g.")
    lines.append("#   conditions:\n#     - {condition: nonempty, status: lean, lean: instance}")
    if lean_type:
        lines += ["lean:", f"  type: {lean_type}", f"  module: TopologyByExample.Wip.{lean_name(sid)}"]
    else:
        lines.append("lean: null")
    lines.append("# forms: {subject: the ...}   (required if another space is built from this one)")
    lines += ["---", "## Definition", "",
              f"<!-- {PLACEHOLDER}: write a self-contained definition and a short description, "
              "in our own words. -->", ""]
    return "\n".join(lines)


def lean_stub(sid: str, name: str, lean_type: str | None) -> str:
    n = lean_name(sid)
    plain = re.sub(r"\$([^$]*)\$", r"`\1`", name)
    typ = f"`{lean_type}`" if lean_type else "(its type is still to be chosen)"
    return f"""/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Basic

/-!
# {plain}

{PLACEHOLDER}: the space {typ}, its instances, and the values and results that
`content/spaces/{sid}/` (staged as `staging/spaces/{sid}/`) names. Start from the worklist
`uv run python -m topology_by_example.remaining {sid}`. At integration this file moves out of `Wip/`
(see CLAUDE.md, "`Wip/`, the holding directory").

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace {n}

end {n}

end TopologyByExample
"""


def scaffold(sid: str, name: str, pibase: str | None = None, book: list[int] | None = None,
             lean_type: str | None = None, construction: str | None = None, *, content: Path = CONTENT_DIR,
             staging: Path = STAGING_DIR, wip: Path | None = WIP_DIR) -> list[Path]:
    """Write the staged space (and the Lean stub unless ``wip`` is None); returns the files written.
    Refuses an id that is not a fresh kebab-case id."""
    if not ID_RE.match(sid):
        raise ValueError(f"{sid!r} is not a kebab-case id")
    if (Path(content) / "spaces" / sid).exists() or (Path(staging) / sid).exists():
        raise ValueError(f"{sid} exists already (in content/spaces or the staging directory)")
    if pibase is not None and not PIBASE_S_RE.match(pibase):
        raise ValueError(f"{pibase!r} is not a π-Base space id (S000000)")
    d = Path(staging) / sid
    d.mkdir(parents=True)
    out = [d / "index.md"]
    out[0].write_text(index_text(sid, name, pibase, list(book or []), lean_type, construction), encoding="utf-8")
    if wip is not None:
        f = Path(wip) / f"{lean_name(sid)}.lean"
        if not f.exists():
            f.parent.mkdir(parents=True, exist_ok=True)
            f.write_text(lean_stub(sid, name, lean_type), encoding="utf-8")
            out.append(f)
    return out


@dataclass
class CheckResult:
    blocking: list[str] = field(default_factory=list)  # problems with the staged space
    to_pin: list[str] = field(default_factory=list)  # its source differences, pinned at integration
    elsewhere: list[str] = field(default_factory=list)  # problems not about it (already in content/)
    open_cells: list[str] = field(default_factory=list)  # main cells neither settled nor recorded open
    placeholders: list[str] = field(default_factory=list)
    info: list[str] = field(default_factory=list)

    @property
    def promotable(self) -> bool:
        return not (self.blocking or self.open_cells or self.placeholders)


def check(sid: str, *, content: Path = CONTENT_DIR, staging: Path = STAGING_DIR, with_sources: bool = True) -> CheckResult:
    """The full content check on a copy of the content with the staged space added."""
    from .content import grid, grid_problems, load_references
    from .slices import run_check

    src = Path(staging) / sid
    if not (src / "index.md").is_file():
        raise ValueError(f"no staged space {sid} ({src})")
    res = CheckResult()
    for f in sorted(src.rglob("*.md")):
        if PLACEHOLDER in f.read_text(encoding="utf-8"):
            res.placeholders.append(str(f.relative_to(src)))
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp) / "content"
        shutil.copytree(content, root)
        shutil.copytree(src, root / "spaces" / sid)
        c = load_content(root)
        refs = load_references() if with_sources else None
        problems, info = run_check(c, refs, with_sources)
        res.info = info
        mine = re.compile(rf"(spaces/{re.escape(sid)}\b|\b{re.escape(sid)}\b)")
        for x in problems:
            if x.startswith("unpinned difference") and mine.search(x):
                res.to_pin.append(x)
            elif mine.search(x):
                res.blocking.append(x)
            else:
                res.elsewhere.append(x)
        if sid in c.spaces:
            try:
                cells = [x for x in grid(c) if x.space == sid]
            except ValueError as exc:  # e.g. a construction cycle: reported by the check already
                cells = []
                res.blocking.append(str(exc))
            unsettled = grid_problems(cells)
            res.open_cells = [p.split(": ", 1)[1] for p in unsettled]
            # run_check reports them too (once the rest validates); keep them in open_cells only
            res.blocking = [x for x in res.blocking if x not in unsettled]
    return res


def promote(sid: str, *, staging: Path = STAGING_DIR, content: Path = CONTENT_DIR, use_git: bool = True) -> Path:
    """Move the staged space into ``content/spaces/<id>/`` (with ``git mv`` when it is tracked)."""
    src = Path(staging) / sid
    dest = Path(content) / "spaces" / sid
    if dest.exists():
        raise ValueError(f"{dest} exists already")
    tracked = False
    if use_git:
        r = subprocess.run(["git", "ls-files", "--error-unmatch", str(src)], cwd=REPO_ROOT, capture_output=True)
        tracked = r.returncode == 0
    if tracked:
        subprocess.run(["git", "mv", str(src), str(dest)], cwd=REPO_ROOT, check=True)
    else:
        shutil.move(str(src), str(dest))
    return dest


NEXT_STEPS = """\
Integrator's steps (serial; see content/README.md, "Adding a space"):
  1. move lean/TopologyByExample/Wip/{name}.lean to its final place (git mv), rename its module, update
     the space's `lean.module`, add it to lean/TopologyByExample.lean and lean/README.md
  2. uv run tools/gen_content_check.py && (cd lean && lake build)
  3. pin the space's source differences in data/crosswalks/content--sources/differences.yaml (with notes)
  4. uv run python -m topology_by_example.content check"""


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="tools/new_space.py", description=__doc__.splitlines()[0])
    ap.add_argument("id", help="the new space's id (kebab-case)")
    ap.add_argument("--name", help="display name (default: π-Base's or the book's)")
    ap.add_argument("--pibase", help="π-Base space id, S000000")
    ap.add_argument("--book", type=int, action="append", default=[], help="book example number (repeatable)")
    ap.add_argument("--lean-type", help="the Lean type with its topology instance")
    ap.add_argument("--construction", help="for a constructed space: 'operator(arg1, arg2)' over spaces we have")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--check", action="store_true", help="check the staged space (content check on a copy)")
    g.add_argument("--promote", action="store_true", help="move the staged space into content/")
    ap.add_argument("--no-sources", action="store_true", help=argparse.SUPPRESS)
    ap.add_argument("--content", type=Path, default=CONTENT_DIR, help=argparse.SUPPRESS)
    ap.add_argument("--staging", type=Path, default=STAGING_DIR, help=argparse.SUPPRESS)
    ap.add_argument("--wip", type=Path, default=WIP_DIR, help=argparse.SUPPRESS)
    args = ap.parse_args(argv)
    if args.check or args.promote:
        try:
            res = check(args.id, content=args.content, staging=args.staging, with_sources=not args.no_sources)
        except ValueError as exc:
            ap.error(str(exc))
        print("\n".join(res.info))
        for label, xs in (("PROBLEM", res.blocking), ("UNSETTLED", res.open_cells),
                          ("PLACEHOLDER left in", res.placeholders), ("not about this space", res.elsewhere)):
            for x in xs:
                print(f"{label}: {x}")
        if res.to_pin and res.promotable:
            print("source differences to pin at integration (data/crosswalks/content--sources/differences.yaml):")
            print("\n".join(f"  {x}" for x in res.to_pin))
        elif res.to_pin:
            print(f"{len(res.to_pin)} source difference(s) not yet pinned (listed once the space is complete)")
        if not res.promotable:
            print(f"{args.id}: not ready to promote" if args.promote else f"{args.id}: in progress")
            return 1 if args.promote else 0
        if args.check:
            print(f"{args.id}: ready to promote")
            return 0
        dest = promote(args.id, staging=args.staging, content=args.content)
        print(f"promoted to {dest}")
        print(NEXT_STEPS.format(name=lean_name(args.id)))
        return 0
    name = args.name
    if name is None:
        from .frontier import load_sources

        src = load_sources()
        if args.pibase and src.pibase is not None and args.pibase in src.pibase.spaces:
            name = src.pibase.spaces[args.pibase].name
        elif args.book:
            name = src.book_names.get(args.book[0])
        if not name:
            ap.error("give --name")
    c = load_content(args.content)
    if args.pibase or args.book:
        # the other source's id, through the book--π-Base crosswalk
        from .frontier import load_sources
        from .remaining import book_numbers_for

        src = load_sources()
        if args.pibase and not args.book:
            args.book = list(book_numbers_for(src, args.pibase))
        elif args.book and not args.pibase:
            mapped = tuple(src.book_to_pibase.get(args.book[0], ()))
            if len(mapped) == 1:
                args.pibase = mapped[0]
    if args.pibase:
        clash = [s for s, sp in c.spaces.items() if sp.cross_ids.get("pi-base") == args.pibase]
        load_staged = load_staged_spaces(c, staging=args.staging)
        clash += [s for s in load_staged if c.spaces[s].cross_ids.get("pi-base") == args.pibase]
        if clash:
            ap.error(f"{args.pibase} is already the π-Base id of {', '.join(clash)}")
    try:
        files = scaffold(args.id, name, args.pibase, args.book, args.lean_type, args.construction,
                         content=args.content, staging=args.staging, wip=args.wip)
    except ValueError as exc:
        ap.error(str(exc))
    for f in files:
        print(f"wrote {f}")
    print(f"next: uv run python -m topology_by_example.remaining {args.id}   (the worklist)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
