"""Submit original claims as data to a fixed verifier of the compiled library.

The only Lean fragments in the input are expressions supplied by the records
themselves. Connectives, signs, subjects, arguments and binders are separate
fields. Derived cases and study projections belong to the Python tests.
"""

from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
import json
import re
import subprocess
from pathlib import Path
import tempfile

from . import cardinals as cf, compact_profiles, reuse_evidence, universes
from .finite_profiles import finite_t0_claims
from .content import load_content, space_requirements
from .content_lean import (
    required_axiom_name,
    FAMILY_CLASS_RE,
    slice_clauses,
    slice_lean_name,
)
from .mathlib_crosswalk import (
    CLASS_EXPR_RE,
    LEAN_DIR,
    load_mathlib_crosswalk,
    _all_decls,
)


def claim(label, variables, target, proof, args=()):
    if not proof:
        raise ValueError(f"missing proof for {label}")
    return dict(label=label, vars=variables, target=target, proof=proof, args=args)


def declaration(name, *metadata):
    return claim(name, [], None, name, metadata)


def spaces(n=1, level="Type u"):
    return [
        v
        for x in "XY"[:n]
        for v in (
            ["hyp", x, level],
            ["inst", "t" if x == "X" else "ty", ["topology", x]],
        )
    ]


def sign(value, term):
    return term if value else ["not", term]


def prop(template, x="X", value=True):
    return sign(value, ["at", template, x] if x != "X" else template)


def chain(kind, items, default=None):
    xs = list(items)
    result = xs.pop() if default is None else default
    for x in reversed(xs):
        result = [kind, x, result]
    return result


def premise(name, template, subject="X", value=True, classes=CLASS_EXPR_RE):
    role = "inst" if value and classes.match(template) else "hyp"
    return [role, name, prop(template, subject, value)]


def evidence(label, variables, target, record, args=()):
    direct = record.lean_proof
    if direct or record.lean == "instance":
        return claim(label, variables, target, direct or "inferInstance")
    return claim(label, variables, target, record.lean, args)


def required(c, sid):
    return [
        ["hyp", required_axiom_name(a), axiom(c, a)] for a in space_requirements(c, sid)
    ]


def axiom(c, lit):
    return sign(not lit.startswith("~"), c.axioms[lit.lstrip("~")].lean)


def direct(c):
    for p in c.properties.values():
        if p.lean:
            yield claim(p.id, spaces(), "Prop", p.lean)
            if p.lean_invariant:
                binders = spaces() + [
                    ["hyp", "Y", "Type v"],
                    ["inst", "ty", ["topology", "Y"]],
                    ["hyp", "e", ["equiv", "X", "Y"]],
                ]
                yield claim(
                    p.id + "/invariance",
                    binders,
                    ["iff", p.lean, prop(p.lean, "Y")],
                    p.lean_invariant,
                    ["e"],
                )
        if p.definition_note:
            for name in p.definition_note.lean:
                yield declaration(name)
    for a in c.axioms.values():
        if a.lean:
            yield claim(a.id, [], "Prop", a.lean)
    for cond in c.conditions.values():
        for pid, value in cond.implied_by:
            yield claim(
                f"{pid}/{cond.id}",
                spaces(),
                ["implies", sign(value, c.properties[pid].lean), cond.lean],
                cond.implied_by_proof,
            )
    for op in c.operators.values():
        if op.lean:
            yield claim(
                op.id, spaces(op.arity), ["topology", ["op", op.lean]], "inferInstance"
            )
    for problem in c.open_problems.values():
        for record in problem.lean:
            yield declaration(record.declaration)


