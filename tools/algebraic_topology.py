"""Catalogue algebraic topology across the formal library, questions, content and prose.

Run with uv run tools/algebraic_topology.py [--compiled]. See notes/algebraic-topology/.
Nothing here establishes a mathematical result. In particular, a hit in a proof
does not add the corresponding property to the statement or to a space profile.
"""
from __future__ import annotations

import argparse
import csv
import functools
import hashlib
import itertools
import json
import os
import re
import subprocess
import tomllib
from collections import Counter, defaultdict
from dataclasses import asdict, dataclass, field
from pathlib import Path

from topology_by_example import REPO_ROOT
from topology_by_example.content import (
    load_content,
    prefetch_space_rows,
    space_requirements,
    space_row,
)
from topology_by_example.lean_index import (
    _split_top_level_sig_and_body,
    _strip_comments_preserve_lines,
    parse_lean_file,
)
from topology_by_example.open_problems import load_open_problems_catalogue

# The keys identify families of questions, not disjoint parts of mathematics.
# Keep the boundary with general topology visible. For example, a path
# connectedness assertion on its own is not counted as homotopy theory.
PROPERTIES = {
    "homotopy": (
        "contractible", "weakly-contractible", "locally-contractible",
        "weakly-locally-contractible", "semilocally-contractible",
        "lc", "lc-one", "pointed-contractions", "aspherical", "h-space",
    ),
    "fundamental": (
        "simply-connected", "locally-simply-connected", "weakly-locally-simply-connected",
        "semilocally-simply-connected", "unique-path-class", "finite-fundamental-group",
        "abelian-fundamental-group", "finitely-generated-fundamental-group",
        "torsion-free-fundamental-group",
    ),
    "homology": (
        "acyclic", "rationally-acyclic", "trivial-first-homology",
        "torsion-free-homology", "finitely-generated-homology", "euler-characteristic-zero",
    ),
    "cells": ("cw-complex",),
    "fixed": ("fixed-point-property", "homeomorphism-fixed-point-property"),
    "paths": (
        "path-connected", "locally-path-connected", "open-path-components",
        "totally-path-disconnected", "arc-connected", "locally-arc-connected",
        "injectively-path-connected", "locally-injectively-path-connected",
    ),
    "retracts": ("closed-retracts",),
    "manifolds": (
        "topological-manifold", "topological-manifold-with-boundary",
        "locally-euclidean", "locally-euclidean-half-space", "locally-n-euclidean",
        "locally-n-euclidean-half-space", "locally-one-euclidean",
    ),
}
BY_PROPERTY = {prop: k for k, ps in PROPERTIES.items() for prop in ps}
BOUNDARY = {"fixed", "paths", "retracts", "manifolds", "polyhedra"}

