#!/usr/bin/env python3
"""Find candidate implications and dual relationships between open problems.

The output is a JSON research report. Only independently proved relationships
can be used to settle a question.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import dataclass
from itertools import permutations
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
CLOSE = {"(": ")", "[": "]", "{": "}", "⟨": "⟩"}
IDENT = r"[^\W\d]\w*"
DEFINITION = re.compile(r"^def (\w+)\s*:\s*Prop\s*:=\s*([^\n]*(?:\n[ \t]+[^\n]*)*)", re.M)


# Some implications use a named witness and have no common binder shape.
PSEUDO_ARC_SWAPS = "TopologyByExample.OpenProblems.Resolved.MultiCataloguePart12"
EXPLICIT_IMPLICATIONS = {
    ("TBE-OP-5697", "TBE-OP-5586"): (PSEUDO_ARC_SWAPS, "countablePower_bihomogeneous"),
    ("TBE-OP-5697", "TBE-OP-5382"): (PSEUDO_ARC_SWAPS, "polish_witness"),
}


@dataclass(frozen=True)
class Shape:
    universal: bool
    binders: str
    arity: int
    terminal: str
    atoms: tuple[str, ...]


def split_outer(s, symbol):
    """Split at an unbracketed symbol, leaving a nested binder's entire body intact."""
    start = 0
    stack = []
    for j, c in enumerate(s):
        if c in CLOSE:
            stack.append(CLOSE[c])
        elif c in CLOSE.values():
            if not stack or c != stack.pop():
                raise ValueError("mismatched brackets")
        elif not stack:
            if c == symbol:
                yield s[start:j].strip()
                start = j + 1
            elif c in "∀∃" and symbol != ",":
                yield s[start:].strip()
                return
    if stack:
        raise ValueError("unclosed bracket")
    yield s[start:].strip()


def binder_names(binders):
    """Recognize the common explicit and instance binders, preserving instance order."""
    names = []
    rest = binders
    if rest and rest[0] not in "([":
        prefix, colon, _ = rest.partition(":")
        if colon and all(re.fullmatch(IDENT, n) for n in prefix.split()) and prefix.split():
            return prefix.split()
        return None
    while rest:
        group = re.match(r"\(([^()]*)\)|\[([^\[\]]*)\]", rest)
        if not group:
            return None
        body = group[1] or group[2]
        if ":" not in body:
            if group[2] is None:
                return None
            names.append("_")
        else:
            prefix = body.split(":", 1)[0].split()
            if not prefix or not all(re.fullmatch(IDENT, n) for n in prefix):
                return None
            names.extend(prefix)
        rest = rest[group.end():].strip()
    return names or None


def shape(source):
    source = " ".join(source.split())
    if source[:2] not in ("∀ ", "∃ ") or any(c in source for c in ('"', '--', '/-')):
        return None
    universal = source.startswith("∀")
    try:
        fields = list(split_outer(source[2:], ","))
    except ValueError:
        return None
    if len(fields) < 2:
        return None
    binders, body = fields[0], ", ".join(fields[1:])
    names = binder_names(binders)
    if names is None:
        return None
    # Normalize bound variable names. Bracket-only instance binders have no source name.
    renaming = {n: f"«bound{i}»" for i, n in enumerate(names) if n != "_"}

    def rename(text):
        return re.sub(IDENT, lambda m: renaming.get(m[0], m[0]), text)

    try:
        atoms = list(split_outer(body, "→" if universal else "∧"))
    except ValueError:
        return None
    if not atoms:
        return None
    terminal = atoms.pop() if universal else ""
    return Shape(universal, rename(binders), len(names), rename(terminal), tuple(map(rename, atoms)))


def discover(shapes):
    groups = defaultdict(list)
    for pid, sh in shapes.items():
        groups[sh.universal, sh.binders, sh.terminal].append(pid)
    for members in groups.values():
        for a, b in permutations(members, 2):
            x, y = shapes[a], shapes[b]
            u, v = set(x.atoms), set(y.atoms)
            if (u <= v if x.universal else u >= v):
                yield a, b


def unparen(text):
    """Remove balanced parentheses enclosing an entire expression."""
    while text.startswith("(") and text.endswith(")"):
        depth = 0
        for i, c in enumerate(text):
            depth += (c == "(") - (c == ")")
            if not depth:
                break
        if i != len(text) - 1:
            break
        text = text[1:-1].strip()
    return text


def literals(atom, positive):
    """Read conjunctions, positive or negated, as sets of signed requirements.

    Disjunctions under negation split by de Morgan's law. More complex Boolean
    structure and quantified subexpressions are opaque. A false syntactic match
    must still pass the Lean proof before it appears in checked output.
    """
    atom = unparen(atom)
    if atom.startswith(("∀", "∃", "fun ")):
        return {(positive, atom)}
    # Split the outermost connective, respecting Lean's precedence.
    for connective in ("↔", "→", "∨", "∧"):
        terms = list(split_outer(atom, connective))
        if len(terms) > 1:
            if (positive and connective == "∧") or (not positive and connective == "∨"):
                return set().union(*(literals(t, positive) for t in terms))
            if not positive and connective == "→" and len(terms) == 2:
                return literals(terms[0], True) | literals(terms[1], False)
            return {(positive, atom)}
    if atom.startswith("¬"):
        return literals(atom[1:].strip(), not positive)
    return {(positive, atom)}


