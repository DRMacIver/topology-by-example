#!/usr/bin/env python3
"""Find special cases of literature problems and emit candidate Lean proof terms.

    python tools/problem_implications.py > work/implications.json
    python tools/problem_implications.py --verify > work/checked-implications.json
    python tools/problem_implications.py --verify --lean > work/Implications.lean
    (cd lean && lake env lean ../work/Implications.lean)

For a universal problem, adding hypotheses weakens the assertion. For an
existence problem, dropping properties weakens it. The dual search compares
existential witnesses with counterexamples to universal assertions. An
"incompatible" pair cannot both hold. An "exhaustive" pair cannot both fail.
Checking both certifies that the two problems have opposite answers.

The search accepts a small
fragment of Lean syntax and compares explicit statements, including solved
problems. It also imports named theorems for catalogued implications that use
a specific witness. Textual matches are suggestions. Only elaboration of the emitted
example establishes an implication; even a verified implication between two
open problems does not resolve either one.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from dataclasses import dataclass
from itertools import permutations
import json
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
CLOSE = {"(": ")", "[": "]", "{": "}", "⟨": "⟩"}
IDENT = r"[^\W\d]\w*"
DEFINITION = re.compile(r"^def (\w+)\s*:\s*Prop\s*:=\s*([^\n]*(?:\n[ \t]+[^\n]*)*)", re.M)


# Some implications use a named witness and have no common binder shape.
PSEUDO_ARC_SWAPS = "TopologyByExample.OpenProblems.Solutions.PseudoArcSwaps"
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


def dual_proof(sh, kind, e):
    args = [f"x{i}" for i in range(sh.arity)]
    unpack = ", ".join(args + ["facts"])
    if kind == "incompatible":
        return (f"by\n  classical\n  rintro ⟨hu, ⟨{unpack}⟩⟩\n"
                + "  have h := @hu " + " ".join(args) + "\n  clear hu\n  tauto")
    hyps = [f"h{i}" for i in range(len(sh.atoms))]
    return (f"by\n  classical\n  by_cases he : {e}\n  · exact Or.inr he\n  · left\n    "
            + "intro " + " ".join(args + hyps) + "\n    by_contra hc\n    apply he\n    exact ⟨"
            + ", ".join(args + ["by tauto"]) + "⟩")


def proof(x, y):
    """Emit a projection of the shared hypotheses, with no proof search."""
    args = [f"x{i}" for i in range(x.arity)]
    if x.universal:
        hyps = [f"h{i}" for i in range(len(y.atoms))]
        used = [hyps[y.atoms.index(a)] for a in x.atoms]
        return "fun source " + " ".join(args + [n if n in used else "_" for n in hyps]) + (
            " ↦ @source " + " ".join(args + used)
        )
    hyps = [f"h{i}" for i in range(len(x.atoms))]
    used = [hyps[x.atoms.index(a)] for a in y.atoms]
    unpack = args + [n if n in used else "-" for n in hyps]
    return "by\n  rintro ⟨" + ", ".join(unpack) + "⟩\n  exact ⟨" + ", ".join(args + used) + "⟩"


def is_literature_zfc(item):
    return (item["logical_type"].startswith("Type A")
            and item["provenance"] in {"literature", "literature-and-frontier"}
            and not item["lean_module"].endswith(".FrontierMined"))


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


def render(imports, examples):
    lines = ["import " + m for m in sorted(imports)]
    owner = {}
    for key, code in examples.items():
        lines.extend(["", "-- " + " → ".join(key)])
        for line in code.splitlines():
            lines.append(line)
            owner[len(lines)] = key
    return "\n".join(lines) + "\n", owner


def check_batch(root, imports, examples):
    """Reject individual failing examples. Recheck the remainder in a clean file."""
    if not examples:
        return set()

    def run(source):
        with tempfile.TemporaryDirectory() as scratch:
            lean_file = Path(scratch) / "ProblemImplications.lean"
            lean_file.write_text(source)
            return subprocess.run(["lake", "env", "lean", "--json", "-DmaxErrors=0", str(lean_file)],
                                  cwd=root / "lean", capture_output=True, text=True)

    source, owner = render(imports, examples)
    result = run(source)
    if result.returncode == 0:
        return set(examples)
    rejected = set()
    for line in result.stdout.splitlines():
        msg = json.loads(line)
        if msg.get("severity") == "error":
            pos = msg.get("pos", {}).get("line")
            if pos not in owner:
                raise RuntimeError("Lean failed outside an example: " + msg["data"])
            rejected.add(owner[pos])
    if not rejected:
        raise RuntimeError(f"Lean exited {result.returncode}: {result.stderr or result.stdout}")
    keep = {k: v for k, v in examples.items() if k not in rejected}
    if keep:
        final = run(render(imports, keep)[0])
        if final.returncode:
            raise RuntimeError("Remaining examples failed to compile: " + final.stdout + final.stderr)
    return set(keep)


def reuse(root, problems, shapes, edges, solved, checked_duals=(), semantic=()):
    """Try the exact recorded declaration in each logically valid direction in Lean.

    In particular, a literature_resolution record does not encode polarity.
    """
    import yaml

    records = root / "data/open-problems/solutions"
    imports, examples = set(), {}
    relations = [(a, b, "implies") for a, b in sorted(edges)] + sorted(checked_duals)
    for a, b, kind in relations:
        if (a in solved) == (b in solved):
            continue
        source, target = (a, b) if a in solved else (b, a)
        negative = (kind == "incompatible" or (kind == "implies" and b in solved))
        row = yaml.safe_load((records / (source + ".yaml")).read_text())
        decl = row["lean_declaration"]
        # Namespace and module need not coincide. Import an existing ancestor module.
        parts = decl.split(".")[:-1]
        while parts and not root.joinpath("lean", *parts).with_suffix(".lean").is_file():
            parts.pop()
        if not parts:
            raise ValueError(f"Could not locate the module for {source}'s declaration {decl}")
        imports.update((".".join(parts), problems[a]["lean_module"], problems[b]["lean_module"]))
        u, e = problems[a]["lean_name"], problems[b]["lean_name"]
        if kind == "implies":
            if (a, b) in EXPLICIT_IMPLICATIONS:
                imports.add(EXPLICIT_IMPLICATIONS[a, b][0])
            edge_type = u + " → " + e
            term = edge_proof(a, b, shapes, semantic)
            final = "fun h ↦ " + decl + " (edge h)" if negative else "edge " + decl
        elif kind == "incompatible":
            edge_type = f"¬ ({u} ∧ {e})"
            term = dual_proof(shapes[a], kind, e)
            pair = decl + ", h" if a in solved else "h, " + decl
            final = "fun h ↦ edge ⟨" + pair + "⟩"
        else:
            edge_type = u + " ∨ " + e
            term = dual_proof(shapes[a], kind, e)
            final = "edge." + ("resolve_left " if a in solved else "resolve_right ") + decl
        term = term.replace("\n", "\n  ")
        examples[source, target, "negative" if negative else "positive"] = (
            "example : " + ("¬ " if negative else "") + problems[target]["lean_name"]
            + " := by\n  have edge : " + edge_type + " := " + term + "\n  exact " + final
        )
    return sorted(check_batch(root, imports, examples))


def edge_proof(a, b, shapes, semantic):
    if (a, b) in EXPLICIT_IMPLICATIONS:
        module, decl = EXPLICIT_IMPLICATIONS[a, b]
        return f"{module}.{decl}"
    if (a, b) in semantic:
        from semantic_implications import semantic_proof
        return semantic_proof(shapes[a], shapes[b])
    return proof(shapes[a], shapes[b])


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--root", default=ROOT, type=Path)
    parser.add_argument("--lean", action="store_true", help="Emit compilable candidates instead of JSON.")
    parser.add_argument("--verify", action="store_true",
                        help="Elaborate examples and report accepted edges only; JSON also tries existing solutions.")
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
    proof_search = semantic | bridges
    dual_edges = sorted((u, e, k) for u, e, k in duals(shapes) if u not in excluded and e not in excluded)
    imports = {problems[i]["lean_module"] for pair in [*edges, *dual_edges] for i in pair[:2]}
    imports.update(EXPLICIT_IMPLICATIONS[pair][0] for pair in explicit)
    examples = {(a, b): f'example : {problems[a]["lean_name"]} →\n    {problems[b]["lean_name"]} :=\n'
                + "  " + edge_proof(a, b, shapes, proof_search).replace("\n", "\n  ") for a, b in edges}
    # A one-premise bridge is speculative. Bound its tactic search independently
    # of the structurally justified implications and the canonical theory.
    for pair in bridges:
        examples[pair] = "set_option maxHeartbeats 12000 in\n" + examples[pair]
    for u, e, kind in dual_edges:
        un, en = problems[u]["lean_name"], problems[e]["lean_name"]
        typ = f"¬ ({un} ∧ {en})" if kind == "incompatible" else f"{un} ∨ {en}"
        term = dual_proof(shapes[u], kind, en).replace("\n", "\n  ")
        examples[u, e, kind] = "example : " + typ + " :=\n  " + term
    kept = check_batch(args.root, imports, examples) if args.verify else set(examples)
    if args.lean:
        print(render(imports, {k: v for k, v in examples.items() if k in kept})[0], end="")
        return
    report = {
        "literature_zfc": sum(is_literature_zfc(p) for p in problems.values()), "parsed": len(shapes), "checked": args.verify,
        "candidates": len(edges), "dual_candidates": len(dual_edges),
        "canonical_theory_candidates": len(semantic), "one_premise_candidates": len(bridges),
        "edges": [
            {"from": a, "to": b, "from_recorded": a in solved, "to_recorded": b in solved,
             "hypotheses": "named theorem" if (a, b) in explicit else "one missing premise" if (a, b) in bridges else "canonical theory" if (a, b) in semantic else "same" if set(shapes[a].atoms) == set(shapes[b].atoms) else "strict"}
            for a, b in sorted(set(edges) & kept)],
        "dual_relations": [
            {"universal": u, "existential": e, "relation": kind,
             "universal_recorded": u in solved, "existential_recorded": e in solved}
            for u, e, kind in sorted(set(dual_edges) & kept)],
    }
    if args.verify:
        report["rejected"] = sorted(set(examples) - kept)
        report["checked_solution_transfers"] = reuse(
            args.root, problems, shapes, kept & set(edges), solved, kept & set(dual_edges), proof_search)
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