# These also match CamelCase names and constructions with no grid property.
# Avoid `connected`, general covering properties, `group`, the Hurewicz
# selection principle, paths in graphs and bare occurrences of π₁.
PATTERNS = {
    "homotopy": (
        r"homotop|contractib|contractions?\b|contracti(?:on|ng)rel|aspheri|"
        r"weakcontract|admitsHSpace|\bH[- ]space\b|pointedcontract|deformation[- ]?retract|"
        r"whitehead(?:product|theorem|equiv)|homotopy[- ]group|loop[- ]?space|"
        r"\bcofibration|\bfibration|eckmann[- ]?hilton|suspension|wedge[- ]?sum|"
        r"smash[- ]?product|mapping[- ]?(?:cone|cylinder|torus)|unstablepoint|"
        r"homotopically[- ]?unstable|\bshape[- ](?:theor|equiv|dimension|morphism|group)|nullhomoto|"
        r"(?-i:\bLC(?:One|\^|¹|[ _-]one\b|\$))|CWPower|CWHopf|"
        r"pseudo[-_ ]?(?:deform|unstab)|deformation_retract|"
        r"loop[-_ ]?(?:class|space|group)|weak[- ]?equivalence|"
        r"(?-i:(?:π[₂₃₄₅₆₇₈₉ₙ]|(?:\\pi|π)_\{?[2-9n]\}?)\s*\((?!\w+\s*:=)[A-Z])"
    ),
    "fundamental": (
        r"fundamental[-_ ]?group|simply[-_ ]?connected|simpleconnected|unique[-_ ]?path[-_ ]?class|"
        r"van[-_ ]?kampen|path[-_ ]?homotop|fundamentalgroupoid|"
        r"(?:abelian|finite|torsionfree|fg)fundamental|pi1(?:map|equiv|mul|group|iso)|"
        r"π₁(?:\([A-Z]|[-_ ]?(?:inj|surj|iso|map|triv))|(?:\\pi|π)_\{?1\}?\s*\(|"
        r"piOne(?:Inj|Of|Map|Equiv)|small[-_ ]?loops?|semilocal(?:ly)?simple|"
        r"localhomotopy\.(?:weaklocal|local|semi)simple"
    ),
    "covering": (
        r"(?<!compact[-_ ])(?<!compact)(?<!sequence[-_ ])(?<!sequence)"
        r"covering[-_ ]?(?:map|space|projection|action|homotop|isomorphism)|"
        r"universal[-_ ]?cover|deck[-_ ]?(?:group|transformation|mul)|"
        r"evenly[-_ ]?covered|path[-_ ]?lift|lift[-_ ]?path|monodromy|"
        r"fiber[-_ ]?bundle|fibre[-_ ]?bundle|covertransfer|smallcover"
    ),
    "homology": (
        r"(?<!co)homolog|acyclic|betti|euler[-_ ]?(?:characteristic|char|zero)|"
        r"haseuler|mayer[-_ ]?vietoris|k[üu]nneth|singular[-_ ]?(?:chain|complex|simplex|simplices)|"
        r"(?<!anti)chain[-_ ]?(?:complex|homotopy|equiv|map)|simplicial[-_ ]?(?:set|map)|"
        r"eilenberg[-_ ]?zilber|alexander[-_ ]?whitney|\bexcision\b|"
        r"hurewicz[-_ ]?(?:map|hom|iso)|algebraic[-_ ]?topology|concretehsucc|"
        r"CWHopf|CWPower|singular[-_ ]?(?:boundary|subdivision)|chain[-_ ]?contraction|"
        r"(?-i:\bH(?:[₀₁₂₃₄₅₆₇₈₉ₙ]|_\{?[0-9nk]\}?)(?:\(|\s+\([A-Z]))"
    ),
    "cohomology": (
        r"cohomolog|cochain|cup[-_ ]?(?:product|power|square)|cap[-_ ]?product|"
        r"poincar[eé][- ]?duality|alexander[- ]?duality|steenrod|fundamental[- ]?class|"
        r"CWPower\.(?:Cup|Co\b|Shuffle|square)|CWHopf\.cap|"
        r"(?-i:\bH(?:[⁰¹²³⁴⁵⁶⁷⁸⁹ⁿ]|\^\{?[0-9nk]\}?)\s*\()|"
        r"(?-i:\b(?:cup|cap)(?:Prod|One|Square|Power|Class))"
    ),
    "cells": (
        r"cw[-_ ]?(?:complex|subcomplex|homotop|obstruction|manifold|wedge|sphere|compact)|"
        r"(?-i:\bCW\b)|cellular[- ]?(?:chain|homolog|approximation|map)|"
        r"cell[- ]?attachment|attaching[- ]?map|characteristic[- ]?map|"
        r"CWHopf|CWPower|cellular[- ]?(?:boundary|structure|skeleton)"
    ),
    "polyhedra": r"simplicial[-_ ]?complex|polyhedr|geometric[-_ ]?reali[sz]ation",
    "lefschetz": r"lefschetz|nielsen[- ]?(?:number|fixed)",
    "fixed": (
        r"fixed[-_ ]?point(?:[-_ ]?(?:property|free|theorem|set|index)|s?\b)|"
        r"\b[Hh]?[Ff][Pp][Pp]\b|brouwer[- ]?(?:fixed|map)|schauder[- ]?conjecture"
    ),
    "paths": (
        r"path[-_ ]?(?:pre|dis)?connected|pathwise[-_ ]?connected|path[-_ ]?component|"
        r"arc(?:wise)?[-_ ]?connected|pathcomponent|cantor[- ]?fan|"
        r"joined[iI]n|(?-i:\b(?:Joined|IsPathConnected|Path)(?:\b|\.))|"
        r"path[-_ ]?class|path[-_ ]?disconnected|path[-_ ]?lifting"
    ),
    "retracts": (
        r"retract|isANR|\bANR[s]?\b|\bENR[s]?\b|absolute[- ]?(?:neighbou?rhood[- ]?)?extensor|"
        r"extension[- ]?dimension|neighbourhoodextensor|neighborhoodextensor"
    ),
    "manifolds": (
        r"manifold|locally[-_ ]?(?:(?:n|one|1)[-_ ]?)?euclidean|"
        r"euclidean[-_ ]?chart|localmodels|invariance[-_ ]?of[-_ ]?domain|hilbert[-_ ]?smith"
    ),
}
# Literal stems cheaply reject the overwhelming majority of files and
# identifiers. Every alternative above includes at least one of these stems.
STEMS = {
    "homotopy": "homotop contract aspheri hspace h-space h space retract whitehead loop "
                "fibration eckmann suspension wedge smash mapping unstabl shape lc cw weak pseudo π pi_",
    "fundamental": "fundamental simply simpleconnected unique kampen path pi1 π₁ π_ pi_ loop semilocal "
                   "localhomotopy pione",
    "covering": "cover deck path monodromy fiber fibre",
    "homology": "homolog acyclic betti euler mayer nneth singular chain simplicial "
                "eilenberg alexander excision hurewicz algebraic concreteh cw h_ h₀ h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ h₉ hₙ",
    "cohomology": "cohomolog cochain cup cap poincar alexander steenrod fundamental cwpower "
                  "cwhopf h^ h⁰ h¹ h² h³ h⁴ h⁵ h⁶ h⁷ h⁸ h⁹ hⁿ",
    "cells": "cw cellular cell attach characteristic",
    "lefschetz": "lefschetz nielsen",
    "polyhedra": "simplicial polyhedr geometric",
    "fixed": "fixed fpp brouwer schauder",
    "paths": "path arc joined cantor",
    "retracts": "retract anr enr absolute extension extensor",
    "manifolds": "manifold euclidean localmodels invariance hilbert",
}
SEARCHES = [(key, STEMS[key].split(), re.compile(pat, re.I)) for key, pat in PATTERNS.items()]