def finite_sum_claims(c):
    """Bind the selection lemmas to the predicates and construction used in scoring."""
    from .cube_recipes import GROUP_AXES

    projection = "TopologyByExample.IndependentProjection."
    for name in ("finiteClopens_of_preconnected", "finiteClopens_of_finite", "finiteClopens_sum",
                 "finiteClopens_of_fg", "finiteClopens_of_euler", "finiteClopens_of_noetherian",
                 "finiteClopens_of_pseudocompact_openComponents", "finitelyManyOrbits_sum_iff",
                 "compactOpenHomeoGroup_sum_iff", "Admissible.self", "Admissible.sum",
                 "Admissible.compactOpenHomeoGroup_sum_iff", "discreteProdSum"):
        yield declaration(projection + name)
    hfpp = "TopologyByExample.HomeomorphismFixedPointProperty"
    for side, factor in (("left", "X"), ("right", "Y")):
        name = projection + "MarkerAvoids.prod_" + side
        binders = spaces(2, level="Type") + [
            ["hyp", "M", "Type"],
            ["inst", "tm", ["topology", "M"]],
            ["inst", "hm", f"{hfpp} M"],
            ["inst", "hc", f"ConnectedSpace {factor}"],
            ["hyp", "h", ["not", f"{hfpp} {factor}"]],
        ]
        yield claim(name, binders, projection + "MarkerAvoids M (X × Y)", name, ["h"])
    namespace = projection + "SumCoordinates."
    yield declaration("TopologyByExample.HomeoGroups.GroupAxis.Free.card_le_four")
    yield declaration("TopologyByExample.HomeoGroups.GroupAxis.extension_le_thirty")
    for pid, axis in GROUP_AXES.items():
        holds = f"TopologyByExample.HomeoGroups.GroupAxis.holds X .{axis}"
        yield claim(f"group-axis/{pid}", spaces(level="Type"),
                    ["iff", c.properties[pid].lean, holds], "Iff.rfl")
    for name in ("realise_without_hfpp", "realise_with_hfpp",
                 "markedProfiles_eq_univ", "ncard_markedProfiles", "realise_marked_euler",
                 "realise_euler_without_hfpp", "realise_unmarked_signed", "realise_marked_avoiding",
                 "realise_marked_signed", "realise_marked_euler_of_basis", "realise_group_profile"):
        yield declaration(namespace + name)
    # The corrections in finite_sums._euler_cases are chosen by id.
    carrier = {sid: f"({c.spaces[sid].lean['type']})"
               for sid in ("one-point-space", "unit-interval", "sphere", "figure-eight")}
    for label, space, value, name in (
        ("one-point-space", carrier["one-point-space"], "1", "hasEuler_unit"),
        ("unit-interval", carrier["unit-interval"], "1", "hasEuler_interval"),
        ("figure-eight", carrier["figure-eight"], "(-1)", "hasEuler_figureEight"),
        ("sphere-and-figure-eight", f"({carrier['sphere']} ⊕ {carrier['figure-eight']})", "1",
         "hasEuler_sphere_figureEight"),
    ):
        yield claim(f"finite-sum/euler/{label}", [],
                    f"{projection}HasEuler {space} {value}", projection + name)
    for pid, meaning in (
        ("empty-space-property", "IsEmpty X"),
        ("subsingleton", "Subsingleton X"),
        ("finite", "Finite X"),
        ("discrete", "DiscreteTopology X"),
        ("finitely-generated-homology", "TopologyByExample.FinitelyGeneratedHomologySpace X"),
        ("euler-characteristic-zero", "TopologyByExample.EulerCharacteristicZeroSpace X"),
        ("noetherian", "TopologicalSpace.NoetherianSpace X"),
        ("pseudocompact", "TopologyByExample.PseudocompactSpace X"),
        ("open-components", "TopologyByExample.LocalHomotopy.OpenComponents X"),
        ("finitely-many-orbits", "TopologyByExample.FinitelyManyOrbitsSpace X"),
        ("compact-open-homeo-group", "TopologyByExample.CompactOpenHomeoGroup X"),
        ("connected", "PreconnectedSpace X"),
        ("totally-disconnected", "TotallyDisconnectedSpace X"),
        ("homeomorphism-fixed-point-property", "TopologyByExample.HomeomorphismFixedPointProperty X"),
    ):
        yield claim(f"finite-sum/{pid}", spaces(level="Type"),
                    ["iff", c.properties[pid].lean, meaning], "Iff.rfl")
    if c.operators["sum"].lean != "{arg1} ⊕ {arg2}":
        raise ValueError("finite sums require the topological disjoint sum")
    if c.operators["product"].lean != "{arg1} × {arg2}":
        raise ValueError("product suppliers require the topological product")


def profile_families(c):
    """Check each coordinate, individual input and the common realisation rule."""
    def apply(fn, *args):
        for arg in args:
            fn = ["apply", fn, arg]
        return fn

    def labels(indices):
        result = "List.nil"
        for i in reversed(indices):
            result = apply("List.cons", str(i), result)
        return result

    for family in c.profile_families.values():
        for i, (pid, _) in enumerate(family.initial):
            target = ["iff", apply(family.property_lean, "X", str(i)), c.properties[pid].lean]
            yield claim(f"{family.id}/{pid}", spaces(level="Type"), target, "Iff.rfl")
        negative = [i for i, (_, sign) in enumerate(family.initial, 1) if not sign]
        target = apply("TopologyByExample.UnionProfileFamily", str(len(family.initial)),
                       family.property_lean, family.seed_lean, labels(negative), labels(family.fixed))
        yield claim(f"{family.id}/realise", [], target, family.realise_lean)
        for g in family.generators:
            target = apply(family.seed_lean, labels(g.changes))
            if g.axiom:
                target = ["implies", axiom(c, g.axiom), target]
            yield claim(f"{family.id}/{g.lean}", [], target, g.lean)


