"""Reconstruct Lean proofs for the signed triples, their faces and the CH examples.

The SAT solver used by audit.py is not part of the proof generator. Each propagation
step below is an application of a theorem to the same space throughout the proof.
"""

from argparse import ArgumentParser
from collections import Counter, defaultdict, deque
import csv
from dataclasses import dataclass, replace
from itertools import combinations
from pathlib import Path

from topology_by_example.conditional_lean import render_logic_pool, render_rules
from topology_by_example.construction_lean import (
    SharedProof, TRANSFER_INSTANCE_IMPORT, _with_induced_rules, small_copy_fact,
)
from baseline import add_baseline, baseline
from topology_by_example.content_lean import (
    _implication, _induced, _lit, _substitute_x, needed_hand_written_modules,
)
from topology_by_example.neighborhood import all_space_profiles


HERE = Path(__file__).resolve().parent
DEST = HERE.parents[1] / "lean" / "TopologyByExample" / "ForbiddenTriples"
NS = "TopologyByExample.ForbiddenTriples"
CH = "Cardinal.continuum.{0} = Cardinal.aleph 1"
CONDITIONAL = {"M2", "M3"}


def signed(p, value):
    return p if value else "~" + p


def opposite(p):
    return p[1:] if p.startswith("~") else "~" + p


def words(path):
    for line in (HERE / path).read_text().splitlines():
        key, *items = line.split()
        yield key, tuple(items)


@dataclass(frozen=True)
class Rule:
    name: str
    premises: tuple[str, ...]
    conclusion: str | None = None
    label: str = ""

    @property
    def forbidden(self):
        if self.conclusion:
            return (*self.premises, opposite(self.conclusion))
        return self.premises


class Theory:
    def __init__(self, content):
        self.content = content
        self.view, self.induced = _with_induced_rules(content)
        self.index = defaultdict(list)
        self.rules = {}
        self.used = {}
        for t in self.view.theorems.values():
            if t.kind != "implication" or t.status != "lean" or t.axioms:
                continue
            premises = tuple(signed(*lit) for lit in t.hypotheses)
            premises += tuple("?" + cid for _, cid in t.conditions)
            self.add(Rule(t.id, premises, signed(*t.conclusion) if t.conclusion else None))
        for cid, cond in content.conditions.items():
            for p, v in cond.implied_by:
                if p in content.properties:
                    self.add(Rule(f"condition.{cid}.{signed(p, v)}", (signed(p, v),), "?" + cid))
        counts = Counter()
        for label, bad in words("rules.txt"):
            counts[label] += 1
            self.add(Rule(f"{label.lower()}_{counts[label]}", bad, label=label))

    def add(self, rule):
        self.rules[rule.name] = rule
        for lit in rule.forbidden:
            self.index[lit].append(rule)

    def literal(self, token, x="X"):
        p = token.removeprefix("~")
        if p.startswith("?"):
            term = _substitute_x(self.content.conditions[p[1:]].lean, x)
            return term if p == token else f"¬ ({term})"
        return _lit(self.view, p, p == token, x)

    def tag(self, rule):
        if rule.label:
            return rule.name
        return self.used.setdefault(rule, f"imp{len(self.used) + 1:04}")

    def declarations(self):
        for rule, name in self.used.items():
            if rule.name in self.induced:
                lines = _induced(self.content, self.induced[rule.name])
            elif rule.name.startswith("condition."):
                cond = self.content.conditions[rule.conclusion[1:]]
                lines = ["example (X : Type u) [TopologicalSpace X] :",
                         f"    ({self.literal(rule.premises[0])}) → ({cond.lean}) :=",
                         f"    {cond.implied_by_proof}"]
            else:
                lines = _implication(self.view, self.view.theorems[rule.name])
            lines[0] = lines[0].replace("example ", f"theorem {name} ", 1)
            yield f"/-- Application of `{rule.name}`. -/\n@[nolint unusedArguments]\n" + "\n".join(lines)

    def propagate(self, seed, labels=None):
        """The first reason for a literal only uses previously justified literals."""
        known = dict.fromkeys(seed)
        queue = deque(known)
        while queue:
            for rule in self.index[queue.popleft()]:
                if rule.label and (rule.label in CONDITIONAL if labels is None else
                                   rule.label not in labels):
                    continue
                unproved = [i for i in rule.forbidden if i not in known]
                if not unproved:
                    return known, rule
                if len(unproved) == 1:
                    lit = opposite(unproved[0])
                    if lit not in known:
                        known[lit] = rule
                        queue.append(lit)
        return known, None


