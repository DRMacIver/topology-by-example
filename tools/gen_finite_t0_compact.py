"""Compile the finite T₀ table from a small set of directly checked witnesses.

The default output checks the composition step against existing build products.
With --seeds, also extract the transitive dependencies of the selected declarations
from the old build's Lean reference index. Build the old certificates once before
extraction. The index only selects source lines. Lean checks every retained proof.

From lean/ after building the original certificates and the Fast modules:

    python ../tools/gen_finite_t0_compact.py ../work/Compact.lean --seeds
    lake env lean -R ../work ../work/Compact.lean
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
import json
from pathlib import Path
import re

import gen_finite_t0_doubles as doubles
import gen_finite_t0_unions as unions

PREFIX = "TopologyByExample.FinitePoset."
MODULE = "TopologyByExample.Wip.FiniteT0Reduced"
CHECK = "(by decide +kernel)"


@dataclass
class Plan:
    direct: dict[int, doubles.Source]
    copies: dict[int, int]
    pairs: dict[int, tuple[int, int]]
    caps: dict[int, int]
    twins: dict[int, int]

    def words(self) -> set[int]:
        return (self.direct.keys() | self.copies.keys() | self.pairs.keys() |
                self.caps.keys() | self.twins.keys())


def twin(w: int) -> int | None:
    """Mirror Twins.word on spaces that are neither normal nor extremally disconnected."""
    if w & ((1 << 8) | (1 << 11)):
        return None
    return (w & ~192) | 1024 | ((w & 64) << 1)


def closure(words: set[int]) -> set[int]:
    """Close under the unary constructions, including iterated twins."""
    seen = set(words)
    queue = list(seen)
    while queue:
        w = queue.pop()
        for v in (doubles.double(w), twin(w)):
            if v is not None and v not in seen:
                seen.add(v)
                queue.append(v)
    # A cap can always be applied last. Twins ignore the semiregularity
    # coordinate and doubling commutes with capping on the eligible words.
    return seen | unions.caps(seen).keys()


def compose(direct: dict[int, doubles.Source], data: dict[int, tuple[int, int]]) -> Plan:
    """Build a proof forest, reusing earlier roots and sharing intermediate rows."""
    p = Plan(direct, {}, {}, {}, {})
    pairs = unions.candidates({w: data[w] for w in direct if w in data})
    reached = set(direct)

    def expand(roots: list[int]) -> None:
        for w in roots:
            for child, edges in [(doubles.double(w), p.copies), (twin(w), p.twins)]:
                if child is None or child in reached:
                    continue
                edges[child] = w
                reached.add(child)
                roots.append(child)

    expand(sorted(direct, key=lambda x: (direct[x].points, x)))
    # A pair proof may involve an Euler calculation. Prefer deriving
    # the same word from an existing root or a cap if possible.
    for w in sorted(pairs, key=lambda x: (not x & 1024, pairs[x], x)):
        if w in reached or (not w & 3328 and (w | 1024) in reached):
            continue
        _, x, y = pairs[w]
        p.pairs[w] = (x, y)
        reached.add(w)
        expand([w])
    p.caps = {w: v for w, v in unions.caps(reached).items() if w not in reached}
    return p


def sources() -> dict[int, doubles.Source]:
    base = doubles.sources()
    for name in ("FastKlein", "FastHigman"):
        extra = doubles.sources(name)
        assert base.keys().isdisjoint(extra)
        base.update(extra)
    return base


def plan() -> Plan:
    base = sources()
    data = unions.metrics(base)
    target = closure(base.keys() | unions.candidates(data).keys())
    assert target <= doubles.allowed()

    # Start with connected rows that cannot be obtained by a cap or
    # twins. Leave cycles of mutually derivable words to the greedy step.
    connected = {w for w in base if w & (1 << 13)}
    seeds = connected - unions.caps(connected).keys() - {twin(w) for w in connected if twin(w) != w}
    mandatory = seeds.copy()
    primary = {w: data[w] for w in sorted(seeds & data.keys())}
    missing = target - closure(seeds | unions.candidates(primary).keys())

    # A disconnected seed can serve many targets when paired with a
    # connected one. Prefer many new rows and small certificates.
    options = {}
    for w in sorted(data.keys() - seeds):
        gains = {w}
        for x in primary:
            gains.update(unions.candidates({w: data[w], x: data[x]}))
        options[w] = missing & closure(gains)
    while missing and options:
        best = max(options, key=lambda w: (len(options[w] & missing) / data[w][0] ** 0.7, -w))
        if not options[best] & missing:
            break
        seeds.add(best)
        missing -= options.pop(best)
    # Some older proofs refer to external codes with no local size data.
    seeds.update(missing)
    # Pairs between two later choices can make an earlier seed redundant.
    # Remove expensive ones first, rechecking all targets after each deletion.
    for w in sorted(seeds - mandatory, key=lambda v: (-base[v].points, v)):
        rest = seeds - {w}
        pairs = unions.candidates({v: data[v] for v in sorted(rest & data.keys())})
        if target <= closure(rest | pairs.keys()):
            seeds = rest
    result = compose({w: base[w] for w in sorted(seeds)}, data)
    assert result.words() == target
    return result


def row(source: doubles.Source) -> str:
    return f"{source.namespace}.row{source.word}"


def proof(p: Plan, w: int) -> str:
    if w in p.direct:
        return row(p.direct[w]) + ".mem"
    if w in p.copies or w in p.twins:
        if w in p.copies:
            op, x = "double_word", p.copies[w]
        else:
            op, x = "Twins.twin_word", p.twins[w]
        source = row(p.direct[x]) + ".mem" if x in p.direct else f"built{x}"
        return f"({op} (v := {w}) {source}\n      {CHECK})"
    x, y = p.pairs[w]
    return (f"(pair_word (t := {w})\n      {row(p.direct[x])} {row(p.direct[y])}\n"
            f"      {CHECK})")


def aggregate(p: Plan) -> str:
    """Emit adjacent source/cap pairs to avoid repeating the source proof."""
    targets = {source: target for target, source in p.caps.items()}
    sources = sorted(p.words() - p.caps.keys())
    parts = []
    out = [f"namespace {PREFIX}Compact", ""]
    shared = set()
    def share(w: int) -> None:
        if w in p.direct or w in shared:
            return
        if w in p.copies:
            share(p.copies[w])
        elif w in p.twins:
            share(p.twins[w])
        out.extend([f"private theorem built{w} : wordRow32 {w} ∈ realisedRows :=",
                    "  " + proof(p, w), ""])
        shared.add(w)

    for w in sorted(set(p.copies.values()) | set(p.twins.values())):
        share(w)
    for i in range(0, len(sources), 30):
        words, args = [], []
        for w in sources[i:i + 30]:
            term = f"built{w}" if w in shared else proof(p, w)
            words.append(w)
            if w in targets:
                words.append(targets[w])
                args.append(f"  withCap {term}\n    {CHECK} <|")
            else:
                args.append(f"  .cons {term} <|")
        part = f"part{len(parts)}"
        parts.append(part)
        lits = ",\n   ".join(", ".join(map(str, words[j:j + 6]))
                             for j in range(0, len(words), 6))
        out.extend([f"/-- Certified words, part {i // 30}. -/",
                    f"def {part} : List ℕ :=\n  [{lits}]", "",
                    f"theorem {part}_ok : AllRealised32 {part} :=", *args, "  .nil", ""])
    out += ["/-- All certified words. -/", "def words : List ℕ :=",
            "  " + " ++\n    ".join(parts), "", "theorem allRealised : AllRealised32 words :=",
            *[f"  {part}_ok.append <|" for part in parts[:-1]], f"  {parts[-1]}_ok", "",
            f"theorem lowerBound : {len(p.words())} ≤ realisedRows.ncard :=",
            f"  ReducedBuckets.lowerBound_of_checks allRealised {CHECK} {CHECK}",
            f"    {CHECK}", "", "assert_standard_axioms lowerBound", "",
            f"end {PREFIX}Compact", ""]
    return "\n".join(out)


def prune(lines: list[str], declarations: set[int], selected: set[int]) -> str:
    """Preserve namespace context and scoped options of the selected declarations."""
    out: list[str] = []
    options: list[str] = []
    for i in range(lines.index("@[expose] public section") + 1, len(lines)):
        line = lines[i]
        if i in declarations:
            if i in selected:
                out.extend(options)
                out.append(line)
            options = []
        elif line.startswith("set_option ") and line.endswith(" in"):
            options.append(line)
        elif line.startswith(("namespace ", "end ", "open ", "variable ", "set_option ")):
            out.append(line)
        elif line.startswith("  ") and out and out[-1].startswith("variable "):
            out.append(line)
        elif not line:
            if out and out[-1]:
                out.append("")
        elif not line.startswith("--"):
            raise ValueError(f"unindexed command at line {i + 1}: {line[:80]}")
    return "\n".join(out)


def group_literals(text: str) -> str:
    """Replace generated closed constructor trees with equivalent JSON literals."""
    def encode(m: re.Match[str]) -> str:
        prefix, tree = m.groups()
        literal = tree.replace("⟨", "[").replace("⟩", "]")
        json.loads(literal)  # Only the generator's literal fragment is supported.
        return f'{prefix}groupCert% "{literal}"'

    return re.sub(r"(def \w+ : (?:Pres|Derivation|Tietze) :=\s*)(⟨.*?⟩)(?=\n)",
                  encode, text, flags=re.S)


def reuse_upper_sets(text: str) -> str:
    """Reuse local transpose proofs when checking a clopen partition."""
    return re.sub(
        r"(theorem row\d+_partition : (w\d+)\.piecesOK \2Ups\s+row\d+Pieces = true :=)"
        r" by decide \+kernel",
        r"\1\n  Bool.and_intro (Bool.and_intro \2_ups (by decide +kernel)) (by decide +kernel)",
        text)


def column_checks(text: str) -> str:
    """Check transposes and explicit maps with packed column operations."""
    text = re.sub(r"(theorem w\d+_ups : w\d+\.upsOK w\d+Ups = true :=) by decide \+kernel",
                  r"\1\n  Code.upsOK_of_transposeOK (by decide +kernel)", text)

    def replace(m: re.Match[str]) -> str:
        rule, args, checks = m.groups()
        maps = 2 if rule == "AutomorphismsCommute" else 1
        # One range and one column check per map, plus the counterexample.
        assert checks.count(CHECK) == (3 if rule == "FixedPointProperty" else 3 * maps + 1)
        tail = f"\n      {CHECK} {CHECK}" * maps
        return f"Code.not_order{rule}_of_columns {args}{tail} {CHECK}"

    return re.sub(
        r"Code\.not_order(Rigid|AutomorphismFixedPointProperty|AutomorphismsCommute|"
        r"FixedPointProperty)_of_lists (\(g := \w+\)(?: \(k := \w+\))?)"
        r"((?:\s+\(by decide \+kernel\))+)", replace, text)


def extract(p: Plan) -> tuple[list[str], str]:
    """Read the Lean index from a previous build and slice back from the seed theorems."""
    src = doubles.DIRECTORY
    idx = src.parents[1] / ".lake/build/lib/lean/TopologyByExample/Wip"
    files: dict[str, list[str]] = {}
    spans: dict[str, tuple[str, range]] = {}
    deps: dict[str, set[str]] = {}
    order: list[str] = []
    imports: set[str] = set()

    def visit(module: str) -> None:
        if module in files:
            return
        name = module.split(".")[-1]
        files[module] = lines = (src / f"{name}.lean").read_text().splitlines()
        info = json.loads((idx / f"{name}.ilean").read_text())
        for line in lines:
            if line.startswith(("public import ", "import ")):
                child = line.split()[-1]
                if child.startswith(MODULE):
                    visit(child)
                else:
                    imports.add(line)
        order.append(module)
        for decl, (start, _, end, *_) in info["decls"].items():
            spans[decl] = module, range(start, end + 1)
            deps[decl] = set()
        refs = iter(info["references"])
        for key, ref in zip(refs, refs, strict=True):
            if key[0] == 0 and key[1].startswith(MODULE):
                for use in ref["usages"]:
                    if len(use) > 4 and use[4] in deps:
                        deps[use[4]].add(key[2])

    visit("TopologyByExample.Wip.FiniteT0" + doubles.BASE)
    used: set[str] = set()

    def require(decl: str) -> None:
        if decl in used:
            return
        used.add(decl)
        for dep in deps[decl]:
            require(dep)

    for source in p.direct.values():
        if source.namespace.startswith("Reduced"):
            require(PREFIX + row(source))
    require(PREFIX + "ReducedBuckets.lowerBound_of_checks")
    all_lines = {m: set() for m in order}
    selected = {m: set() for m in order}
    for decl, (module, span) in spans.items():
        all_lines[module].update(span)
        if decl in used:
            selected[module].update(span)
    return sorted(imports), "\n".join(
        prune(files[m], all_lines[m], selected[m]) for m in order if selected[m])


def generate(p: Plan, seeds: bool) -> str:
    if seeds:
        imports, body = extract(p)
        imports.append("public import TopologyByExample.Wip.FiniteT0FastPerm")
        # AsphericalFree and Aspherical.Acyclicity are now in scope together.
        body = body.replace("(acyclic_of_simplyConnected_aspherical ha)",
                            "(TopologyByExample.acyclic_of_simplyConnected_aspherical ha)")
        imports.append("import TopologyByExample.Wip.FiniteT0FastLiteral")
        body = group_literals(reuse_upper_sets(column_checks(body)))
    else:
        imports = ["public import TopologyByExample.Wip.FiniteT0" + doubles.BASE,
                   "public import " + MODULE + "Buckets"]
        body = ""
    return f"""/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{chr(10).join(imports)}
public import TopologyByExample.Wip.FiniteT0FastTwins
public import TopologyByExample.Wip.FiniteT0FastKlein
public import TopologyByExample.Wip.FiniteT0FastHigman
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finite space witnesses by composition

The {len(p.direct)} starting proofs yield {len(p.words())} rows by doubling,
taking disjoint sums and adjoining one or two maximal successors.

Generated by `tools/gen_finite_t0_compact.py` from the reduced witnesses.
The generator was written by Codex (OpenAI's AI model) using certificates by
Claude (Anthropic's AI model) and Codex, working under the direction of
David R. MacIver, who reviews this work and is responsible for it.
-/

@[expose] public section

{body}
{aggregate(p)}"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    parser.add_argument("--seeds", action="store_true",
                        help="include selected seed proofs instead of importing the old build")
    args = parser.parse_args()
    p = plan()
    args.output.write_text(generate(p, args.seeds))
    print(f"{len(p.direct)} seeds, {len(p.copies)} doubles, {len(p.pairs)} sums, "
          f"{len(p.twins)} twins, {len(p.caps)} caps, {len(p.words())} rows")


if __name__ == "__main__":
    main()