def decisions(c):
    from .slices import Open, Refuted, decide_all, except_rows

    for study in c.slices.values():
        if not study.lean:
            continue
        ns = "TopologyByExample.Slices." + slice_lean_name(study)
        n = len(study.properties)
        for i, pid in enumerate(study.properties):
            field = ["coordinate", ns + ".prop", i]
            yield claim(
                f"{study.id}/{pid}",
                spaces(),
                ["iff", field, c.properties[pid].lean],
                "Iff.rfl",
            )
        outcomes = decide_all(c, study)
        upper = sum(not isinstance(o, Refuted) for o in outcomes)
        opened = [i for i, o in enumerate(outcomes) if isinstance(o, Open)]
        holes = ns + ".openRows" if opened else ""
        correct = ["study", ns, n, "except" if holes else study.combine, holes]
        yield claim(study.id + "/correctness", [], correct, study.lean["correctness"])

        def bounds(hypotheses, excluded, rows, complete, count):
            premises = [axiom(c, a) for a in hypotheses]
            goal = ["study", ns, n, "partial" if excluded else "complete", excluded]
            yield claim(complete, [], chain("implies", premises, goal), complete)
            if count:
                goal = ["study", ns, n, "count", excluded, upper - len(rows), upper]
                yield claim(count, [], chain("implies", premises, goal), count)

        yield from bounds(
            [], holes, opened, study.lean["completeness"], study.lean.get("count")
        )
        for result in study.conditional:
            yield from bounds(
                result.axioms,
                result.except_lean or "",
                except_rows(study, result, opened),
                result.completeness,
                result.count,
            )


def exchanges(c):
    """The constructions that do not depend on the order of their arguments. With the invariance of
    the properties of the result, these give the exchange of every law with ``exchange: true``."""
    for op in c.operators.values():
        if op.exchange:
            swapped = op.lean.replace("{arg1}", "Y").replace("{arg2}", "X")
            yield claim(
                op.id + "/exchange",
                spaces(2),
                ["homeo", ["op", op.lean], swapped],
                op.exchange,
            )


def laws(c):
    yield from exchanges(c)
    for t in c.theorems.values():
        if t.status != "lean":
            continue
        if t.kind == "general":
            if t.axiom_implication:
                source, target = t.axiom_implication
                yield claim(
                    t.id, [], ["implies", axiom(c, source), axiom(c, target)], t.lean
                )
            else:
                yield declaration(t.lean)
            continue
        ax = [["hyp", f"a{i}", axiom(c, lit)] for i, lit in enumerate(t.axioms, 1)]
        args = [a[1] for a in ax]
        op = c.operators[t.operator] if t.kind == "transfer" else None
        base = spaces(op.arity if op else 1) + ax
        terms = {
            None: "X",
            "arg1": "X",
            "arg2": "Y",
            "result": ["op", op.lean] if op else "X",
        }
        conditions = [
            premise(f"c{i}", c.conditions[cid].lean, terms[r])
            for i, (r, cid) in enumerate(t.stated_conditions, 1)
        ]
        if not op:
            hs = [
                premise(f"h{i}", c.properties[p].lean, value=v)
                for i, (p, v) in enumerate(t.hypotheses, 1)
            ] + conditions
            if t.kind == "characterisation":
                goal = chain(
                    "or", (["homeo", "X", c.spaces[s].lean["type"]] for s in t.spaces)
                )
                args.append("@X")
            else:
                goal = (
                    sign(t.conclusion[1], c.properties[t.conclusion[0]].lean)
                    if t.conclusion
                    else "False"
                )
            args.extend(h[1] for h in hs if h[0] == "hyp")
            yield evidence(t.id, base + hs, goal, t, args)
            continue
        if t.rule in ("iff-all", "all-implies"):
            pred = c.properties[t.rule_property].lean
            xs = list("XY"[: op.arity])
            result = prop(pred, terms["result"])
            hs = [premise(f"h{i}", pred, x) for i, x in enumerate(xs, 1)]
            if t.rule == "iff-all":
                goal = ["iff", result, chain("and", (prop(pred, x) for x in xs))]
                if t.forward_lean:
                    fwd = (
                        "inferInstance"
                        if t.forward_lean == "instance"
                        else t.forward_lean
                    )
                    yield claim(
                        t.id + "/forward",
                        base + hs,
                        result,
                        fwd,
                        []
                        if fwd == "inferInstance"
                        else args + [h[1] for h in hs if h[0] == "hyp"],
                    )
            else:
                conditions += hs
                goal = result
        else:

            def clause(lits):
                neg, pos = [], []
                for role, p, v in lits:
                    (pos if v else neg).append(prop(c.properties[p].lean, terms[role]))
                return chain("implies", neg, chain("or", pos) if pos else "False")

            goal = chain("and", map(clause, t.stated_clauses))
        yield evidence(t.id, base + conditions, goal, t, args)