class Derivation:
    """Render just the dependency tree of the requested conclusion, sharing subproofs."""
    def __init__(self, theory, known, x, topology, initial):
        self.theory, self.known = theory, known
        self.x, self.topology = x, topology
        self.initial = initial
        self.terms = {}
        self.steps = []

    def prove(self, lit):
        if lit not in self.terms:
            rule = self.known[lit]
            if rule is None:
                self.terms[lit] = self.initial(lit)
            else:
                term = self.apply(rule, lit)
                name = f"d{len(self.steps)}"
                self.steps.append(f"  have {name} : {self.theory.literal(lit, self.x)} := {term}")
                self.terms[lit] = name
        return self.terms[lit]

    def apply(self, rule, goal=None):
        missing = opposite(goal) if goal else None
        args = ["hx" if p == missing else self.prove(p) for p in rule.premises]
        if rule.label in CONDITIONAL:
            args.insert(0, "hneg")
        tag = self.theory.tag(rule)
        # The cardinal lemmas do not take a topology. Generated canonical
        # adapters keep one even for pure cardinality statements.
        topology = "" if rule.label in {"C1", "M3"} else self.topology + " "
        term = f"(@{tag} ({self.x}) {topology}{' '.join(args)})"
        if goal is None or rule.conclusion != goal:
            if rule.conclusion:
                other = self.prove(opposite(rule.conclusion))
                term = f"{term} {other}" if rule.conclusion.startswith("~") else f"{other} {term}"
            if goal:
                wrap = "" if goal.startswith("~") else "Classical.byContradiction "
                term = f"{wrap}(fun hx ↦ {term})"
        return term


def targets():
    with (HERE / "triples.csv").open() as f:
        return list(csv.DictReader(f))


def triple(row):
    return tuple(row[k] for k in "abc")


def faces(rows):
    pairs = {}
    for row in rows:
        for key, pair in zip(("ab", "ac", "bc"), combinations(triple(row), 2)):
            ref = row[key].removeprefix("+")
            assert pairs.setdefault(pair, ref) == ref
    return pairs


def refutation(theory, row):
    seed, labels = triple(row), row["argument"].split()
    conditional = row["exclusion"] == "~ch"
    name = row["id"]
    args = {lit: f"h{i}" for i, lit in enumerate(seed)}
    binders = "".join(f"\n    ({args[p]} : {theory.literal(p)})" for p in seed)
    if conditional:
        binders = f"\n    (hneg : ¬ {CH})" + binders
    lines = [f"/-- {name} excludes `{' '.join(seed)}`" +
             (" under failure of CH." if conditional else ".") + " -/",
             f"theorem {name} (X : Type u) [t : TopologicalSpace X]{binders} : False := by"]

    if "M2" in labels:
        # Keep the full signed triple. Here already the size and manifold
        # conditions conflict under ¬CH, while the pair exists under CH.
        lines.insert(1, "@[nolint unusedArguments]")

    def finish(known, conflict, hypotheses, indent):
        proof = Derivation(theory, known, "X", "t", hypotheses.__getitem__)
        term = proof.apply(conflict)
        lines.extend(indent + step for step in proof.steps)
        lines.append(indent + "  exact " + term)

    known, conflict = theory.propagate(seed, labels)
    if conflict is not None:
        finish(known, conflict, args, "")
    else:
        # One complementary pair of branches is enough for the present set.
        for p in theory.content.properties:
            if p in known or opposite(p) in known:
                continue
            branches = [theory.propagate((*seed, v), labels) for v in (p, opposite(p))]
            if all(rule for _, rule in branches):
                lines.append(f"  by_cases hs : {theory.literal(p)}")
                for v, (k, r) in zip((p, opposite(p)), branches):
                    lines.append("  ·")
                    finish(k, r, {**args, v: "hs"}, "  ")
                break
        else:
            raise ValueError(f"Further proof search needed for {name}")
    lines.append(f"assert_standard_axioms {name}")
    return "\n".join(lines).replace("  ·\n    ", "  · ")