def topics(text: str) -> set[str]:
    folded = text.lower()
    return {k for k, stems, pattern in SEARCHES
            if any(stem in folded for stem in stems) and pattern.search(text)}


def joined(items) -> str:
    return " ".join(sorted(set(items)))


def band(tags) -> str:
    if not tags:
        return ""
    return "interface" if set(tags) <= BOUNDARY else "core"


def write(path, names, rows):
    with path.open("w", encoding="utf-8", newline="") as handle:
        writer = csv.writer(handle, lineterminator="\n")
        writer.writerow(names)
        writer.writerows(rows)


def layer(path: Path) -> str:
    parts = path.parts
    if parts[0] != "lean":
        return parts[0] if len(parts) > 1 else "root"
    if parts[1] != "TopologyByExample":
        return "library" if parts[1] == "TopologyByExample.lean" else parts[1]
    if parts[2] == "Wip":
        return "work in progress"
    if parts[2].removesuffix(".lean") == "OpenProblems":
        return "solutions" if parts[3:4] == ("Resolved",) else "questions"
    return "library"


@functools.cache
def _source_roots() -> tuple[Path, ...]:
    """Resolve module names relative to Lake's source roots, including the separate books."""
    with (REPO_ROOT / "lean" / "lakefile.toml").open("rb") as f:
        libraries = tomllib.load(f)["lean_lib"]
    roots = {Path("lean") / lib.get("srcDir", ".") for lib in libraries}
    roots.add(Path("lean/Textbooks"))
    return tuple(sorted(roots, key=lambda p: len(p.parts), reverse=True))


def module(path: Path) -> str:
    for root in _source_roots():
        if path.is_relative_to(root):
            path = path.relative_to(root)
            break
    return ".".join(path.with_suffix("").parts)


def tracked_files():
    names = subprocess.check_output(["git", "ls-files", "-z"], cwd=REPO_ROOT).decode().split("\0")
    return [Path(s) for s in names if s and (REPO_ROOT / s).is_file()]


TABLES = ("modules", "declarations", "uses", "questions", "prose", "tools",
          "content", "properties", "profiles")