def facts(c):
    for sid, sp in c.spaces.items():
        if not sp.lean:
            continue
        ty, params = sp.lean["type"], required(c, sid)
        yield claim(sid, params, ["topology", ty], "inferInstance")
        for pid, v in sp.values.items():
            expr = c.properties[pid].lean
            if v.value == "independent":
                for i, cs in enumerate(v.cases, 1):
                    if cs.status == "lean":
                        target = chain(
                            "implies",
                            (axiom(c, a) for a in cs.axioms),
                            prop(expr, ty, cs.value),
                        )
                        yield evidence(f"{sid}/{pid}/{i}", params, target, cs)
            elif v.status == "lean":
                yield evidence(
                    f"{sid}/{pid}", params, prop(expr, ty, v.value == "true"), v
                )
        for cid, sc in sp.conditions.items():
            if sc.status == "lean":
                yield evidence(
                    f"{sid}/?{cid}", params, prop(c.conditions[cid].lean, ty), sc
                )
        for result in sp.results.values():
            if result.status == "lean":
                yield declaration(result.lean)


def families(c):

    for f in c.families.values():
        if not f.lean:
            continue
        params = [f.lean["binders"]]
        space = f.lean["space"]
        yield claim(f.id, params, ["topology", space], "inferInstance")

        def cond(k):
            return premise(
                "h_" + k.replace("-", "_"),
                f.conditions[k].lean,
                classes=FAMILY_CLASS_RE,
            )

        for cid, fc in f.conditions.items():
            for y in fc.implies:
                yield claim(
                    f"{f.id}/{cid}/{y}",
                    params + [cond(cid)],
                    f.conditions[y].lean,
                    fc.implies_proof or "inferInstance",
                )
        for v in f.values.values():
            if v.status != "lean":
                continue
            hs = [cond(k) for k in v.when]
            target = (
                prop(c.properties[v.property].lean, space, v.value)
                if v.property
                else prop(c.conditions[v.condition].lean, space)
            )
            yield evidence(
                v.key, params + hs, target, v, [h[1] for h in hs if h[0] == "hyp"]
            )
        for result in f.results.values():
            if result.status == "lean":
                yield declaration(result.lean)
    for sid, sp in c.spaces.items():
        if not sp.family or not (f := c.families[sp.family]).lean:
            continue

        def at_member(expr):
            for k, v in sp.witness.items():
                expr = ["assign", expr, k, v]
            return expr

        for inst in re.findall(r"\[([^\]]+)\]", f.lean["binders"]):
            yield claim(
                sid,
                required(c, sid),
                at_member(inst.split(":", 1)[-1].strip()),
                "inferInstance",
            )
        for cid in sp.hypothesis:
            yield claim(
                f"{sid}/{cid}",
                required(c, sid),
                at_member(f.conditions[cid].lean),
                sp.witness_proofs.get(cid, "inferInstance"),
            )


