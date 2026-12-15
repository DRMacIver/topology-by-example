"""Bind compact recipe data to topology proofs, once per seed and directed rule."""

from dataclasses import replace
from topology_by_example.content_lean import (
    _lit,
    _substitute_x,
)
from topology_by_example.conditional_lean import (
    ConditionalProof,
    render_logic_pool,
)


def lookup(values, var="i", start=0):
    if not values:
        raise ValueError("cannot render an empty recipe lookup table")
    if len(values) == 1:
        return values[0]
    mid = len(values) // 2
    return (
        f"(if {var} < {start + mid} then {lookup(values[:mid], var, start)} "
        f"else {lookup(values[mid:], var, start + mid)})"
    )


def literal(c, atom, x):
    pid, value = atom
    if pid.startswith("?"):
        return _substitute_x(c.conditions[pid[1:]].lean, x)
    return _lit(c, pid, value, x)


def atoms_source(c, atoms):
    return (
        "/-- Interpret the shared signed fact indices on a space. -/\ndef meaning (X : TopCat.{0}) (i : ℕ) : Prop := "
        + lookup([f"({literal(c, a, 'X')})" for a in atoms])
    )


def solution_seed(c, problem, wanted, facts, index, extra):
    """Choose a carrier once. Keep its list of facts reducible independently."""
    from topology_by_example.reconstruction import conjunction, existence_proof

    imports, helpers, proof = existence_proof(c, problem, wanted)
    extra.update(imports)
    names = ", ".join(f"h{i}" for i in range(len(facts)))
    return f"""namespace Solution{index}
open TopologicalSpace
{helpers}
theorem profile : ∃ (X : Type) (_ : TopologicalSpace X),
    {conjunction(c, wanted)} := {proof}
theorem seedExists : ∃ x : TopCat.{{0}}, Claims meaning x {facts} := by
  obtain ⟨X, t, {names}⟩ := profile
  exact ⟨TopCat.of X, {names}, trivial⟩
end Solution{index}
/-- The space chosen from the profile for {problem}. -/
def seed{index} : Seed meaning :=
  ⟨Classical.choose Solution{index}.seedExists, {facts},
    Classical.choose_spec Solution{index}.seedExists⟩"""


def inference(c, atoms, op, entry, pool):
    """Specialise one of a small number of propositional proofs to a catalogue law."""
    from topology_by_example.content_lean import theorem_evidence

    origin, left, right, current, out = entry
    slots = (left, right, current)
    hyps = [(k, *atoms[i]) for k, ids in enumerate(slots) for i in ids]
    if op is None:
        assert not left and not right
        data = f"{list(current)}, {out}"
        args = ["x"]
    else:
        data = "⟨" + ", ".join([*(str(list(v)) for v in slots), str(out)]) + "⟩"
        args = ["x", "y"]
    names = [f"h{i}" for i in range(len(hyps))]
    if origin.startswith("?"):
        # Nonemptiness transfers are type-class instances.
        args += [
            f"({name} : Nonempty {['x', 'y', '(combine x y)'][slot]})"
            for name, (slot, _, _) in zip(names, hyps)
        ]
        carrier = c.operators[op].lean.format(arg1="x", arg2="y")
        proof = f"show Nonempty ({carrier}) from inferInstance"
    else:
        args += names
        t = c.theorems[origin]
        ids = {}

        def literal(k, p, v=True):
            key = (k, p)
            a = ids.setdefault(key, "P" + str(len(ids) + 1))
            return a if v else "¬" + a

        hs = [literal(*a) for a in hyps]
        goal = literal(2, *atoms[out])
        forward = False
        roles = {"arg1": 0, "arg2": 1, "result": 2, None: 2}

        def chain(hs, end):
            return " → ".join([*hs, end])

        if op is None:
            rule_hyps = [literal(2, p, v) for p, v in t.hypotheses]
            result = "False" if t.conclusion is None else literal(2, *t.conclusion)
            use = "x _"
        else:
            arity = c.operators[op].arity
            use = "x _" if arity == 1 else "x y _ _"
            forward = (
                t.forward_lean is not None
                and not any(p.startswith("?") for _, p, _ in hyps)
                and atoms[out] == [t.rule_property, True]
                and not current
            )
            rule_hyps = []
            if t.rule == "all-implies" or forward:
                rule_hyps = [literal(k, t.rule_property) for k in range(arity)]
                result = literal(2, t.rule_property)
            elif t.rule == "iff-all":
                result = (
                    literal(2, t.rule_property)
                    + " ↔ "
                    + " ∧ ".join(literal(k, t.rule_property) for k in range(arity))
                )
            else:

                def clause(cl):
                    neg = [literal(roles[r], p) for r, p, v in cl if not v]
                    pos = [literal(roles[r], p) for r, p, v in cl if v]
                    return "(" + chain(neg, " ∨ ".join(pos) or "False") + ")"

                result = " ∧ ".join(clause(cl) for cl in t.clauses)
        conds = (
            [] if forward else [literal(roles[k], "?" + cid) for k, cid in t.conditions]
        )
        rule = chain(
            rule_hyps + conds if op is None else conds + rule_hyps, "(" + result + ")"
        )
        schema = (len(ids), chain([*hs, "(" + rule + ")"], goal))
        logic = pool.setdefault(schema, "logic" + str(len(pool)))
        cert = theorem_evidence(t, forward).split(".ContentCheck.")[1]
        proof = " ".join([logic, *(["_"] * len(ids)), *names, f"(@{cert} {use})"])
    return "⟨" + data + ", fun " + " ".join(args) + " ↦ " + proof + "⟩"