def duals(shapes):
    # The existential topology is ordinarily an explicit witness, while the
    # corresponding universal quantifier has an instance binder [TopologicalSpace X].
    by_binders = defaultdict(lambda: ([], []))
    for pid, sh in shapes.items():
        binders = re.sub(r"\[([^\[\]:]+)\]", r"(_ : \1)", sh.binders)
        atoms = set().union(*(literals(a, True) for a in sh.atoms))
        if sh.universal:
            atoms |= literals(sh.terminal, False)
        by_binders[binders][int(sh.universal)].append((pid, atoms))
    for existentials, universals in by_binders.values():
        for e, witness in existentials:
            for u, counterexample in universals:
                if counterexample <= witness:
                    yield u, e, "incompatible"  # the witness would refute the universal problem
                if witness <= counterexample:
                    yield u, e, "exhaustive"  # a counterexample would supply the witness


def projection_indices(x, y):
    """Identify which hypotheses or witness fields a proposed link would reuse."""
    available, required = (y, x) if x.universal else (x, y)
    return tuple(available.atoms.index(a) for a in required.atoms)


def is_literature_zfc(item):
    return (item["logical_type"].startswith("Type A")
            and item["provenance"] in {"literature", "literature-and-frontier"}
            and ".FrontierMined." not in item["lean_module"])


def read_problem_shapes(root):
    records = json.loads((root / "notes/open-problems-survey/catalogue.json").read_text())["problems"]
    by_file = defaultdict(list)
    explicit_ids = {pid for pair in EXPLICIT_IMPLICATIONS for pid in pair}
    problems = {item["id"]: item for item in records if item["id"] in explicit_ids}
    shapes = {}
    for item in records:
        if is_literature_zfc(item):
            by_file[item["lean_file"]].append(item)
    for filename, items in by_file.items():
        definitions = dict(DEFINITION.findall((root / filename).read_text()))
        for item in items:
            pid = item["id"]
            problems[pid] = item
            sh = shape(definitions.get(item["lean_name"].split(".")[-1], ""))
            if sh is not None:
                shapes[pid] = sh
    return problems, shapes


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--root", default=ROOT, type=Path)
    parser.add_argument("--exclude-file", type=Path, help="Omit IDs listed one per line (e.g. pending PRs).")
    parser.add_argument("--canonical-theory", action="store_true",
                        help="Also compare premises and conclusions using canonical property implications.")
    parser.add_argument("--bridge-records", action="store_true",
                        help="Also try filling one missing premise next to a recorded problem in Lean.")
    args = parser.parse_args(argv)
    args.root = args.root.resolve()
    problems, shapes = read_problem_shapes(args.root)
    excluded = set(args.exclude_file.read_text().split()) if args.exclude_file else set()
    solved = {p.stem for p in (args.root / "data/open-problems/solutions").glob("*.yaml")}
    edges = sorted((a, b) for a, b in discover(shapes) if a not in excluded and b not in excluded)
    semantic = set()
    if args.canonical_theory:
        from semantic_implications import semantic_edges
        from topology_by_example.content import load_content
        semantic = {(a, b) for a, b in semantic_edges(load_content(args.root / "content"), shapes)
                    if a not in excluded and b not in excluded}
        edges = sorted(set(edges) | semantic)
    bridges = set()
    if args.bridge_records:
        from semantic_implications import record_bridges
        bridges = {(a, b) for a, b in record_bridges(shapes, solved)
                   if a not in excluded and b not in excluded} - set(edges)
        edges = sorted(set(edges) | bridges)
    explicit = {pair for pair in EXPLICIT_IMPLICATIONS
                if all(pid in problems and pid not in excluded for pid in pair)}
    edges = sorted(set(edges) | explicit)
    dual_edges = sorted((u, e, k) for u, e, k in duals(shapes) if u not in excluded and e not in excluded)
    report = {
        "literature_zfc": sum(is_literature_zfc(p) for p in problems.values()), "parsed": len(shapes), "checked": False,
        "candidates": len(edges), "dual_candidates": len(dual_edges),
        "canonical_theory_candidates": len(semantic), "one_premise_candidates": len(bridges),
        "edges": [
            {"from": a, "to": b, "from_recorded": a in solved, "to_recorded": b in solved,
             "hypotheses": "named theorem" if (a, b) in explicit else "one missing premise" if (a, b) in bridges else "canonical theory" if (a, b) in semantic else "same" if set(shapes[a].atoms) == set(shapes[b].atoms) else "strict"}
            for a, b in edges],
        "dual_relations": [
            {"universal": u, "existential": e, "relation": kind,
             "universal_recorded": u in solved, "existential_recorded": e in solved}
            for u, e, kind in dual_edges],
    }
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