def crosswalk(cw):
    for name, d in _all_decls(cw).items():
        yield declaration(name, d.kind, d.module)
    for pid, p in cw.properties.items():
        if p.expression:
            yield claim(pid, spaces(), "Prop", p.expression)
            for f in p.equivalent_forms:
                yield claim(pid, spaces(), ["iff", p.expression, f.expression], f.proof)
    for imp in cw.implications:
        if imp.checked == "name-only":
            continue
        hs = [
            premise(f"h{i}", cw.properties[p].expression)
            for i, p in enumerate(imp.hypotheses, 1)
        ]
        goal = cw.properties[imp.conclusion].expression
        variables = spaces() + hs + list(imp.side_conditions)
        yield claim(
            imp.declaration,
            variables,
            sign(not imp.conclusion_negated, goal),
            imp.proof or imp.declaration,
        )
        if (
            imp.kind == "instance"
            and imp.instance_search
            and not imp.conclusion_negated
            and all(h[0] == "inst" for h in hs)
            and all(x.startswith("[") for x in imp.side_conditions)
            and CLASS_EXPR_RE.match(goal)
        ):
            yield claim(imp.declaration, variables, goal, "inferInstance")
    for k, sp in cw.spaces.items():
        for r in sp.realisations:
            if r.library != "Mathlib":
                continue
            vs = spaces()
            ty = r.lean
            if r.topology:
                vs = [["hyp", "X", "Type u"]]
                yield claim(str(k), vs, ["topology", ty], r.topology)
            else:
                yield claim(str(k), vs, "Type _", ty)
            for f in r.facts:
                goal = prop(cw.properties[f.property].expression, ty, f.holds)
                if r.topology:
                    goal = ["local", ty, r.topology, goal]
                yield claim(
                    f"{k}/{f.property}",
                    vs + list(f.hypotheses),
                    goal,
                    f.proof or "inferInstance",
                )


EXPRESSIONS = {
    "aleph2": "Cardinal.aleph 2",
    "alephOmega": "Cardinal.aleph Ordinal.omega0",
    "alephOmegaSucc": "Order.succ (Cardinal.aleph Ordinal.omega0)",
    "doublePower": "2 ^ ((2 : Cardinal) ^ 𝔠)",
    "doublePowerOne": "2 ^ ((2 : Cardinal) ^ ℵ₁)",
    "succC": "Order.succ 𝔠",
    "cofContinuum": "(𝔠 : Cardinal.{0}).ord.cof",
    "logPower": cf.STANDARD + "logPower",
    "sepCountable": cf.STANDARD + "countableSeparation ℝ",
    "tower": "TopologyByExample.towerNumber",
    "bounding": cf.CHARACTERISTICS + "boundingNumber",
    "boundingStar": cf.STANDARD + "boundingStar",
    "densityZeroCof": cf.STANDARD + "densityZeroCof",
    "ordinalFanCof": cf.STANDARD + "ordinalFanCof",
    "dominating": cf.CHARACTERISTICS + "dominatingNumber",
    "dominatingReal": cf.STANDARD + "dominatingReal",
    "uniformWeight": "max 𝔠 " + cf.STANDARD + "uniformCharacter",
    "dominatingOne": cf.STANDARD + "dominatingOne",
    "hyperCharacter": cf.STANDARD + "hyperCharacter",
    "uniformCharacter": cf.STANDARD + "uniformCharacter",
}


def endpoint(key, subject="X"):
    if key.startswith("2^"):
        return ["apply", ["apply", "HPow.hPow", ["cardinal", "2"]], endpoint(key[2:], subject)]
    if match := re.fullmatch(r"max\((\w+),(\w+)\)", key):
        a, b = match.groups()
        return ["apply", ["apply", "max", endpoint(a, subject)], endpoint(b, subject)]
    if key in cf.CONSTANTS:
        return ["cardinal", EXPRESSIONS.get(key, cf.CONSTANTS[key])]
    return ["apply", "Cardinal.mk" if key == "size" else cf.NS + key, subject]


def order(c):
    for pid, b in cf.BRIDGES.items():
        vs = spaces()
        if b.domain:
            vs.append(["inst", "domain", c.properties[b.domain].lean])
        relation = [b.op, endpoint(b.left), endpoint(b.right)]
        yield claim(pid, vs, ["iff", relation, c.properties[pid].lean], b.proof)
    for r in (*cf.RULES, *cf.MAX_RULES, *cf.POWER_RULES):
        fixed = bool({r.left, r.right}.intersection(cf.FIXED))
        vs = spaces(level="Type" if fixed else "Type u")
        vs.extend(premise(f"guard{i}", c.properties[g.removeprefix("~")].lean,
                          value=not g.startswith("~")) for i, g in enumerate(r.guards))
        vs.extend(
            ["hyp", f"h{i}", ["≤", endpoint(a), endpoint(b)]]
            for i, (a, b) in enumerate(r.needs)
        )
        args = [v[1] for v in vs[2:] if v[0] == "hyp"]
        yield claim(
            r.theorem,
            vs,
            ["≤", endpoint(r.left), endpoint(r.right)],
            cf.NS + r.theorem,
            args or ["X"],
        )
    for lo, hi, theorem in cf.ALEPH_BOUNDS:
        yield claim(f"{lo}/{hi}", [], ["<", endpoint(lo), endpoint(hi)], theorem)
    for k, (lo, hi, lower, upper) in cf.INTERVALS.items():
        yield claim(k, [], ["≤", endpoint(lo), endpoint(k)], lower)
        yield claim(
            k,
            [],
            ["≤", endpoint(k), endpoint(hi)],
            upper,
            ["_"] if k == "cofContinuum" else [],
        )
    yield from computation_claims(c)


