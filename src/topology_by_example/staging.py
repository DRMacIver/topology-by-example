"""Preparing a new space outside ``content/``: scaffold, check, promote (``tools/new_space.py``).

A space is prepared in ``staging/spaces/<id>/``, laid out exactly like ``content/spaces/<id>/``
(``index.md``, one file per asserted value, ``results/``). The content loader never reads
``staging/``, so the shared ``content check`` (and every other agent's) passes while spaces are
half-written, and a parcel can commit its progress at any point. Three steps:

    uv run tools/new_space.py <id> --name "…" [--pibase S…] [--book N] [--lean-type "…"]
        writes staging/spaces/<id>/index.md (cross-ids, construction, a description to write) and a
        Lean stub lean/TopologyByExample/Wip/<Name>.lean (text only: nothing builds it)
    uv run tools/new_space.py <id> --check
        runs the full content check on a copy of content/ with the staged space added (with the
        staged spaces it is built from, recursively, whose problems are listed as not about it, and
        the staged general theory of staging/theory/<parcel>/{properties,theorems,operators}/*.md and
        conditions.yaml additions, likewise)
    uv run tools/new_space.py <id> --promote
        refuses while a space it is built from is still staged (promote that first); otherwise
        moves the space into content/spaces/<id>/ (``git mv``) once the check passes apart from the
        source differences still to pin, every main cell is settled (or open with a problem) and the
        description is written; then prints the integrator's remaining steps

Families. ``--family F --hypothesis a,b --witness "X=ℕ"`` scaffolds a *member* of the family ``F``
(in content/ or staged); ``--new-family`` scaffolds a new family in ``staging/families/<id>/``
(parameters, conditions and Lean binders to fill in), which ``--check`` and ``--promote`` of its
first member carry into ``content/families/`` with it (a family never joins the content without a
member).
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
from .content import (
    CONTENT_DIR,
    FAMILIES_DIR,
    ID_RE,
    PIBASE_S_RE,
    STAGING_DIR,
    load_content,
    load_staged_spaces,
    parse_expr,
    split_front_matter,
    staging_families_dir,
)

#: Marks text the scaffold leaves to be written; promotion refuses while any staged file has it.
PLACEHOLDER = "TODO-NEW-SPACE"
WIP_DIR = REPO_ROOT / "lean" / "TopologyByExample" / "Wip"


def lean_name(sid: str) -> str:
    """``michael-line`` -> ``MichaelLine`` (the Wip module's name)."""
    return "".join(w[:1].upper() + w[1:] for w in sid.split("-"))


def _yaml_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def index_text(sid: str, name: str, pibase: str | None, book: list[int], lean_type: str | None,
               construction: str | None, family: str | None = None, hypothesis: list[str] | None = None,
               witness: dict[str, str] | None = None, example: str | None = None) -> str:
    """The scaffold's ``index.md``: front matter with the cross-ids (from which the site derives the
    references: "Example N", the π-Base page), the construction and the Lean type, and a body to
    write. For a member of a family (``family``): the hypothesis and the witness instead of a Lean
    type (the member's type is the family's space at the witness)."""
    lines = ["---", f"name: {_yaml_str(name)}", "aliases: []"]
    if family is not None:
        if construction:
            raise ValueError("a member of a family is a base space (no --construction)")
        lines += [f"family: {family}", f"hypothesis: [{', '.join(hypothesis or [])}]",
                  "witness: {" + ", ".join(f"{k}: {_yaml_str(v)}" for k, v in (witness or {}).items()) + "}",
                  f"example: {_yaml_str(example or PLACEHOLDER + ': the witness in words, e.g. the natural numbers')}",
                  "# witness_proofs: {<condition>: <Lean term>}   (where instance search cannot prove one)",
                  "# hypothesis_phrase: \"$X$ is countably infinite\"   (optional: the hypothesis in words)",
                  "# example_name: \"the discrete space $\\\\mathbb{N}$\"   (optional: the example's name, as an "
                  "argument of a construction)",
                  "# order: 1   (optional: its position among the family's members, smaller parameters first)"]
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
    if family is not None:
        lines.append("# Every value the row needs should come from a family value whose `when` the hypothesis")
        lines.append("# implies; a value file here is proved for the witness only (marked so on the site).")
    else:
        lines.append("# Side conditions the theorems need, once proved, e.g.")
        lines.append("#   conditions:\n#     - {condition: nonempty, status: lean, lean: instance}")
    if family is not None:
        lines += ["lean:", f"  module: TopologyByExample.Wip.{lean_name(sid)}"]
    elif lean_type:
        lines += ["lean:", f"  type: {_yaml_str(lean_type)}", f"  module: TopologyByExample.Wip.{lean_name(sid)}"]
    else:
        lines.append("lean: null")
    lines.append("# forms: {subject: the ...}   (required if another space is built from this one)")
    if family is not None:
        lines += ["---", "## Definition", "",
                  f"<!-- {PLACEHOLDER}: say which spaces of the family this row stands for (its hypothesis), "
                  "and the example it is checked at; then what is specific to them, in our own words. -->", ""]
    else:
        lines += ["---", "## Definition", "",
                  f"<!-- {PLACEHOLDER}: write a self-contained definition and a short description, "
                  "in our own words. -->", ""]
    return "\n".join(lines)


def family_index_text(fid: str, name: str, parameters: str) -> str:
    """The scaffold of a new family's ``index.md`` (``staging/families/<id>/``)."""
    lines = ["---", f"name: {_yaml_str(name)}", "aliases: []", f"parameters: {_yaml_str(parameters)}",
             "# The conditions on the parameters that the members' rows need, e.g.",
             "#   - {id: infinite, statement: \"$X$ is infinite\", lean: Infinite X}",
             "#   - {id: uncountable, statement: \"$X$ is uncountable\", lean: Uncountable X, implies: [infinite]}",
             "conditions: []",
             "# The parameters as Lean binders and the space in them; module: where the family's theory is",
             "lean:",
             f"  binders: {_yaml_str('(X : Type u) ' + PLACEHOLDER)}",
             f"  space: {_yaml_str(PLACEHOLDER)}",
             f"  module: TopologyByExample.Wip.{lean_name(fid)}",
             "references: []",
             "forms:",
             f"  subject: {_yaml_str(PLACEHOLDER)}",
             "---", "## Definition", "",
             f"<!-- {PLACEHOLDER}: the definition, then a description of the family as a whole (what all its "
             "spaces share, and how the parameters decide the rest), in our own words. Family values go in "
             "values/<slug>.md and results in results/<slug>.md (content/README.md, \"Families of spaces\"). -->",
             ""]
    return "\n".join(lines)


def scaffold_family(fid: str, name: str, parameters: str, *, content: Path = CONTENT_DIR,
                    staging: Path = STAGING_DIR, wip: Path | None = WIP_DIR) -> list[Path]:
    """Write a new family in ``staging/families/<id>/`` (and a Lean stub for its theory)."""
    if not ID_RE.match(fid):
        raise ValueError(f"{fid!r} is not a kebab-case id")
    d = staging_families_dir(staging) / fid
    if (Path(content) / FAMILIES_DIR / fid).exists() or d.exists():
        raise ValueError(f"the family {fid} exists already (in content/families or the staging directory)")
    (d / "values").mkdir(parents=True)
    out = [d / "index.md"]
    out[0].write_text(family_index_text(fid, name, parameters), encoding="utf-8")
    if wip is not None:
        f = Path(wip) / f"{lean_name(fid)}.lean"
        if not f.exists():
            f.parent.mkdir(parents=True, exist_ok=True)
            f.write_text(lean_stub(fid, name, None, family=True), encoding="utf-8")
            out.append(f)
    return out


def family_of_staged(sid: str, staging: Path = STAGING_DIR) -> str | None:
    """The family a staged space names (``family:``), if any."""
    index = Path(staging) / sid / "index.md"
    if not index.is_file():
        return None
    meta, _ = split_front_matter(index.read_text(encoding="utf-8"))
    fam = meta.get("family") if isinstance(meta, dict) else None
    return fam if isinstance(fam, str) else None


def staged_family(sid: str, staging: Path = STAGING_DIR, content: Path = CONTENT_DIR) -> Path | None:
    """The staged directory of the family a staged member names, when the family is not yet in
    ``content/``."""
    fam = family_of_staged(sid, staging)
    if fam is None or (Path(content) / FAMILIES_DIR / fam).exists():
        return None
    d = staging_families_dir(staging) / fam
    return d if d.is_dir() else None


def construction_args(sid: str, staging: Path = STAGING_DIR) -> list[str]:
    """The spaces a staged space's ``construction.args`` name (empty for a base space or one that
    does not parse: the check reports that)."""
    index = Path(staging) / sid / "index.md"
    if not index.is_file():
        return []
    try:
        meta, _ = split_front_matter(index.read_text(encoding="utf-8"))
    except Exception:  # noqa: BLE001 - malformed front matter: the check reports it
        return []
    cons = meta.get("construction") if isinstance(meta, dict) else None
    args = cons.get("args") if isinstance(cons, dict) else None
    return [a for a in args if isinstance(a, str)] if isinstance(args, list) else []


def staged_arguments(sid: str, staging: Path = STAGING_DIR, content: Path = CONTENT_DIR) -> list[str]:
    """The staged spaces a staged space is built from, recursively (an argument may itself be a
    staged construction), each before the spaces built from it; arguments already in ``content/``
    are not listed."""
    out: list[str] = []
    seen = {sid}

    def visit(x: str) -> None:
        for a in construction_args(x, staging):
            if a in seen or (Path(content) / "spaces" / a).exists() or not (Path(staging) / a / "index.md").is_file():
                continue
            seen.add(a)
            visit(a)
            out.append(a)

    visit(sid)
    return out


#: The kinds of record a theory parcel stages (``staging/theory/<parcel>/<kind>/<id>.md``).
THEORY_KINDS = ("properties", "theorems", "operators")


def staging_theory_dir(staging: Path = STAGING_DIR) -> Path:
    """Where general theory is prepared: ``staging/theory/<parcel>/``, beside the staged spaces, with
    ``properties/<id>.md``, ``theorems/<id>.md`` and ``operators/<id>.md`` laid out as in ``content/``,
    and optionally a
    ``conditions.yaml`` holding only the entries to add to ``content/conditions.yaml``."""
    return Path(staging).parent / "theory"


@dataclass
class StagedTheory:
    """The staged theory records, every parcel together."""

    records: dict[str, Path] = field(default_factory=dict)  # "theorems/<id>.md" -> the staged file
    conditions: list[Path] = field(default_factory=list)  # parcels' conditions.yaml files
    problems: list[str] = field(default_factory=list)
    parcels: list[str] = field(default_factory=list)

    @property
    def theorems(self) -> set[str]:
        return {Path(r).stem for r in self.records if r.startswith("theorems/")}

    @property
    def operators(self) -> set[str]:
        return {Path(r).stem for r in self.records if r.startswith("operators/")}

    def label(self, rel: str) -> str:
        """The staged file's path from the repository root (for messages)."""
        f = self.records[rel]
        try:
            return str(f.relative_to(REPO_ROOT))
        except ValueError:
            return str(f)


def staged_theory(staging: Path = STAGING_DIR, content: Path = CONTENT_DIR) -> StagedTheory:
    """Every record under ``staging/theory/*/`` (a record whose id is already in ``content/``, or
    staged twice, is a problem and left out)."""
    out = StagedTheory()
    d = staging_theory_dir(staging)
    if not d.is_dir():
        return out
    for parcel in sorted(p for p in d.iterdir() if p.is_dir() and not p.name.startswith(".")):
        out.parcels.append(parcel.name)
        for x in sorted(parcel.iterdir()):
            if x.name.startswith(".") or (x.is_dir() and x.name in THEORY_KINDS) or x.name == "conditions.yaml":
                continue
            out.problems.append(f"staging/theory/{parcel.name}/{x.name}: not read (a parcel holds "
                                f"{', '.join(k + '/' for k in THEORY_KINDS)} and conditions.yaml)")
        for kind in THEORY_KINDS:
            kd = parcel / kind
            if not kd.is_dir():
                continue
            for f in sorted(kd.glob("*.md")):
                rel = f"{kind}/{f.name}"
                here = f"staging/theory/{parcel.name}/{rel}"
                if (Path(content) / rel).exists():
                    out.problems.append(f"{here}: {rel} is in content/ already (left out; delete the staged copy "
                                        "once it is promoted)")
                elif rel in out.records:
                    out.problems.append(f"{here}: also staged as {out.label(rel)} (left out)")
                else:
                    out.records[rel] = f
        cf = parcel / "conditions.yaml"
        if cf.is_file():
            out.conditions.append(cf)
    return out


def add_staged_theory(root: Path, theory: StagedTheory) -> list[str]:
    """Copy the staged theory into the content directory ``root`` (a temporary copy); returns the
    problems met (a ``conditions.yaml`` that is not a YAML list is left out)."""
    import yaml

    problems = []
    for rel, f in theory.records.items():
        dest = Path(root) / rel
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(f, dest)
    for cf in theory.conditions:
        text = cf.read_text(encoding="utf-8")
        try:
            data = yaml.safe_load(text)
        except yaml.YAMLError as exc:
            problems.append(f"{cf.parent.name}/conditions.yaml (staged): not valid YAML: {exc}")
            continue
        if not data:
            continue
        if not isinstance(data, list):
            problems.append(f"{cf.parent.name}/conditions.yaml (staged): must be a list of the entries to add")
            continue
        target = Path(root) / "conditions.yaml"
        old = target.read_text(encoding="utf-8") if target.is_file() else ""
        if old and not old.endswith("\n"):
            old += "\n"
        target.write_text(old + text, encoding="utf-8")
    return problems


def staged_theorems_used(c, sid: str, staged: set[str]) -> list[str]:
    """The staged theorems the derivations of ``sid``'s main cells use (following their premises,
    through the rows of the spaces it is built from too)."""
    from .content import space_row

    used: set[str] = set()
    seen: set[tuple[str, str]] = set()
    rows: dict = {}

    def visit(s: str, p: str) -> None:
        if (s, p) in seen or s not in c.spaces:
            return
        seen.add((s, p))
        if s not in rows:
            try:
                rows[s] = space_row(c, s)
            except ValueError:
                rows[s] = None
        d = rows[s].derivations.get(p) if rows[s] is not None else None
        if d is None:
            return
        if d.theorem in staged:
            used.add(d.theorem)
        for subj, prop, _ in d.premises:
            visit(subj, prop)

    for p in c.main_properties:
        visit(sid, p)
    return sorted(used)


def staged_operators_used(c, sid: str, staged: set[str]) -> list[str]:
    """The staged operators ``sid`` is constructed with, directly or through the (staged) spaces it
    is built from."""
    used: set[str] = set()
    seen: set[str] = set()

    def visit(s: str) -> None:
        if s in seen or s not in c.spaces:
            return
        seen.add(s)
        sp = c.spaces[s]
        if sp.operator in staged:
            used.add(sp.operator)
        for a in sp.args:
            visit(a)

    visit(sid)
    return sorted(used)


def lean_stub(sid: str, name: str, lean_type: str | None, family: bool = False) -> str:
    n = lean_name(sid)
    plain = re.sub(r"\$([^$]*)\$", r"`\1`", name)
    typ = f"`{lean_type}`" if lean_type else "(its type is still to be chosen)"
    what = (f"the family's theory, quantified over its parameters: what `content/families/{sid}/` (staged as\n"
            f"`staging/families/{sid}/`) names") if family else (
        f"the space {typ}, its instances, and the values and results that\n"
        f"`content/spaces/{sid}/` (staged as `staging/spaces/{sid}/`) names")
    return f"""/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Basic

/-!
# {plain}

{PLACEHOLDER}: {what}. Start from the worklist
`uv run python -m topology_by_example.remaining {sid}`. At integration this file moves out of `Wip/`
(see docs/agents/lean.md, "`Wip/`, the holding directory").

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
             lean_type: str | None = None, construction: str | None = None, *, family: str | None = None,
             hypothesis: list[str] | None = None, witness: dict[str, str] | None = None,
             example: str | None = None, content: Path = CONTENT_DIR, staging: Path = STAGING_DIR, wip: Path | None = WIP_DIR) -> list[Path]:
    """Write the staged space (and the Lean stub unless ``wip`` is None); returns the files written.
    Refuses an id that is not a fresh kebab-case id."""
    if not ID_RE.match(sid):
        raise ValueError(f"{sid!r} is not a kebab-case id")
    if (Path(content) / "spaces" / sid).exists() or (Path(staging) / sid).exists():
        raise ValueError(f"{sid} exists already (in content/spaces or the staging directory)")
    if pibase is not None and not PIBASE_S_RE.match(pibase):
        raise ValueError(f"{pibase!r} is not a π-Base space id (S000000)")
    if family is not None:
        fdir = Path(content) / FAMILIES_DIR / family
        if not fdir.exists():
            fdir = staging_families_dir(staging) / family
        if not (fdir / "index.md").is_file():
            raise ValueError(f"no family {family} (in content/families or staged; --new-family scaffolds one)")
        meta, _ = split_front_matter((fdir / "index.md").read_text(encoding="utf-8"))
        known = {x.get("id") for x in (meta.get("conditions") or []) if isinstance(x, dict)}
        bad = [h for h in hypothesis or [] if h not in known]
        if bad:
            raise ValueError(f"not a condition of the family {family}: {', '.join(bad)} "
                             f"(its conditions: {', '.join(sorted(k for k in known if k)) or 'none'})")
        if lean_type:
            raise ValueError("a member's Lean type is the family's space at its witness: give --witness, not --lean-type")
    d = Path(staging) / sid
    d.mkdir(parents=True)
    out = [d / "index.md"]
    out[0].write_text(index_text(sid, name, pibase, list(book or []), lean_type, construction,
                                 family, hypothesis, witness, example), encoding="utf-8")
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
    #: staged theorems (staging/theory/) the space's derived row uses: it needs them in content/
    staged_theorems: list[str] = field(default_factory=list)
    #: staged operators (staging/theory/) its construction uses: they must reach content/ first
    staged_operators: list[str] = field(default_factory=list)

    @property
    def promotable(self) -> bool:
        return not (self.blocking or self.open_cells or self.placeholders)


def check(sid: str, *, content: Path = CONTENT_DIR, staging: Path = STAGING_DIR, with_sources: bool = True) -> CheckResult:
    """The full content check on a copy of the content with the staged space added."""
    from .content import WIP_MODULE_PROBLEM, grid, grid_problems, load_references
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
        fam = staged_family(sid, staging, content)
        if fam is not None:
            shutil.copytree(fam, root / FAMILIES_DIR / fam.name)
            for f in sorted(fam.rglob("*.md")):
                if PLACEHOLDER in f.read_text(encoding="utf-8"):
                    res.placeholders.append(f"family {fam.name}: {f.relative_to(fam)}")
        # the staged spaces it is built from (recursively), with their staged families: their own
        # problems are reported under `elsewhere`
        deps = staged_arguments(sid, staging, content)
        for a in deps:
            shutil.copytree(Path(staging) / a, root / "spaces" / a)
            afam = staged_family(a, staging, content)
            if afam is not None and not (root / FAMILIES_DIR / afam.name).exists():
                shutil.copytree(afam, root / FAMILIES_DIR / afam.name)
        if deps:
            res.info.append(f"{sid} is built from staged space(s) {', '.join(deps)}: checked together "
                            "(their problems are listed as not about this space; promote them first)")
        # the staged general theory (staging/theory/*/): its problems are not about this space
        theory = staged_theory(staging, content)
        res.elsewhere += theory.problems + add_staged_theory(root, theory)
        if theory.records or theory.conditions:
            res.info.append(f"staged theory added from staging/theory/ ({', '.join(theory.parcels)}): "
                            f"{len(theory.records)} record(s)"
                            + (f" and {len(theory.conditions)} conditions.yaml addition(s)" if theory.conditions else "")
                            + " (their problems are listed as not about this space)")
        c = load_content(root)
        refs = load_references() if with_sources else None
        problems, info = run_check(c, refs, with_sources)
        res.info = res.info + info
        ids = [sid] + ([fam.name] if fam is not None else [])
        mine = re.compile("|".join(rf"((spaces|{FAMILIES_DIR})/{re.escape(x)}\b|\b{re.escape(x)}\b)" for x in ids))
        dep_paths = tuple(f"spaces/{a}/" for a in deps) + tuple(
            f"{FAMILIES_DIR}/{f.name}/" for a in deps if (f := staged_family(a, staging, content)) is not None
            and f != fam)
        theory_rels = tuple(theory.records)
        for x in problems:
            if x.startswith(dep_paths):
                res.elsewhere.append(x)
            elif theory_rels and x.startswith(theory_rels):
                rel = next(r for r in theory_rels if x.startswith(r))
                res.elsewhere.append(theory.label(rel) + x[len(rel):])
            elif x.startswith("unpinned difference") and mine.search(x):
                res.to_pin.append(x)
            elif WIP_MODULE_PROBLEM in x and mine.search(x):
                # expected while staged: the integrator moves the Lean file and renames the module
                res.info.append(f"at integration, name the module's final place: {x}")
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
            if theory.records:
                res.staged_theorems = staged_theorems_used(c, sid, theory.theorems)
                res.staged_operators = staged_operators_used(c, sid, theory.operators)
    return res


def promote(sid: str, *, staging: Path = STAGING_DIR, content: Path = CONTENT_DIR, use_git: bool = True) -> Path:
    """Move the staged space into ``content/spaces/<id>/`` (with ``git mv`` when it is tracked), and
    the staged family it is a member of, if that is not yet in ``content/``."""
    src = Path(staging) / sid
    dest = Path(content) / "spaces" / sid
    if dest.exists():
        raise ValueError(f"{dest} exists already")
    pending = staged_arguments(sid, staging, content)
    if pending:
        raise ValueError(f"{sid} is built from staged space(s) {', '.join(pending)}: promote "
                         f"{pending[0]} first (content/ would otherwise name a space it lacks)")
    fam = staged_family(sid, staging, content)
    if fam is not None:
        _move(fam, Path(content) / FAMILIES_DIR / fam.name, use_git)
    _move(src, dest, use_git)
    return dest


def _move(src: Path, dest: Path, use_git: bool) -> None:
    tracked = False
    if use_git:
        r = subprocess.run(["git", "ls-files", "--error-unmatch", str(src)], cwd=REPO_ROOT, capture_output=True)
        tracked = r.returncode == 0
    if tracked:
        subprocess.run(["git", "mv", str(src), str(dest)], cwd=REPO_ROOT, check=True)
    else:
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.move(str(src), str(dest))


NEXT_STEPS = """\
Integrator's steps (serial; see content/README.md, "Adding a space"):
  1. move lean/TopologyByExample/Wip/{name}.lean to its final place (git mv), rename its module, update
     the space's `lean.module`, add it to lean/TopologyByExample.lean and lean/README.md
  2. uv run tools/gen_content_check.py && (cd lean && lake build)
  3. pin the space's source differences in data/crosswalks/content--sources/differences.yaml (with notes)
  4. uv run python -m topology_by_example.content check"""


def _book_numbers(text: str) -> list[int]:
    """``--book``'s value: example numbers, comma-separated; empty for none."""
    try:
        return [int(x) for x in text.split(",") if x.strip()]
    except ValueError:
        raise argparse.ArgumentTypeError(f"not a book example number (or comma-separated numbers): {text!r}") from None


def _autofill_book_notice(src, pibase: str, numbers: list[int]) -> str:
    """What the scaffold filled in as book examples for ``pibase``, and why, for the user to check."""
    lines = [f"NOTE: book example(s) {', '.join(map(str, numbers))} filled in from {pibase} "
             "(cross_ids.steen-seebach in index.md):"]
    pb = src.pibase
    recorded = pb.spaces[pibase].counterexamples_id if pb is not None and pibase in pb.spaces else None
    for n in numbers:
        why = []
        if tuple(src.book_to_pibase.get(n, ())) == (pibase,):
            why.append("the book--π-Base crosswalk maps it to this π-Base space alone")
        if recorded == n:
            why.append("π-Base records it as this space's counterexamples_id (upstream ids can be wrong)")
            mapped = tuple(src.book_to_pibase.get(n, ()))
            if mapped != (pibase,):
                why.append("the crosswalk does NOT map it here (it maps it to "
                           f"{', '.join(mapped) or 'no π-Base space'}): likely wrong")
        name = src.book_names.get(n)
        lines.append(f"  example {n}{f' ({name})' if name else ''}: {'; '.join(why) or 'mapped'}")
    lines.append("  Check each is the same space as defined (not merely homeomorphic by a deep theorem); "
                 "to override, give --book N (or --book '' for none).")
    return "\n".join(lines)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="tools/new_space.py", description=__doc__.splitlines()[0])
    ap.add_argument("id", help="the new space's id (kebab-case)")
    ap.add_argument("--name", help="display name (default: π-Base's or the book's)")
    ap.add_argument("--pibase", help="π-Base space id, S000000")
    ap.add_argument("--book", type=_book_numbers, action="append", default=None,
                    help="book example number(s) (repeatable, or comma-separated); given explicitly, even as "
                         "--book '' (none), it overrides the numbers filled in from --pibase")
    ap.add_argument("--lean-type", help="the Lean type with its topology instance")
    ap.add_argument("--construction", help="for a constructed space: 'operator(arg1, arg2)' over spaces we have")
    ap.add_argument("--family", help="scaffold a member of this family (in content/ or staged)")
    ap.add_argument("--hypothesis", default="", help="a member's hypothesis: the family's condition ids, comma-separated")
    ap.add_argument("--witness", action="append", default=[], metavar="PARAM=TERM",
                    help="a member's witness for a parameter, a Lean term (repeatable), e.g. 'X=ℕ'")
    ap.add_argument("--example", help="a member's example in words (the witness), e.g. 'the natural numbers'")
    ap.add_argument("--new-family", action="store_true",
                    help="scaffold a new family (staging/families/<id>/) instead of a space")
    ap.add_argument("--parameters", default="a set $X$", help="a new family's parameters in words")
    g = ap.add_mutually_exclusive_group()
    g.add_argument("--check", action="store_true", help="check the staged space (content check on a copy)")
    g.add_argument("--promote", action="store_true", help="move the staged space into content/")
    ap.add_argument("--no-sources", action="store_true", help=argparse.SUPPRESS)
    ap.add_argument("--content", type=Path, default=CONTENT_DIR, help=argparse.SUPPRESS)
    ap.add_argument("--staging", type=Path, default=STAGING_DIR, help=argparse.SUPPRESS)
    ap.add_argument("--wip", type=Path, default=WIP_DIR, help=argparse.SUPPRESS)
    args = ap.parse_args(argv)
    book_given = args.book is not None
    args.book = [n for ns in args.book or [] for n in ns]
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
        if res.staged_theorems:
            print(f"WARNING: the row of {args.id} uses staged theorem(s) {', '.join(res.staged_theorems)} "
                  "(staging/theory/): in content/ its cells need them promoted too (the integrator's job)")
        if res.staged_operators:
            print(f"WARNING: {args.id} is constructed with staged operator(s) {', '.join(res.staged_operators)} "
                  "(staging/theory/): promote the operator(s) into content/operators/ first, with their "
                  "transfer theorems (the integrator's job)")
        if not res.promotable:
            print(f"{args.id}: not ready to promote" if args.promote else f"{args.id}: in progress")
            return 1 if args.promote else 0
        if args.check:
            print(f"{args.id}: ready to promote")
            return 0
        try:
            dest = promote(args.id, staging=args.staging, content=args.content)
        except ValueError as exc:
            print(f"REFUSED: {exc}")
            print(f"{args.id}: not promoted")
            return 1
        print(f"promoted to {dest}")
        print(NEXT_STEPS.format(name=lean_name(args.id)))
        return 0
    if args.new_family:
        if not args.name:
            ap.error("give --name for a new family")
        try:
            files = scaffold_family(args.id, args.name, args.parameters, content=args.content,
                                    staging=args.staging, wip=args.wip)
        except ValueError as exc:
            ap.error(str(exc))
        for f in files:
            print(f"wrote {f}")
        print(f"next: fill in its conditions and Lean, then scaffold a member: "
              f"uv run tools/new_space.py <member-id> --family {args.id} --hypothesis … --witness X=…")
        return 0
    witness = {}
    for w in args.witness:
        k, sep, v = w.partition("=")
        if not sep or not k.strip() or not v.strip():
            ap.error(f"--witness takes PARAM=TERM, not {w!r}")
        witness[k.strip()] = v.strip()
    if (witness or args.hypothesis) and not args.family:
        ap.error("--hypothesis and --witness are for a member of a family (give --family)")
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
        if args.pibase and not book_given:
            args.book = list(book_numbers_for(src, args.pibase))
            if args.book:
                print(_autofill_book_notice(src, args.pibase, args.book))
        elif args.book and not args.pibase:
            mapped = tuple(src.book_to_pibase.get(args.book[0], ()))
            if len(mapped) == 1:
                args.pibase = mapped[0]
                print(f"NOTE: π-Base id {args.pibase} filled in from book example {args.book[0]} through the "
                      "book--π-Base crosswalk (data/crosswalks/steen-seebach--pi-base/spaces.yaml); check that "
                      "it is the same space, or give --pibase explicitly")
    if args.pibase:
        def pbs(sp) -> tuple:
            return sp.pibase_ids

        clash = [s for s, sp in c.spaces.items() if args.pibase in pbs(sp)]
        load_staged = load_staged_spaces(c, staging=args.staging)
        clash += [s for s in load_staged if args.pibase in pbs(c.spaces[s])]
        if clash:
            ap.error(f"{args.pibase} is already covered by {', '.join(clash)} (listed among its π-Base ids)")
    try:
        files = scaffold(args.id, name, args.pibase, args.book, args.lean_type, args.construction,
                         family=args.family, hypothesis=[h.strip() for h in args.hypothesis.split(",") if h.strip()],
                         witness=witness, example=args.example, content=args.content, staging=args.staging, wip=args.wip)
    except ValueError as exc:
        ap.error(str(exc))
    for f in files:
        print(f"wrote {f}")
    print(f"next: uv run python -m topology_by_example.remaining {args.id}   (the worklist)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