def revision():
    head = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=REPO_ROOT, text=True)
    dirty = subprocess.check_output(
        ["git", "status", "--porcelain", "--untracked-files=normal", "--",
         "lean", "content", "data", "notes", "monographs", "journal", "docs", "tools", "src", "tests"],
        cwd=REPO_ROOT,
    )
    return {"commit": head.strip(), "local_changes": bool(dirty)}


def table_info(path):
    with path.open("rb") as f:
        digest = hashlib.file_digest(f, "sha256").hexdigest()
    with path.open(encoding="utf-8", newline="") as f:
        count = sum(1 for _ in csv.reader(f)) - 1
    return {"rows": count, "sha256": digest}


def source_declarations(path, text):
    """Use the project's source index for files outside the compiled library."""
    lines = _strip_comments_preserve_lines(text)[0].splitlines()
    for decl in parse_lean_file(REPO_ROOT / path).decls:
        header = " ".join([*decl.context_variables, decl.hypotheses_text, decl.conclusion_text])
        code = "\n".join(lines[decl.line - 1:decl.end_line])
        # Source spans are lexical evidence only, never proof dependencies.
        _, body = _split_top_level_sig_and_body(code, decl.kind)
        signals = topics(decl.name)
        yield decl.name, decl.kind, decl.line, signals, topics(header), topics(body)


def named_path(name: str) -> str:
    # The module of a private helper can otherwise make every helper in a
    # module look topical, even e.g. a proof of a basic arithmetic fact.
    return re.sub(r"^_private\..*?\.\d+\.", "", name)


@functools.lru_cache(maxsize=200_000)
def identifier_topics(name):
    # A namespace used for both the open-path-components predicate and
    # homotopy predicates should not promote the former to the core.
    return topics(named_path(name).replace("LocalHomotopy.OpenPathComponents", "OpenPathComponents"))


def references(names):
    return {k for name in names for k in identifier_topics(name)}


def propagate_questions(tags, dependencies):
    """Close over definitions used in the statements, without importing their solutions.

    A directed work list also handles mutually recursive helper definitions.
    Keep the input sets disjoint so adding a topic cannot change another
    declaration's recorded direct evidence.
    """
    reverse = defaultdict(set)
    for parent, children in dependencies.items():
        for child in children:
            reverse[child].add(parent)
    result = {key: set(value) for key, value in tags.items()}
    pending = set(result) & reverse.keys()
    while pending:
        name = pending.pop()
        for parent in reverse[name]:
            if extra := result[name] - result.get(parent, set()):
                result.setdefault(parent, set()).update(extra)
                if parent in reverse:
                    pending.add(parent)
    return result


def award_declarations(problem):
    return {
        name for award in problem.awards
        for name in (award.lean_declaration, award.forcing_declaration) if name
    }


@dataclass
class CatalogueEvidence:
    """Separate statement definitions from references in the proofs of awards."""

    questions: set[str]
    awards: set[str]
    direct: dict[str, set[str]] = field(default_factory=dict)
    dependencies: dict[str, set[str]] = field(default_factory=dict)
    proofs: dict[str, set[str]] = field(default_factory=dict)

    def source(self, name, own, sig, body):
        if name in self.questions:
            self.direct[name] = own | sig | body
        if name in self.awards:
            self.proofs[name] = body

    def compiled_module(self, block):
        """Follow defined predicates, including ones outside OpenProblems.

        A proof is followed only through its local auxiliaries. Exclude
        the catalogue propositions themselves, even if their names appear
        in the proof term. A proof's type alone is not proof evidence.
        """
        local = {name for _, name, *_ in block} - self.questions
        wanted = self.awards & local
        bodies, calls = {}, {}
        for _, name, kind, ty, body in block:
            if name in self.questions or kind in {"def", "opaque", "inductive"}:
                tags = identifier_topics(name) | references(ty) | references(body)
                if tags or name in self.questions:
                    self.direct[name] = tags
                children = {n for n in itertools.chain(ty, body)
                            if n.startswith(("TopologyByExample.", "_private.TopologyByExample."))}
                if children:
                    self.dependencies[name] = children
            if wanted and name in local:
                bodies[name] = references(n for n in body if n not in self.questions)
                calls[name] = local.intersection(body)
        if wanted:
            propagated = propagate_questions(bodies, calls)
            self.proofs.update((name, propagated[name]) for name in wanted)

    def statements(self):
        tags = propagate_questions(self.direct, self.dependencies)
        return {name: tags[name] for name in self.questions if name in tags}