def computation_claims(c):
    """Check the direct cardinal computations in each space's hypothesis context."""
    for sid, items in cf.read_computations(c).items():
        ty = c.spaces[sid].lean["type"]
        assumptions = required(c, sid)
        for a, op, b, proof in items:
            yield claim(
                f"{sid}/{a}/{b}",
                assumptions,
                [op, endpoint(a, ty), endpoint(b, ty)],
                proof,
                [v[1] for v in assumptions],
            )
    for sid, entry in cf.finite_profiles(c).items():
        goal = ["apply", cf.NS + "Unfloored.Profile", c.spaces[sid].lean["type"]]
        for param in entry.parameters:
            goal = ["apply", goal, str(param)]
        yield claim(sid, [], goal, entry.theorem)


def modules(cw):
    topics = ("Spaces", "Theorems", "Axioms", "Operators")
    imports = {"TopologyByExample", "TopologyByExample.Crosswalk.AssertDecl"}
    imports.update(
        ".".join(p.relative_to(LEAN_DIR).with_suffix("").parts)
        for topic in topics
        for p in (LEAN_DIR / "TopologyByExample" / topic).rglob("*.lean")
    )
    imports.update(
        d.module for d in _all_decls(cw).values() if d.module.startswith("Mathlib.")
    )
    imports.update(
        r.module
        for s in cw.spaces.values()
        for r in s.realisations
        if r.library == "Mathlib" and r.module and r.module.startswith("Mathlib.")
    )
    return sorted(imports)


def universe_rule_modules():
    """Open-problem proofs of implications used in the universe table."""
    base = "TopologyByExample.OpenProblems.Resolved"
    folder = LEAN_DIR / "TopologyByExample/OpenProblems/Resolved/UniverseProperties"
    yield from (f"{base}.UniverseProperties.{p.stem}" for p in sorted(folder.glob("*.lean")))
    yield f"{base}.CoherentNormality.Paracompact"
    yield f"{base}.SubOstaszewski.Filling"
    yield f"{base}.InternalForms.SelectiveUltrafilter"
    yield f"{base}.InternalForms.StrongConesIn"
    yield f"{base}.InternalForms.WeakDiamond"
    yield f"{base}.LindelofCones.ConesUniv"
    yield f"{base}.LindelofCones.LaddersUniv"


def _olean_exists(mod: str, lean_dir: Path = LEAN_DIR) -> bool:
    if mod.startswith("Mathlib."):
        return True
    rel = Path(*mod.split(".")).with_suffix(".olean")
    return (lean_dir / ".lake" / "build" / "lib" / "lean" / rel).is_file()


def probe_passed_indices(checks, imports, lean_dir=LEAN_DIR) -> list[int]:
    """Return 0-based indices of claims that kernel-typecheck in ``imports``."""
    if not checks or not imports:
        return []
    with tempfile.TemporaryDirectory() as tmp:
        data, modules_file = Path(tmp) / "claims.json", Path(tmp) / "modules.json"
        data.write_text(json.dumps(checks, ensure_ascii=False))
        modules_file.write_text(json.dumps(sorted(imports)))
        result = subprocess.run(
            [
                "lake",
                "env",
                "lean",
                "--run",
                "../tools/check_catalogue.lean",
                data,
                modules_file,
                "probe-indices",
            ],
            cwd=lean_dir,
            text=True,
            check=True,
            stdout=subprocess.PIPE,
        )
    lines = [ln.strip() for ln in (result.stdout or "").splitlines() if ln.strip()]
    return [int(i) for i in json.loads(lines[-1])] if lines else []


