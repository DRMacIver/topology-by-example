"""Bind compact recipe data to topology proofs, once per seed and directed rule."""

from pathlib import Path
from dataclasses import replace
from topology_by_example.content import Space, Derivation
from topology_by_example.content_lean import (
    _lit,
    _substitute_x,
    needed_hand_written_modules,
)
from topology_by_example.conditional_lean import (
    ConditionalProof,
    render_logic_pool,
    render_rules,
)
from topology_by_example.construction_lean import SharedProof, term_mode_declaration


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
        "/-- Interpret the shared signed fact indices on a space. -/\ndef meaning (x : TopCat.{0}) (i : ℕ) : Prop := "
        + lookup([f"({literal(c, a, 'x')})" for a in atoms])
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


def seed_source(c, atoms, seeds, prover, extra):
    lines = []
    for i, (sid, facts) in enumerate(seeds.items()):
        if isinstance(sid, tuple):
            lines.append(solution_seed(c, *sid, facts, i, extra))
            continue
        proofs = []
        for j in facts:
            prop, value = atoms[j]
            if prop.startswith("?"):
                prover.condition(sid, prop[1:])
                proof = prover._conditions[sid, prop[1:]][0]
            else:
                proof = prover.prove(sid, prop)
            proofs.append(proof)
        typ = c.spaces[sid].lean["type"]
        lines.append(
            f"/-- Certified partial profile of `{sid}`. -/\ndef seed{i} : Seed meaning :=\n  ⟨TopCat.of ({typ}), {facts}, "
            f"⟨{', '.join(proofs)}, trivial⟩⟩"
        )
    return lines


class AbstractProof(ConditionalProof):
    def condition(self, sid, cid):
        return self.side[sid, cid], _substitute_x(
            self.c.conditions[cid].lean, self.c.spaces[sid].lean["type"]
        )


def bank_source(c, atoms, op, rules, prover):
    operator = c.operators[op]
    carrier = operator.lean.format(arg1="x", arg2="y")
    c = replace(c, spaces=dict(c.spaces))
    for key, term in [("x", "x"), ("y", "y"), ("z", carrier)]:
        c.spaces[key] = Space(
            key,
            key,
            (),
            {},
            op if key == "z" else None,
            ("x", "y")[: operator.arity] if key == "z" else (),
            (),
            {"type": term},
            "",
            Path(),
        )
    lines = [
        f"/-- Interpret the `{op}` construction on bundled spaces. -/\ndef combine (x {'y' if operator.arity == 2 else '_y'} : TopCat.{{0}}) : TopCat.{{0}} := TopCat.of ({carrier})"
    ]
    for k, (origin, left, right, current, out) in enumerate(rules):
        q = AbstractProof(c, (), logic_pool=prover.logic_pool, initial_lines=[])
        q.side = {}
        inputs = []
        binders = []
        for subj, lst in zip("xyz", (left, right, current)):
            for j in lst:
                prop, value = atoms[j]
                name = f"h{100 + len(binders)}"
                typ = literal(c, atoms[j], c.spaces[subj].lean["type"])
                binders.append(f"({name} : {typ})")
                if prop.startswith("?"):
                    q.side[subj, prop[1:]] = name
                else:
                    q.done[subj, prop] = name
                    inputs.append((subj, prop, value))
        if origin.startswith("?"):
            proof = "inferInstance"
        else:
            pid, value = atoms[out]
            d = Derivation(value, "lean", origin, tuple(inputs))
            result = q.prove("z", pid, derivation=d)
            prover.rules.update(q.rules)
            target = literal(c, atoms[out], carrier)
            decl = (
                f"theorem fact0 : {target} := by\n"
                + "".join(f"  {l}\n" for l in q.lines)
                + "  exact "
                + result
            )
            proof = (
                term_mode_declaration(decl)
                .removeprefix(f"theorem fact0 : {target} :=")
                .strip()
            )
        proof = f"show {literal(c, atoms[out], carrier)} from " + proof
        args = " ".join(["x", "y", *binders])
        lines.append(
            f"/-- Directed use of `{origin}` for `{op}`. -/\ndef entry{k} : Transfer meaning combine :=\n"
            f"  ⟨⟨{left}, {right}, {current}, {out}⟩, fun {args} ↦\n    "
            + proof.replace("\n", "\n    ")
            + "⟩"
        )
    return lines


def emit_library(output, c, atoms, seeds, banks):
    from study_generated_lean import GENERATED_STYLE
    from study_witness_certificate import _PREAMBLE, _GENERATED_LINTERS

    prefix = "TopologyByExample.Generated.Recipes"
    output.mkdir(parents=True, exist_ok=True)

    def write(name, body, imports=(), extra=()):
        modules = [
            "TopologyByExample.Slices.Recipe",
            "TopologyByExample.Prelude",
            *(prefix + "." + i for i in imports),
            *needed_hand_written_modules(body, extra_modules=extra),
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
open TopologyByExample.Slices.Recipe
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

    chunks = {}
    shared_logic = {}
    rules = set()
    entries = list(seeds.items())
    for start in range(0, len(entries), 48):
        group = dict(entries[start : start + 48])
        prover = SharedProof(c, term_mode=True, logic_pool=shared_logic)
        extra = {
            c.spaces[k].lean["module"]
            for k in group
            if isinstance(k, str) and c.spaces[k].lean.get("module")
        }
        items = seed_source(c, atoms, group, prover, extra)
        rules.update(prover.rules)
        name = "Base" + str(start // 48)
        refs = [f"seed{i}" for i in range(len(group))]
        body = [
            f"namespace {name}",
            *prover.declarations,
            *items,
            f"/-- Look up a base space in the block starting at {start}. -/\ndef get (i : Nat) : Seed meaning := {lookup(refs, start=start)}",
            f"end {name}",
        ]
        chunks[name] = ("\n".join(body), extra)
    for i, (op, bank) in enumerate(banks.items()):
        prover = SharedProof(c, term_mode=True, logic_pool=shared_logic)
        items = bank_source(c, atoms, op, bank, prover)
        rules.update(prover.rules)
        name = "Op" + str(i)
        refs = [f"entry{k}" for k in range(len(bank))]
        body = [
            f"namespace {name}",
            *items,
            f"/-- Certified rules for `{op}`. -/\ndef bank : Bank meaning := ⟨combine, fun i ↦ {lookup(refs)}⟩",
            f"end {name}",
        ]
        chunks[name] = ("\n".join(body), ())
    write(
        "Core",
        "\n".join(
            [
                atoms_source(c, atoms),
                *render_logic_pool(shared_logic, private=False),
                *render_rules(c, rules, private=False),
            ]
        ),
    )
    for name, (body, extra) in chunks.items():
        write(name, body, ["Core"], extra)
    bases = [name + ".get" for name in chunks if name.startswith("Base")]
    ops = [name + ".bank" for name in chunks if name.startswith("Op")]
    write(
        "Library",
        f"/-- Shared base spaces and transfer rules for the installed studies. -/\ndef library : Library meaning := ⟨fun i ↦ {lookup(bases, 'i / 48')} i, "
        f"fun i ↦ {lookup(ops)}⟩",
        chunks,
    )