def built_modules():
    # Respect Lake's default targets and dependencies. An obsolete .olean
    # from a deleted or moved source must not enter the survey.
    if __package__:
        from .lean_ci_shards import _build_graph, _discover_modules
    else:
        from lean_ci_shards import _build_graph, _discover_modules

    lean = REPO_ROOT / "lean"
    subprocess.run(["lake", "build", "--wfail", "--no-build"], cwd=lean, check=True)
    mods, roots = _discover_modules(lean)
    return _build_graph(mods, roots)[0]


def compiled_declarations(names):
    """Read small batches to bound the memory used to map private module data."""
    lean = REPO_ROOT / "lean"
    env = dict(os.environ)
    env["LEAN_PATH"] = subprocess.check_output(
        ["lake", "env", "printenv", "LEAN_PATH"], cwd=lean, text=True
    ).strip()
    for batch in itertools.batched(names, 192):
        with subprocess.Popen(
            ["lean", "--run", "../tools/lean_uses.lean", *batch],
            cwd=lean, stdout=subprocess.PIPE, text=True, env=env
        ) as proc:
            for line in proc.stdout:
                mod, name, kind, types, body = json.loads(line)
                yield mod, name, kind, types, body
            if proc.wait():
                raise RuntimeError(f"Unable to read compiled declarations from {batch[0]} onwards")


def scan_lean(paths, out, problems, *, compiled):
    files = {}
    for path in paths:
        if path.suffix != ".lean":
            continue
        name = module(path)
        if name in files:
            raise ValueError(f"Ambiguous module {name} in {files[name]} and {path}")
        files[name] = path
    built = built_modules() if compiled else set()
    hits = defaultdict(set)
    counts = Counter()
    evidence = CatalogueEvidence(
        {p.lean_name for p in problems},
        {n for p in problems for n in award_declarations(p)},
    )
    inspected = set(built)
    meta = []
    with ((out / "declarations.csv").open("w", newline="", encoding="utf-8") as handle,
          (out / "uses.csv").open("w", newline="", encoding="utf-8") as use_handle):
        uses = csv.writer(use_handle, lineterminator="\n")
        uses.writerow(["module", "declaration", "part", "references", "topics"])
        rows = csv.writer(handle, lineterminator="\n")
        rows.writerow(["module", "name", "kind", "line", "evidence", "name_topics",
                       "type_topics", "body_topics"])

        def record(mod, name, kind, line, method, own, sig, body):
            tags = own | sig | body
            counts[mod] += 1
            if not tags:
                return
            hits[mod].update(tags)
            rows.writerow([mod, name, kind, line, method, joined(own), joined(sig), joined(body)])

        for mod, p in files.items():
            raw = (REPO_ROOT / p).read_text(encoding="utf-8")
            lexical = topics(raw) | topics(mod)
            if mod not in built and lexical:
                inspected.add(mod)
                for d in source_declarations(p, raw):
                    record(mod, *d[:3], "source", *d[3:])
                    evidence.source(d[0], *d[3:])
            nlines = raw.count("\n") + int(bool(raw) and not raw.endswith("\n"))
            meta.append((mod, str(p), layer(p), nlines, joined(lexical)))
        if compiled:
            missing = built - set(files)
            if missing:
                raise ValueError(f"Missing tracked sources for {sorted(missing)[:5]}")
            groups = itertools.groupby(compiled_declarations(sorted(built)), key=lambda r: r[0])
            for mod, declarations in groups:
                block = list(declarations)
                evidence.compiled_module(block)
                for _, name, kind, ty, body in block:
                    sig, proof = references(ty), references(body)
                    record(mod, name, kind, "", "compiled", identifier_topics(name), sig, proof)
                    for location, names, matches in [("type", ty, sig), ("body", body, proof)]:
                        if matches:
                            used = sorted(x for x in names if identifier_topics(x))
                            uses.writerow([mod, name, location, json.dumps(used, ensure_ascii=False),
                                           joined(matches)])

    write(out / "modules.csv",
          ["module", "path", "area", "lines", "text_topics", "evidence", "declarations", "topics"],
          ((*row, "compiled" if row[0] in built else "source",
            counts[row[0]] if row[0] in inspected else "", joined(hits[row[0]]))
           for row in meta))
    return evidence