def bindings(c, atoms, z):
    pool = {}
    chunks = {}
    for op, bank in z.rules.items():
        name = "Implications" if op is None else "Op" + str(z.operators[op])
        ty = "Implication meaning" if op is None else "Transfer meaning combine"
        lines = [f"namespace {name}"]
        if op is not None:
            carrier = c.operators[op].lean.format(arg1="x", arg2="y")
            lines.append(
                f"/-- The {op} construction. -/\ndef combine (x y : TopCat.{{0}}) : TopCat.{{0}} := TopCat.of ({carrier})"
            )
        entries = [inference(c, atoms, op, entry, pool) for entry in bank]
        parts = []
        for i in range(0, len(entries), 64):
            part = "part" + str(i // 64)
            lines.append(
                f"/-- Directed catalogue rules starting at {i}. -/\ndef {part} (i : Nat) : {ty} :=\n  "
                + lookup(entries[i : i + 64], start=i).replace(
                    " then ⟨", " then\n    ⟨"
                )
            )
            parts.append(part)
        lines.append(
            f"/-- Select a verified rule by its local number. -/\ndef get (i : Nat) : {ty} := {lookup(parts, 'i / 64')} i"
        )
        if op is not None:
            lines.append(
                "/-- Transfers and the shared implication table. -/\ndef bank : Bank meaning := Bank.extend Implications.get combine (some get)"
            )
        else:
            lines.append(
                "/-- Implications on a named base space. -/\ndef bank : Bank meaning := Bank.extend get (fun x _ ↦ x) none"
            )
        lines.append("end " + name)
        chunks[name] = "\n".join(lines)
    return chunks, pool


def direct_proof(c, atoms, b, sid, fact, helpers):
    from topology_by_example.content import space_row, space_requirements, axiom_closure
    from topology_by_example.content_lean import space_evidence
    from topology_by_example.construction_lean import _binders, _application

    prop, value = atoms[fact]
    sp = c.spaces[sid]
    ax = b.axioms
    case = []
    req = list(space_requirements(c, sid))
    if prop.startswith("?"):
        family = prop[1:] not in sp.conditions
    else:
        family = space_row(b.content, sid, ax).derivations[prop].family
        if not family and sp.values[prop].value == "independent":
            k, cs = next(
                (k, cs)
                for k, cs in enumerate(sp.values[prop].cases, 1)
                if cs.value == value
                and cs.status == "lean"
                and set(cs.axioms) <= axiom_closure(c, ax)
            )
            case.append(k)
            req += list(cs.axioms)
    if family:
        q = ConditionalProof(c, ax)
        proof = (
            q.condition(sid, prop[1:])[0]
            if prop.startswith("?")
            else q.prove(sid, prop)
        )
        name = "member" + str(len(helpers))
        lines = "\n".join(
            "  " + line for block in q.lines for line in block.splitlines()
        )
        helpers.append(
            f"theorem {name}{_binders(c, ax)} : {literal(c, atoms[fact], sp.lean['type'])} := by\n{lines}\n  exact {proof}"
        )
        return _application(name, ax)
    args = []
    for a in req:
        if a in ax:
            args.append(f"branchAxiom{ax.index(a) + 1}")
        else:
            from topology_by_example.content_lean import axiom_statement

            q = ConditionalProof(c, ax)
            proof = q.axiom(a)
            lines = "\n".join(
                "  " + line for block in q.lines for line in block.splitlines()
            )
            name = "required" + str(len(helpers))
            helpers.append(
                f"theorem {name}{_binders(c, ax)} : {axiom_statement(c, a)} := by\n{lines}\n  exact {proof}"
            )
            args.append(_application(name, ax))
    cert = space_evidence(c, sid, prop, *case).split(".ContentCheck.")[1]
    proof = " ".join([cert, *args])
    if prop == "complete-linearly-orderable" and value:
        # The catalogue expression on a concrete space sometimes resolves to
        # the ambient order. The abstract rule must use the quantified order.
        typ = sp.lean["type"]
        return (
            f"(by first | exact {proof} | exact (show ∃ o : CompleteLinearOrder ({typ}), "
            f"@OrderTopology ({typ}) inferInstance o.toLinearOrder.toPartialOrder.toPreorder "
            "from ⟨inferInstance, inferInstance⟩))"
        )
    return proof


def profiles(c, atoms, b, extra, branch=None):
    from topology_by_example.construction_lean import (
        _binders,
        _application,
        _required_context,
    )

    ax = b.axioms
    c = replace(c, spaces=dict(c.spaces))
    helpers = _required_context(c, [s for s in b.bases if isinstance(s, str)], ax)
    lines = []

    def ref(sid):
        if b.shared_base(sid):
            return "TopologyByExample.Generated.Recipes.seed" + str(b.shared.bases[sid])
        return _application("seed" + str(b.bases[sid]), ax)

    for sid, i in b.bases.items():
        direct = b.seeds[sid]
        if isinstance(sid, tuple):
            lines.append(solution_seed(c, *sid, direct, i, extra))
            continue
        sp = c.spaces[sid]
        typ = sp.lean["type"]
        facts = sorted(b.known.get(sid, ()))
        steps = b.steps.get(sid, [])
        proofs = [direct_proof(c, atoms, b, sid, j, helpers) for j in direct]
        if (
            sid == "countable-successor-ordinal"
            or "countable-successor-ordinal" in sp.args
        ):
            # The ordinal intervals live in Type 1. Use the proved small
            # representative in Type 0, also for the two products containing it.
            extra.add("TopologyByExample.Theorems.FortSpaces")
            extra.add("TopologyByExample.Theorems.HomeomorphInvariance")
            homeo = "(TopologyByExample.FortSpaces.exists_homeomorph_Iio_omega0_add_one (X := ℕ)).choose"
            if sp.args:
                assert (
                    sp.operator == "product"
                    and sp.args[1] == "countable-successor-ordinal"
                )
                homeo = f"((Homeomorph.refl ({c.spaces[sp.args[0]].lean['type']})).prodCongr {homeo})"
            else:
                typ = "OnePoint ℕ"

            def transport(j, proof):
                pid, bit = atoms[j]
                if pid == "?nonempty":
                    return f"({homeo}.toEquiv.nonempty_congr.mpr ({proof}))"
                inv = c.properties[pid].lean_invariant
                if not inv:
                    raise ValueError(f"need homeomorphism invariance of {pid}")
                eq = f"({inv} {homeo})"
                if not bit:
                    eq = f"(not_congr {eq})"
                return f"({eq}.mpr ({proof}))"

            proofs = [transport(j, p) for j, p in zip(direct, proofs, strict=True)]
        proof = "⟨" + ", ".join([*proofs, "trivial"]) + "⟩" if proofs else "trivial"
        if sp.operator:
            bank = "Op" + str(b.operators[sp.operator]) + ".bank"
            args = [ref(s) for s in sp.args]
        else:
            bank = "Implications.bank"
            args = [f"(Seed.empty meaning (TopCat.of ({typ})))"]
        x, y = args[0], args[-1]
        check = "rfl"
        if ax:
            # Discharge just the closed Boolean computation. The topology and
            # direct evidence can depend on proofs that are local variables.
            unfold = ["Seed.checked"]
            if sp.operator:
                local = [
                    f"seed{b.bases[arg]}" for arg in sp.args if not b.shared_base(arg)
                ]
                if local:
                    unfold += [*dict.fromkeys(local), "Seed.derive"]
            else:
                unfold.append("Seed.empty")
            check = (
                "(by\n      dsimp only ["
                + ", ".join(unfold)
                + "]\n      decide +kernel)"
            )
        lines.append(
            f"/-- {sid} -/\ndef seed{i}{_binders(c, ax)} : Seed meaning :=\n  Seed.derive {bank} {x} {y} {direct} {steps} {facts}\n    {proof} {check}"
        )
    return helpers, lines


def emit_library(output, c, atoms, z, branches):
    from study_generated_lean import GENERATED_STYLE
    from study_witness_certificate import _PREAMBLE, _GENERATED_LINTERS

    prefix = "TopologyByExample.Generated.Recipes"
    output.mkdir(parents=True, exist_ok=True)

    def write(name, body, imports=(), extra=()):
        modules = [
            "TopologyByExample.Slices.Recipe",
            "TopologyByExample.Prelude",
            "TopologyByExample.Generated.ContentCheck",
            *(prefix + "." + i for i in imports),
            *sorted(extra),
        ]
        src = (
            _PREAMBLE
            + "module\n"
            + "".join("public import " + m + "\n" for m in dict.fromkeys(modules))
        )
        src += (
            """
/-!
# Certified recipe library

Generated by tools/recipe_library.py from canonical facts and operators.
The generator was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
"""
            + GENERATED_STYLE
            + _GENERATED_LINTERS
            + """
open TopologyByExample.Slices.Recipe TopologyByExample.Generated.ContentCheck
open Set Filter Topology Cardinal
set_option maxRecDepth 10000
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedVariables false
@[expose] public section
noncomputable section
namespace TopologyByExample.Generated.Recipes
"""
        )
        from study_generated_lean import scoped_heartbeats

        src += scoped_heartbeats(body, skip_term_theorems=True)
        src += "\nend TopologyByExample.Generated.Recipes\n"
        path = output / (name + ".lean")
        if not path.is_file() or path.read_text() != src:
            path.write_text(src)

    from topology_by_example.construction_lean import _binders, _application

    chunks, pool = bindings(c, atoms, z)
    write(
        "Core",
        "\n".join(
            [atoms_source(c, atoms), *render_logic_pool(pool, private=False)]
        ).replace("classical\n  tauto", "grind only"),
    )
    for name, body in chunks.items():
        write(name, body, ["Core"] if name == "Implications" else ["Implications"])
    extra = set()
    helpers, lines = profiles(c, atoms, z, extra)
    refs = ["seed" + str(i) for i in range(len(lines))]
    ops = [f"Op{i}.bank" for i in range(len(z.operators))]
    write("Members", "\n".join(helpers), ["Implications"], extra)
    # Base spaces have no interdependencies. Check their direct facts in
    # parallel before using the results in the named composites.
    leaves = [[], [], [], []]
    derived = []
    for sid, line in zip(z.bases, lines, strict=True):
        if isinstance(sid, str) and c.spaces[sid].operator:
            derived.append(line)
        else:
            leaves[z.bases[sid] % len(leaves)].append(line)
    base_names = []
    for i, group in enumerate(leaves):
        name = f"Carriers{i}"
        base_names.append(name)
        write(name, "\n".join(group), ["Members"], extra)
    write(
        "Base",
        "\n".join(
            [
                *derived,
                f"/-- Shared unconditional carriers. -/\ndef library : Library meaning := ⟨fun i ↦ {lookup(refs)}, fun i ↦ {lookup(ops)}⟩",
            ]
        ),
        [*chunks, *base_names],
        extra,
    )
    branch_names = []
    for i, (ax, b) in enumerate(branches.items()):
        name = "Branch" + str(i)
        branch_names.append(name)
        extra = set()
        helpers, lines = profiles(c, atoms, b, extra, i)
        refs = [_application("seed" + str(j), ax) for j in range(len(lines))]
        n = len(z.bases)
        body = f"namespace {name}\n" + "\n".join(helpers + lines)
        get = (
            f"if i < {n} then library.seed i else {lookup(refs, start=n)}"
            if refs
            else "library.seed i"
        )
        body += f"\n/-- Carriers available under the stated assumptions. -/\ndef models{_binders(c, ax)} : Library meaning := ⟨fun i ↦ {get}, library.bank⟩\nend {name}"
        write(name, body, ["Base"], extra)
    write("Library", "", ["Base", *branch_names])
    keep = {"Library", "Core", "Base", "Members", *base_names, *chunks, *branch_names}
    for p in output.glob("*.lean"):
        if p.stem not in keep:
            p.unlink()