def run_checks(checks, imports, mode="check", lean_dir=LEAN_DIR):
    """Check all records, return successful probe IDs, or read an expression index."""
    if mode not in {"check", "probe", "terms"}:
        raise ValueError(f"unknown check mode {mode}")
    if not checks:
        return {}
    with tempfile.TemporaryDirectory() as tmp:
        data, modules_file = Path(tmp) / "claims.json", Path(tmp) / "modules.json"
        data.write_text(json.dumps(checks, ensure_ascii=False))
        modules_file.write_text(json.dumps(sorted(imports)))
        result = subprocess.run(
            [
                "lake",
                "env",
                "lean",
                "--run",
                "../tools/check_catalogue.lean",
                data,
                modules_file,
                mode,
            ],
            cwd=lean_dir,
            text=True,
            check=True,
            stdout=subprocess.PIPE if mode != "check" else None,
        )
    return dict(json.loads(line) for line in (result.stdout or "").splitlines())


def dense_inputs(content, study):
    """Compare exact clause and leaf indices, including the priority of refutations."""
    from .slices import Open, Refuted, Witness, base_rows, decide_all, except_rows

    def bits(word):
        return [bool(word & (1 << i)) for i in range(len(study.properties))]

    def leaves(expr):
        if isinstance(expr, str):
            return [study.base_spaces.index(expr)]
        op, args = expr
        if op != study.combine or len(args) != 2:
            raise ValueError(f"{study.id}: unexpected construction {op}")
        return [leaf for arg in args for leaf in leaves(arg)]

    clauses = slice_clauses(content, study)
    indices = {clause.id: i for i, (clause, _, _) in enumerate(clauses)}
    rows = base_rows(content, study)
    outcomes, holes = [], []
    for i, result in enumerate(decide_all(content, study)):
        if isinstance(result, Open):
            outcomes.append(None)
            holes.append(i)
        elif isinstance(result, Refuted):
            outcomes.append(indices[result.theorem])
        elif isinstance(result, Witness):
            outcomes.append(leaves(result.expression))
        else:
            raise ValueError(f"{study.id}: unexpected outcome {result}")
    exclusions = {
        tuple(except_rows(study, r, holes)) for r in study.conditional if r.except_lean
    }
    if len(exclusions) > 1:
        raise ValueError(f"{study.id}: export each distinct conditional exception list")
    return {
        "clauses": [[hs, goal] for _, hs, goal in clauses],
        "bases": [bits(rows[k]) for k in study.base_spaces],
        "top": study.base_spaces.index(study.top_space),
        "open": list(map(bits, holes)),
        "outcomes": outcomes,
        "exceptions": list(map(bits, next(iter(exclusions), ()))),
    }


def check_dense_data(expected_data, snapshots):
    if expected_data.keys() != snapshots.keys():
        raise ValueError(
            f"Missing or extra studies: {expected_data.keys() ^ snapshots.keys()}"
        )
    count = 0
    for name, data in expected_data.items():
        for field, value in data.items():
            actual = snapshots[name][field]
            if field in {"open", "exceptions"}:
                actual, value = sorted(actual), sorted(value)
            if actual != value:
                raise ValueError(f"{name}: {field} differ between Lean and Python")
        count += len(data["outcomes"])
    print(f"Compared {count} decisions across {len(expected_data)} studies")