EXAMPLES = {
    "cantor-cube-omega-one": ("cube_pi",),
    "discrete-reals": ("discrete_reals_d",),
    "fortissimo-aleph-one": ("fortissimo_strategic_k",),
    "indiscrete-pair": ("indiscrete_pair_not_d", "indiscrete_pair_uniquelyHomogeneous"),
    "one-point-space": ("point_local", "point_one", "point_simple", "point_manifold"),
    "rationals": ("rationals_not_k_menger",),
    "real-line": ("real_local", "real_one", "real_simple", "real_manifold"),
    "sierpinski-space": ("sierpinski_d",),
}


def existence(theory, lits):
    return "∃ (X : Type) (_ : TopologicalSpace X), " + " ∧ ".join(
        f"({theory.literal(p)})" for p in lits)


def ch_example(row):
    return next((row[k] for k in ("ab", "ac", "bc") if row[k].endswith("@ch")), "real-line@ch")


def witnesses(theory, profiles, queries):
    prover = SharedProof(theory.view)
    extra = {s: dict(zip(lits, EXAMPLES[s], strict=True)) for s, lits in words("examples.txt")}
    statements = []
    for ref, group in queries:
        sid = ref.split("@")[0]
        conditional = ref.endswith("@ch")
        x = theory.view.spaces[sid].lean["type"]
        facts = {signed(*lit) for lit in profiles[sid].items()}
        facts.update(extra.get(sid, {}))
        if conditional:
            assert "cardinality-c" in facts
            facts.add("cardinality-aleph-one")
        known, conflict = theory.propagate(sorted(facts))
        if conflict:
            raise ValueError(f"Inconsistent seed for {sid}: {conflict}")

        def initial(lit):
            if conditional and lit == "cardinality-aleph-one":
                proof = prover.prove(sid, "cardinality-c")
                return f"(aleph_one_of_ch ({x}) hch {proof})"
            if lit in extra.get(sid, {}):
                return extra[sid][lit]
            return prover.prove(sid, lit.removeprefix("~"))

        for name, lits in group:
            proof = Derivation(theory, known, x, "inferInstance", initial)
            terms = [proof.prove(lit) for lit in lits]
            binder = f" (hch : {CH})" if conditional else ""
            carrier = f"({x})"
            # The ordinal subtypes here live one universe up. Transport each
            # signed fact to the same small homeomorphic copy of the carrier.
            if sid in {"dieudonne-plank", "second-limit-ordinal", "tychonoff-plank"}:
                proof.steps.extend([f"  let smallEquiv := (equivShrink.{{0}} {carrier}).symm",
                                    "  let := smallEquiv.topologicalSpace"])
                carrier = f"Shrink.{{0}} {carrier}"
                terms = [small_copy_fact(theory.view.properties[p.removeprefix("~")].lean_invariant,
                                         not p.startswith("~"), term)
                         for p, term in zip(lits, terms)]
            statements.append("\n".join([
                f"/-- `{ref}` realizes `{' '.join(lits)}`. -/",
                f"theorem {name}{binder} : {existence(theory, lits)} := by",
                *proof.steps,
                f"  exact ⟨{carrier}, inferInstance, {', '.join(terms)}⟩",
                f"assert_standard_axioms {name}",
            ]))

    induced = []
    for rule in sorted(prover.rules & theory.induced.keys()):
        lines = _induced(theory.content, theory.induced[rule])
        lines[0] = lines[0].replace("example ", f"private theorem «{rule}» ", 1)
        lines[0] = lines[0].replace("(X : Type u)", "{X : Type _}")
        induced.append("\n".join(lines))
    decls = [d.replace("theorem ", "private theorem ", 1) for d in prover.declarations]
    return "\n\n".join(induced + ["\n".join(render_rules(theory.view, prover.rules))] +
                       render_logic_pool(prover.logic_pool) + decls + statements)