def question_rows(problems, evidence):
    """The statement, its standing assumptions and its proof are separate signals."""
    tags = evidence.statements()
    for p in problems:
        statement = topics(" ".join([p.title, p.statement_prose, *p.standing_assumptions]))
        formal = tags.get(p.lean_name, set()) | topics(p.lean_name.rsplit(".", 1)[-1])
        awards = award_declarations(p)
        proof = {k for name in awards for k in evidence.proofs.get(name, ())}
        yield (p.id, p.state, p.survivor, p.rating, band(statement | formal), joined(statement),
               joined(formal), joined(proof), p.title, p.lean_name, p.lean_file, p.lean_line,
               joined(awards), p.lean_name in tags, joined(awards - evidence.proofs.keys()))


def scan_questions(out, problems, evidence):
    write(out / "questions.csv",
          ["id", "state", "survivor", "bounty", "scope", "prose_topics", "formal_topics",
           "solution_topics", "title", "statement", "file", "line", "solutions",
           "statement_indexed", "unindexed_solutions"],
          question_rows(problems, evidence))


def theorem_properties(t):
    props = {p for p, _ in t.hypotheses}
    if t.conclusion:
        props.add(t.conclusion[0])
    if t.rule_property:
        props.add(t.rule_property)
    props.update(t.concerns.get("properties", ()))
    props.update(p for clause in t.clauses for _, p, _ in clause)
    return props


def content_records(c):
    """Include side results on individual spaces as well as standalone theorems."""
    for kind, items in [
        ("property", c.properties), ("operator", c.operators),
        ("family", c.families), ("study", c.slices),
        ("glossary", c.glossary), ("theorem", c.theorems), ("problem", c.open_problems),
    ]:
        for key, obj in sorted(items.items()):
            props = theorem_properties(obj) if kind == "theorem" else set(getattr(obj, "properties", ()))
            if kind == "property":
                props.add(key)
            if kind == "problem":
                props.update(p for _, p in obj.cells)
                props.update(p for clause in obj.combinations for p, _ in clause)
            yield kind, key, obj, props
    for fid, family in sorted(c.families.items()):
        for rid, result in sorted(family.results.items()):
            yield "family result", f"{fid}/{rid}", result, set()
        for vid, value in sorted(family.values.items()):
            yield "family value", f"{fid}/{vid}", value, {value.property} if value.property else set()
    for sid, space in sorted(c.spaces.items()):
        yield "space", sid, space, set()
        for rid, result in sorted(space.results.items()):
            yield "space result", f"{sid}/{rid}", result, set()
        for prop, value in sorted(space.values.items()):
            yield "space value", f"{sid}/{prop}", value, {prop}


def content_rows(c):
    for kind, key, obj, props in content_records(c):
        related = props & BY_PROPERTY.keys()
        declared = {BY_PROPERTY[p] for p in related}
        title = getattr(obj, "name", key)
        lean = getattr(obj, "lean", None)
        prose = topics(f"{title} {obj.body}")
        term = getattr(obj, "lean_proof", "") or ""
        cases = [
            {"axioms": case.axioms, "value": case.value, "status": case.status,
             "lean": case.lean, "lean_proof": case.lean_proof}
            for case in obj.cases
        ] if kind == "space value" else []
        names = topics(str(lean or "")) | topics(term)
        for case in cases:
            names.update(topics(case["lean"] or case["lean_proof"] or ""))
        if not (declared or prose or names):
            continue
        axioms = set(getattr(obj, "axioms", ())) | set(getattr(obj, "requires", ()))
        if kind in {"space", "space value", "space result"}:
            axioms.update(space_requirements(c, key.split("/")[0]))
        when = getattr(obj, "when", ())
        if kind == "theorem":
            when = [f"{role}.{p}" if role else p for role, p in obj.conditions]
        declaration = lean or ""
        if not isinstance(declaration, str):
            declaration = json.dumps(declaration, ensure_ascii=False, default=asdict)
        yield (kind, key, getattr(obj, "kind", ""), getattr(obj, "status", ""),
               band(declared | names | prose), joined(related), joined(declared),
               joined(names), joined(prose), joined(axioms), joined(when),
               str(obj.path.relative_to(REPO_ROOT)), title, declaration, term, getattr(obj, "value", ""),
               json.dumps(cases, ensure_ascii=False) if cases else "")