def check_dense(content, snapshots):
    expected = {slice_lean_name(s): dense_inputs(content, s) for s in content.slices.values() if s.lean}
    check_dense_data(expected, snapshots)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sections = {
        "properties": direct,
        "decisions": decisions,
        "cardinals": order,
        "theorems": laws,
        "spaces": facts,
        "families": families,
        "profile-families": profile_families,
        "profile-evidence": reuse_evidence.claims,
        "finite-sum": finite_sum_claims,
        "finite-t0": finite_t0_claims,
        "compact-inputs": compact_profiles.claims,
        "universe-profiles": universes.profile_claims,
        "universe-interpretations": universes.interpretation_claims,
        "universe-rules": universes.rule_claims,
        "universe-joint": universes.joint_claims,
        "crosswalk": crosswalk,
    }
    parser.add_argument("sections", nargs="*")
    parser.add_argument("--only")
    parser.add_argument("--json", action="store_true")
    parser.add_argument("--study-inputs-json", type=Path, default=None)
    parser.add_argument("--dump-payload", type=Path, default=None)
    parser.add_argument("--use-payload", type=Path, default=None)
    parser.add_argument("--incremental-state", type=Path, default=None)
    parser.add_argument("--final", action="store_true")
    args = parser.parse_args()
    for part in args.sections:
        if part not in sections:
            parser.error(f"unknown section {part}")
    if args.use_payload is not None:
        payload = json.loads(args.use_payload.read_text(encoding="utf-8"))
        checks = payload["checks"]
        mods = payload["modules"]
        expected_dense = payload.get("dense")
    else:
        c = load_content(study_manifests=False)
        cw = load_mathlib_crosswalk()
        if c.problems or cw.problems:
            parser.error("\n".join([*c.problems, *cw.problems]))
        checks = [
            r
            for part in args.sections or sections
            for r in sections[part](cw if part == "crosswalk" else c)
            if not args.only or args.only in r["label"]
        ]
        if not checks:
            parser.error("no claims selected")
        if args.json:
            print(json.dumps(checks, ensure_ascii=False))
            return
        mods = modules(cw)
        if not args.sections or "profile-evidence" in args.sections:
            mods = sorted(set(mods).union(reuse_evidence.modules()))
        if not args.sections or "compact-inputs" in args.sections:
            mods = sorted(set(mods) | {compact_profiles.MODULE})
        if not args.sections or {"universe-rules", "universe-interpretations"}.intersection(args.sections):
            mods = sorted(set(mods).union(universe_rule_modules()))
        if not args.sections or "universe-joint" in args.sections:
            # Some model statements live in solutions outside the main library.
            mods = sorted(set(mods) | {
                "TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Model",
                "TopologyByExample.OpenProblems.Resolved.UniverseProperties.RefinedSplittingHechlerRow",
                "TopologyByExample.OpenProblems.Resolved.UniverseProperties.RefinedSplittingNonMeagreRow",
                "TopologyByExample.OpenProblems.Resolved.UniverseProperties.RefinedSplittingRows",
            })
        expected_dense = (
            {slice_lean_name(s): dense_inputs(c, s) for s in c.slices.values() if s.lean}
            if not args.sections and not args.only
            else None
        )
        if args.dump_payload is not None:
            args.dump_payload.write_text(
                json.dumps({"checks": checks, "modules": mods, "dense": expected_dense}, ensure_ascii=False),
                encoding="utf-8",
            )
            return
    done_indices: set[int] = set()
    if args.incremental_state is not None:
        sig = [len(checks), checks[0]["label"] if checks else "", checks[-1]["label"] if checks else ""]
        if args.incremental_state.is_file():
            state = json.loads(args.incremental_state.read_text(encoding="utf-8"))
            if state.get("sig") == sig:
                done_indices = {int(i) for i in state.get("done", []) if 0 <= int(i) < len(checks)}
        if not args.final:
            avail_mods = [m for m in mods if _olean_exists(m)]
            pending_idx = [i for i in range(len(checks)) if i not in done_indices]
            if len(avail_mods) < 200 or not pending_idx:
                print(
                    f"Skipping early catalogue batch: {len(avail_mods)} modules, {len(pending_idx)} pending",
                    flush=True,
                )
                return
            passed_rel = probe_passed_indices([checks[i] for i in pending_idx], avail_mods)
            newly_done = [pending_idx[r] for r in passed_rel if 0 <= r < len(pending_idx)]
            done_indices.update(newly_done)
            tmp = args.incremental_state.with_suffix(".json.tmp")
            tmp.write_text(
                json.dumps({"sig": sig, "done": sorted(done_indices)}),
                encoding="utf-8",
            )
            tmp.replace(args.incremental_state)
            print(
                f"Early catalogue verified: +{len(newly_done)} "
                f"({len(done_indices)}/{len(checks)} cumulative across {len(avail_mods)}/{len(mods)} modules)",
                flush=True,
            )
            return

    rem_checks = [checks[i] for i in range(len(checks)) if i not in done_indices]
    if expected_dense is not None:
        if args.study_inputs_json is not None:
            run_checks(rem_checks, mods)
            snapshots = args.study_inputs_json.read_bytes()
        else:
            with ThreadPoolExecutor(max_workers=2) as pool:
                fut_snap = pool.submit(
                    subprocess.check_output,
                    ["lake", "env", "lean", "--run", "../tools/study_inputs.lean"],
                    cwd=LEAN_DIR,
                )
                run_checks(rem_checks, mods)
                snapshots = fut_snap.result()
        check_dense_data(expected_dense, json.loads(snapshots))
    else:
        run_checks(rem_checks, mods)
    if done_indices:
        print(
            f"Verified all {len(checks)} catalogue claims "
            f"({len(done_indices)} early + {len(rem_checks)} final)",
            flush=True,
        )


if __name__ == "__main__":
    main()