def certificates(theory, rows, names):
    for r in rows:
        name, t = r["id"], triple(r)
        pairs = list(combinations(t, 2))
        statements = []
        for pair in pairs:
            clause = existence(theory, pair)
            if names[pair][1].endswith("@ch"):
                clause = f"{CH} → {clause}"
            statements.append(f"({clause})")
        body = " ∧\n    ".join(statements)
        proofs = ", ".join(names[p][0] for p in pairs)
        yield (f"/-- Each signed face of {name} is realizable, with CH where indicated. -/\n"
               f"theorem {name}_pairs :\n    {body} :=\n  ⟨{proofs}⟩\n"
               f"assert_standard_axioms {name}_pairs")
        if r["exclusion"] == "~ch":
            yield f"""/-- The full profile {name} occurs under CH and is excluded under its negation. -/
def {name}Split : Forcing.SplitByConsistentHypotheses
    ({existence(theory, t)}) where
  pos := {CH}
  neg := ¬ {CH}
  posConsistent := Forcing.chIndependentOfZFC.toConsistentWithZFC
  negConsistent := Forcing.chIndependentOfZFC.consistentNot
  of_pos := {name}_example
  not_of_neg := by
    rintro hn ⟨X, t, ha, hb, hc⟩
    exact @{name} X t hn ha hb hc
assert_standard_axioms {name}Split"""


def module(title, imports, body):
    header = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

"""
    header += "\n".join("public import " + m for m in sorted(set(imports)))
    return header + f"""

/-!
# {title}

Generated by `notes/forbidden-triples/generate.py`. Edit the input and regenerate.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

-- The generator spells out every property and retains uniform template binders.
set_option linter.style.longLine false
set_option linter.style.whitespace false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.style.nameCheck false
set_option maxRecDepth 10000

universe u

open Set Filter Topology Cardinal

namespace {NS}

{body}

end {NS}
"""


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    add_baseline(parser)
    args = parser.parse_args()
    with baseline(args.baseline) as (content, _):
        generate(content, check=args.check)


def generate(content, *, check):
    # Pin the quantified order on carriers that already have an ambient order.
    prop = content.properties["complete-linearly-orderable"]
    content.properties[prop.id] = replace(
        prop, lean="∃ o : CompleteLinearOrder X, "
        "@OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder")
    theory = Theory(content)
    rows = targets()
    pairs = faces(rows)
    names = {p: (f"face{i:04}", ref) for i, (p, ref) in enumerate(sorted(pairs.items()), 1)}
    by_space = defaultdict(list)
    for pair, (tag, ref) in names.items():
        by_space[ref].append((tag, pair))
    for r in rows:
        if r["exclusion"] == "~ch":
            by_space[ch_example(r)].append((r["id"] + "_example", triple(r)))
    exclusions = [refutation(theory, r) for r in rows]
    profiles = all_space_profiles(content)
    chunks = {}
    # Spread the most used spaces across modules, keeping each carrier together.
    groups = sorted(by_space.items(), key=lambda pair: (-len(pair[1]), pair[0]))
    for i in range(8):
        chunks[f"Witness{i}"] = witnesses(theory, profiles, groups[i::8])
    exports = {}
    modules = [NS + "." + f.stem for f in sorted(DEST.glob("*.lean"))]
    shared = "\n\n".join(theory.declarations())
    base = ["TopologyByExample.Prelude", "TopologyByExample.Crosswalk.AssertDecl",
            "TopologyByExample.Theorems.SmallClasses"]
    exports["Rules"] = module("Implications used in the triple proofs",
                              base + modules + needed_hand_written_modules(shared + "\n".join(exclusions)), shared)
    rules = NS + ".Generated.Rules"
    for i in range(4):
        body = "\n\n".join(exclusions[i * 225:(i + 1) * 225])
        exports[f"Exclusions{i}"] = module(f"Forbidden triples, part {i + 1}", [rules], body)
    for tag, body in chunks.items():
        exports[tag] = module("Realizations of the signed pairs",
                              [rules, TRANSFER_INSTANCE_IMPORT] + needed_hand_written_modules(body), body)
    deps = [NS + ".Generated." + tag for tag in exports if tag != "Rules"]
    exports["Sharpness"] = module("Pair witnesses and consistency hypotheses",
                                  ["TopologyByExample.Axioms.Independence.CH", *deps],
                                  "\n\n".join(certificates(theory, rows, names)))
    if not check:
        (DEST / "Generated").mkdir(exist_ok=True)
    for tag, text in exports.items():
        path = DEST / "Generated" / f"{tag}.lean"
        if check:
            if path.read_text() != text:
                raise ValueError(f"Stale generated proof: {path}")
        else:
            path.write_text(text)
    print(f"{len(rows)} exclusions, {len(names)} pairs, {len(theory.used)} implication templates")


if __name__ == "__main__":
    main()