def scan_profiles(c, out):
    props = tuple(BY_PROPERTY)
    missing = set(props) - c.properties.keys()
    if missing:
        raise ValueError(f"Unrecognised properties: {sorted(missing)}")
    counts = defaultdict(Counter)
    prefetch_space_rows(c, c.spaces)

    def profiles():
        for sid, s in sorted(c.spaces.items()):
            required = space_requirements(c, sid)
            conditional = bool(required)
            row = space_row(c, sid)
            if row.contradictions:
                raise ValueError(f"Contradiction for {sid}: {row.contradictions}")
            profile = []
            for p, cell in zip(props, row.known_each(props), strict=True):
                value = "?"
                if cell and cell[1] == "lean":
                    value = "+" if cell[0] else "-"
                    if p in s.values and s.values[p].bool_value == cell[0] and s.values[p].status == "lean":
                        counts[p, conditional]["direct"] += 1
                counts[p, conditional][value] += 1
                profile.append(value)
            yield (sid, s.name, s.family or "", s.operator or "", joined(required), *profile)

    write(out / "profiles.csv", ["space", "name", "family", "operator", "requires", *props], profiles())

    def totals(p):
        return [counts[p, conditional][key] for conditional in (False, True)
                for key in ("+", "-", "?", "direct")]

    write(out / "properties.csv",
          ["property", "topic", "scope", "lean", "yes", "no", "unknown", "direct",
           "conditional_yes", "conditional_no", "conditional_unknown", "conditional_direct"],
          ((p, k, band({k}), c.properties[p].lean, *totals(p)) for p, k in BY_PROPERTY.items()))


def scan_content(out):
    c = load_content(study_manifests=False)
    if c.problems:
        raise ValueError("\n".join(map(str, c.problems[:10])))
    write(out / "content.csv",
          ["kind", "id", "rule", "status", "scope", "properties", "property_topics",
           "lean_topics", "text_topics", "axioms", "conditions", "path", "title",
           "lean", "lean_proof", "value", "cases"], content_rows(c))
    scan_profiles(c, out)


def prose_rows(paths):
    for p in paths:
        if p.suffix not in (".md", ".tex", ".rst", ".txt") or p.parts[0] == "content":
            continue
        if p.parts[:2] == ("notes", "algebraic-topology"):
            continue
        raw = (REPO_ROOT / p).read_text(encoding="utf-8", errors="replace")
        tags = topics(raw)
        if tags:
            yield str(p), layer(p), band(tags), joined(tags)


def tool_rows(paths):
    for p in paths:
        if p.suffix not in (".py", ".rs", ".js", ".mjs", ".sh"):
            continue
        if p.name in {"algebraic_topology.py", "test_algebraic_topology.py"}:
            continue
        raw = (REPO_ROOT / p).read_text(encoding="utf-8", errors="replace")
        # Python and Rust have filesystem Paths. Some tools compute the
        # fixed point of deduction on a directed acyclic graph.
        raw = re.sub(r"\bPath\b|\bacyclic graph\b|\bgraph must be acyclic\b|"
                     r"\bfixed[-_ ]points?\b(?![-_ ](?:property|free|theorem|index|set))", "", raw)
        tags = topics(p.stem) | topics(raw)
        if tags:
            yield str(p), layer(p), band(tags), joined(tags)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", type=Path, default=REPO_ROOT / "work" / "algebraic-topology")
    ap.add_argument("--compiled", action="store_true", help="Read declarations after a full Lake build")
    args = ap.parse_args(argv)
    args.out.mkdir(parents=True, exist_ok=True)
    manifest = {"compiled": args.compiled, "start": revision()}
    paths = tracked_files()
    problems = load_open_problems_catalogue().problems
    evidence = scan_lean(paths, args.out, problems, compiled=args.compiled)
    scan_questions(args.out, problems, evidence)
    write(args.out / "prose.csv", ["path", "area", "scope", "topics"], prose_rows(paths))
    write(args.out / "tools.csv", ["path", "area", "scope", "topics"], tool_rows(paths))
    scan_content(args.out)
    manifest["finish"] = revision()
    manifest["tables"] = {table: table_info(args.out / f"{table}.csv") for table in TABLES}
    (args.out / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    print(f"Survey tables written to {args.out}")


if __name__ == "__main__":
    main()
