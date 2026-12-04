"""Reconstruct unconditional study witnesses as Lean proofs with shared lemmas.

Inventory entries are suggestions: each selected recipe and property value is rechecked
against current canonical content before emitting a proof. Run the output in Lean
before treating it as certified. This tool does not classify unwitnessed rows.
"""

from __future__ import annotations

import argparse
from dataclasses import replace
import hashlib
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from study_import_plan import ImportSpec, SourceParts, require_modules
from study_generated_lean import GENERATED_STYLE, scoped_heartbeats
from topology_by_example.content import (
    Space,
    load_content,
    parse_expr,
    expr_spaces,
    expr_str,
    space_row,
    evaluate,
)
from topology_by_example.content_lean import (
    _lit, _expr, hand_written_modules, needed_hand_written_modules,
)
from topology_by_example.conditional_lean import render_logic_pool, render_rules
from topology_by_example.construction_lean import SharedProof
from topology_by_example.recipe_validation import validate_unconditional_recipe



from topology_by_example.sparse_studies import register_recipe, recipe_type


_ALIAS = re.compile(r"let ([XYZW]) : Type _ := (.+)")
_CONDITION = re.compile(r"let (c\d+) : .+ := (h\d+)")
_INSTANCE = re.compile(r"let : .+ := h\d+")
_INTRO = re.compile(r"intro (h\d+(?: h\d+)*)")
_RULE_EXACT = re.compile(r"exact \((«[^»]+»(?: \([a-zA-Z]\w* := \w+\))*) : (.+)\)")
_TACTIC_HAVE = re.compile(r"have (h\d+) : (.+) := by")
_HAVE = re.compile(r"have (h\d+) : (.+?) := (.+)")


def _balanced(text):
    depth = 0
    for ch in text:
        if ch in "([{⟨":
            depth += 1
        elif ch in ")]}⟩":
            depth -= 1
            if depth < 0:
                return False
    return depth == 0


def _groups(text):
    """Split a space-separated sequence of parenthesised arguments, or None."""
    groups, depth, start = [], 0, 0
    for i, ch in enumerate(text):
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                groups.append(text[start:i + 1])
                start = i + 2
    if " ".join(groups) != text or any(not g.startswith("(") for g in groups):
        return None
    return groups


def _rule_term(block):
    """The term for one tactic-mode application of a checked rule template, or None.

    The block is the one `ConditionalProof` emits: it clears the context, names the
    carriers, rebinds condition and hypothesis instances, and applies the template.
    As a term, carriers are substituted for their names, instance rebindings are left
    to the binders (a binder or `have` of class type is already a local instance), and
    named conditions are passed directly.
    """
    aliases, conditions, binders = {}, {}, None
    for line in block[:-1]:
        if line.startswith("clear * -") or _INSTANCE.fullmatch(line):
            continue
        if m := _ALIAS.fullmatch(line):
            aliases[m[1]] = m[2]
        elif m := _CONDITION.fullmatch(line):
            conditions[m[1]] = m[2]
        elif (m := _INTRO.fullmatch(line)) and binders is None:
            binders = m[1].split()
        else:
            return None
    m = _RULE_EXACT.fullmatch(block[-1])
    if m is None or not _balanced(m[2]):
        return None
    proof, conclusion = m[1], m[2]
    for name, value in [*((v, f"({t})") for v, t in aliases.items()), *conditions.items()]:
        proof = proof.replace(f"({name} := {name})", f"({name} := {value})")
    if re.search(r":= (?:[XYZW]|[ac]\d+)\)", proof) or re.search(r"\b[XYZW]\b", conclusion):
        return None
    term = f"({proof} : {conclusion})"
    if binders:
        names = [h if f"({h} := {h})" in proof else "_" for h in binders]
        term = f"fun {' '.join(names)} ↦ {term}"
    return term


def _term_mode(declaration):
    """Rewrite one generated tactic-mode fact as an equivalent term, where recognised.

    The statement is untouched. Anything outside the small tactic vocabulary that
    `ConditionalProof` emits for unconditional facts is returned unchanged, so the
    tactic proof remains the fallback. Term-mode `have` elaborates without the goal
    bookkeeping of the tactic framework, and a rule application that feeds a single
    propositional schema is inlined into it, where the schema's explicit propositions
    give the binders their types.
    """
    head, sep, body = declaration.partition(" := by\n")
    m = re.fullmatch(r"theorem (fact\d+) : (.+)", head)
    if not sep or m is None:
        return declaration
    target = m[2]
    statements = []
    for line in body.split("\n"):
        if line.startswith("  ") and not line.startswith("   "):
            statements.append([line[2:]])
        elif line.startswith("    ") and statements:
            statements[-1].append(line[2:])
        else:
            return declaration
    steps = []  # (name or None, rendered lines, inlinable term or None)
    for i, (first, *rest) in enumerate(statements):
        if m := _TACTIC_HAVE.fullmatch(first):
            if any(not line.startswith("  ") for line in rest):
                return declaration
            term = _rule_term([line[2:] for line in rest])
            if term is None or not _balanced(m[2]):
                return declaration
            steps.append((m[1], [f"have {m[1]} : {m[2]} := {term}"], term))
        elif (m := _HAVE.fullmatch(first)) and _balanced(m[2]):
            steps.append((m[1], [first, *rest], None))
        elif _INSTANCE.fullmatch(first) and not rest:
            steps.append((None, [first], None))
        elif first.startswith("exact ") and i == len(statements) - 1 and not rest:
            steps.append((None, [first.removeprefix("exact ")], None))
        else:
            return declaration
    # A rule term used once, by the next step's single-line schema application, is inlined there.
    out = []
    for i, (name, lines, term) in enumerate(steps):
        later = [line for _, ls, _ in steps[i + 1:] for line in ls]
        uses = sum(len(re.findall(rf"(?<![\w.]){name}(?![\w.'])", line)) for line in later)
        nxt = steps[i + 1][1] if i + 1 < len(steps) else []
        m = re.fullmatch(rf"(.* := propLogic\d+ )(.*?) ?(?<![\w.]){name}((?: [\w.]+)*)", nxt[0]) \
            if term is not None and uses == 1 and len(nxt) == 1 else None
        if m:
            props = _groups(m[2])
            if props is None:
                return declaration
            # Without binders the ascribed rule fixes the schema's propositions by unification.
            if not term.startswith("fun "):
                props = ["_"] * len(props)
            steps[i + 1] = (steps[i + 1][0], [m[1] + " ".join([*props, f"({term})"]) + m[3]], None)
            continue
        out.append((name, lines))
    # `have h : target := v` followed by `h` is `v`.
    if len(out) >= 2 and out[-1][1] == [out[-2][0]]:
        m = _HAVE.fullmatch(out[-2][1][0])
        if m and m[2] == target:
            out[-2:] = [(None, [m[3], *out[-2][1][1:]])]
    # A condition whose rebinding was dropped is used only as a local instance.
    text = "\n".join(line for _, lines in out for line in lines)
    for i, (name, lines) in enumerate(out):
        if name and len(re.findall(rf"(?<![\w.]){name}(?![\w.'])", text)) == 1:
            out[i] = (name, [lines[0].replace(f"have {name} :", f"have _{name} :", 1), *lines[1:]])
    return f"{head} :=\n" + "\n".join("  " + line for _, lines in out for line in lines)


class _TermProof(SharedProof):
    """Shared witness facts, each written as a term where the tactic script is recognised."""

    def prove(self, sid, pid):
        count = len(self.declarations)
        name = super().prove(sid, pid)
        if len(self.declarations) > count:
            self.declarations[-1] = _term_mode(self.declarations[-1])
        return name


def counting_declarations(witnesses, n):
    """Prove distinctness and a numerical lower bound without scanning all rows."""
    m = len(witnesses)
    lines = [
        "/-- The study assignments realised by topological spaces with carriers in `Type`. -/",
        f"def realisedRows : Set (Fin {n} → Bool) :=",
        "  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @studyRow X t = r}",
    ]
    if m == 0:
        return lines + ["theorem lower_bound : 0 ≤ realisedRows.ncard := Nat.zero_le _"]
    words = sorted(
        (sum((b == "1") << j for j, b in enumerate(w["pattern"])), i)
        for i, w in enumerate(witnesses)
    )

    def lookup(values, offset=0):
        if len(values) == 1:
            return str(values[0])
        half = len(values) // 2
        return (
            f"(if i.val < {offset + half} then {lookup(values[:half], offset)} "
            f"else {lookup(values[half:], offset + half)})"
        )

    def realised(lo, hi, lower, upper, depth):
        # A balanced case split on `i.val`; each leaf pins `i` to one index by its two bounds.
        if hi - lo == 1:
            pinned = (f"Fin.ext (Nat.le_antisymm (Nat.le_of_lt_succ {upper or 'i.isLt'}) "
                      f"{lower or '(Nat.zero_le _)'})")
            return (f"Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows) "
                    f"({pinned} : i = ⟨{lo}, by decide⟩).symm existsRow{words[lo][1]}")
        mid = lo + (hi - lo) // 2
        h = f"h{depth}"
        return (f"if {h} : i.val < {mid} then {realised(lo, mid, lower, h, depth + 1)} "
                f"else {realised(mid, hi, f'(Nat.not_lt.mp {h})', upper, depth + 1)}")

    index_name = "_i" if m == 1 else "i"
    lines += [
        "/-- The strictly increasing natural-number encodings of the selected witness assignments. -/",
        f"def witnessWord ({index_name} : Fin {m}) : Nat := {lookup([w for w, _ in words])}",
        "/-- The selected witness assignments in increasing order of their natural-number encodings. -/",
        f"def witnessRows (i : Fin {m}) (j : Fin {n}) : Bool := (witnessWord i).testBit j.val",
        f"theorem witnessWord_bounded : ∀ i, witnessWord i < 2 ^ {n} := by decide +kernel",
        "theorem witnessWord_strictMono : StrictMono witnessWord :=",
        "  Fin.strictMono_iff_lt_succ.mpr (by decide +kernel)",
        "theorem witnessRows_injective : Function.Injective witnessRows :=",
        "  TopologyByExample.Slices.Sparse.bitRows_injective witnessWord witnessWord_bounded witnessWord_strictMono.injective",
        "theorem witnessRows_realised : ∀ i, witnessRows i ∈ realisedRows := fun i ↦",
        "  " + realised(0, m, None, None, 0),
    ]
    lines += [
        f"theorem lower_bound : {m} ≤ realisedRows.ncard :=",
        "  TopologyByExample.Slices.Sparse.le_ncard_of_witnesses realisedRows witnessRows witnessRows_injective witnessRows_realised",
        "assert_standard_axioms lower_bound",
    ]
    return lines


_PREAMBLE = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
"""
_REQUIRED_IMPORTS = (
    "Mathlib", "TopologyByExample.Crosswalk.AssertDecl", "TopologyByExample.Slices.SparseBounds",
)
_CORE_REQUIRED_IMPORTS = ("Mathlib",)


def _balanced(values, offset=0):
    if len(values) == 1:
        return values[0]
    half = len(values) // 2
    return (
        f"(if i.val < {offset + half} then {_balanced(values[:half], offset)} "
        f"else {_balanced(values[half:], offset + half)})"
    )


def _study_row_defs(content, properties):
    n = len(properties)
    return [
        "universe u",
        "/-- The topological proposition at each coordinate of the ordered study. -/",
        f"def studyProperty (X : Type u) [TopologicalSpace X] ({'i' if n > 1 else '_i'} : Fin {n}) : Prop := "
        + _balanced([f"({_expr(content, pid, 'X')})" for pid in properties]),
        "/-- The truth values of the ordered study properties on a topological space. -/",
        f"noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin {n} → Bool := "
        "fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)",
    ]


def _mk_realises_helpers(content, properties, *, private=True):
    vis = "private " if private else ""
    n = len(properties)
    hyps = " ".join(
        f"(h{i} : @decide ({_expr(content, pid, 'X')}) (Classical.propDecidable _) = w.testBit {i})"
        for i, pid in enumerate(properties)
    )
    return [
        f"{vis}theorem dec_true {{p : Prop}} (h : p) : @decide p (Classical.propDecidable _) = true :=",
        "  (@decide_eq_true_eq p (Classical.propDecidable _)).mpr h",
        f"{vis}theorem dec_false {{p : Prop}} (h : ¬p) : @decide p (Classical.propDecidable _) = false :=",
        "  (@decide_eq_false_iff_not p (Classical.propDecidable _)).mpr h",
        f"{vis}theorem mk_realises {{X : Type u}} [TopologicalSpace X] (w : Nat) {hyps} :",
        f"    studyRow X = (fun i : Fin {n} ↦ w.testBit i.val) := by",
        "  funext i",
        "  fin_cases i <;> assumption",
    ]


def _select_witnesses(content, inventory):
    properties = inventory["properties"]
    if not properties or len(set(properties)) != len(properties):
        raise ValueError("study properties must be nonempty and distinct")
    if any(p not in content.properties for p in properties):
        raise ValueError("unknown study property")
    # Anonymous construction nodes and proof caches belong to this rendering only.
    scratch = replace(content, spaces=dict(content.spaces))
    selected, seen = [], set()
    for row in inventory["rows"]:

        def proof_cost(recipe):
            expression = parse_expr(recipe)
            validate_unconditional_recipe(scratch, expression)
            return len(recipe_type(scratch, expression)), len(recipe), recipe

        recipes = sorted(row["verified_witnesses"], key=proof_cost)
        if not recipes:
            continue
        pattern = row["pattern"]
        if len(pattern) != len(properties) or set(pattern) - {"0", "1"}:
            raise ValueError("invalid witness pattern")
        if pattern in seen:
            raise ValueError("duplicate witness pattern")
        seen.add(pattern)
        # A failed suggestion aborts, rather than silently dropping a claimed witness.
        recipe = recipes[0]
        expression = parse_expr(recipe)
        validate_unconditional_recipe(scratch, expression)
        raw_row = evaluate(scratch, expression, ())
        if raw_row.contradictions:
            raise ValueError(f"contradictory witness recipe: {recipe}")
        for pid, bit in zip(properties, pattern):
            value = raw_row.derivations.get(pid)
            if value is None or value.status != "lean" or value.value != (bit == "1"):
                raise ValueError(f"inventory value is not verified: {recipe}/{pid}")
        recipe = expr_str(expression)
        sid = register_recipe(scratch, expression)
        current = space_row(scratch, sid)
        for pid, bit in zip(properties, pattern):
            value = current.derivations.get(pid)
            if value is None or value.status != "lean" or value.value != (bit == "1"):
                raise ValueError(f"inventory value is not verified: {recipe}/{pid}")
        selected.append((len(selected), pattern, recipe, expression, sid))
    return scratch, properties, selected


def _realises_args(pattern, names):
    return " ".join(
        f"(dec_true {name})" if bit == "1" else f"(dec_false {name})"
        for bit, name in zip(pattern, names)
    )


def render_parts(content, inventory, *, include_rows=False):
    """Reconstruct witnesses and return source with an explicit structural import block."""
    scratch, properties, selected = _select_witnesses(content, inventory)
    prover = SharedProof(scratch)
    bodies, witnesses = [], []
    for index, pattern, recipe, _, sid in selected:
        names = [prover.prove(sid, pid) for pid in properties]
        typ = scratch.spaces[sid].lean["type"]
        terms = [
            _lit(scratch, pid, bit == "1", typ)
            for pid, bit in zip(properties, pattern)
        ]
        conjunction = " ∧ ".join("(" + term + ")" for term in terms)
        proof = names[0] if len(names) == 1 else "⟨" + ", ".join(names) + "⟩"
        bodies += [
            f"-- {pattern}: {recipe}",
            f"theorem witness{index} : {conjunction} := {proof}",
        ]
        if not include_rows:
            bodies.append(f"assert_standard_axioms witness{index}")
        if include_rows:
            word = sum((bit == "1") << i for i, bit in enumerate(pattern))
            encoded = f"fun i ↦ ({word} : Nat).testBit i.val"
            bodies += [
                f"theorem realises{index} : studyRow ({typ}) = ({encoded}) :=",
                f"  mk_realises {word} {_realises_args(pattern, names)}",
                f"theorem existsRow{index} : ∃ X : Type, ∃ t : TopologicalSpace X, @studyRow X t = ({encoded}) :=",
                f"  ⟨({typ}), inferInstance, realises{index}⟩",
            ]
        witnesses.append(dict(pattern=pattern, recipe=recipe))
    modules = [*_REQUIRED_IMPORTS, *hand_written_modules()]
    header = """/-!
Generated proofs of the signed study properties for explicit witness spaces.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/
""" + GENERATED_STYLE + """open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option Elab.async false
namespace StudyWitnessCertificate
"""
    if include_rows:
        header += "\n".join(_study_row_defs(scratch, properties) + _mk_realises_helpers(scratch, properties)) + "\n"
        bodies += counting_declarations(witnesses, len(properties))
    source = header + "\n".join(
        render_rules(scratch, prover.rules)
        + render_logic_pool(prover.logic_pool)
        + prover.declarations
        + bodies
    )
    parts = SourceParts(
        _PREAMBLE,
        tuple(ImportSpec("import", module) for module in modules),
        scoped_heartbeats(source + "\nend StudyWitnessCertificate\n"),
    )
    return parts, witnesses


# Style linters for hand-written source run once per command. Over the thousands of
# generated declarations in a witness module they cost about a third of its elaboration
# (`dupNamespace` rescans every declaration range in the file, so it is quadratic). The
# generated names repeat no namespace, carry no instance hypotheses, and are not prose.
_STYLE_LINTERS = (
    "dupNamespace", "unnecessarySeqFocus", "style.docString", "style.nameCheck",
    "internalConstructors", "tacticAnalysis", "overlappingInstances", "concreteInstances",
    "unusedDecidableInType", "unusedFintypeInType",
)
_GENERATED_LINTERS = (
    "-- Per-command style linters for hand-written source are a large share of these modules' cost.\n"
    + "".join(f"set_option linter.{name} false\n" for name in _STYLE_LINTERS)
)


def _shard_for_pattern(pattern: str, shard_count: int) -> int:
    return int(hashlib.sha256(pattern.encode("utf-8")).hexdigest(), 16) % shard_count


def render_sharded_parts(content, inventory, *, shard_count: int = 16):
    """Reconstruct witnesses across parallel, stably partitioned shard modules.

    ``WitnessCore.lean`` holds the shared study definitions, deduplicated propositional
    schemas, and theorem templates; ``WitnessShardNN.lean`` holds each bucket's witness
    proofs with minimal per-shard imports; ``AllWitnessRows.lean`` re-exports the exact
    public declarations and proves the cardinality lower bound.
    """
    scratch, properties, selected = _select_witnesses(content, inventory)
    buckets: dict[int, list] = {}
    for item in selected:
        _, pattern, _, _, _ = item
        buckets.setdefault(_shard_for_pattern(pattern, shard_count), []).append(item)

    shared_logic_pool: dict[tuple[int, str], str] = {}
    shared_rules: set[str] = set()
    shard_parts: dict[str, SourceParts] = {}
    witness_shard: dict[int, int] = {}

    for shard_idx in sorted(buckets):
        prover = _TermProof(scratch, logic_pool=shared_logic_pool)
        shard_bodies = []
        extra_space_mods: set[str] = set()
        for index, pattern, recipe, expression, sid in buckets[shard_idx]:
            witness_shard[index] = shard_idx
            for s in expr_spaces(expression):
                sp = scratch.spaces[s]
                if sp.lean and sp.lean.get("module"):
                    extra_space_mods.add(sp.lean["module"])
            names = [prover.prove(sid, pid) for pid in properties]
            typ = scratch.spaces[sid].lean["type"]
            terms = [_lit(scratch, pid, bit == "1", typ) for pid, bit in zip(properties, pattern)]
            conjunction = " ∧ ".join("(" + term + ")" for term in terms)
            proof = names[0] if len(names) == 1 else "⟨" + ", ".join(names) + "⟩"
            word = sum((bit == "1") << i for i, bit in enumerate(pattern))
            encoded = f"fun i ↦ ({word} : Nat).testBit i.val"
            shard_bodies += [
                f"-- {pattern}: {recipe}",
                f"theorem witness{index} : {conjunction} := {proof}",
                f"theorem realises{index} : Core.studyRow ({typ}) = ({encoded}) :=",
                f"  Core.mk_realises {word} {_realises_args(pattern, names)}",
                f"theorem existsRow{index} : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.studyRow X t = ({encoded}) :=",
                f"  ⟨({typ}), inferInstance, realises{index}⟩",
            ]
        shared_rules.update(prover.rules)
        shard_ns = f"Shard{shard_idx:02d}"
        shard_body = (
            f"/-!\nGenerated witness proof shard {shard_idx:02d} for explicit study spaces.\n\n"
            "The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)\n"
            "working under the direction of David R. MacIver, who reviews it and is responsible for it.\n"
            "-/\n"
            + GENERATED_STYLE
            + "open Set Filter Topology Cardinal\n"
            + "set_option maxRecDepth 20000\n"
            + "-- The shared proof engine clears local hypotheses also in cases where none remain.\n"
            + "set_option linter.unusedTactic false\n"
            + "set_option linter.unreachableTactic false\n"
            + _GENERATED_LINTERS
            + f"namespace StudyWitnessCertificate.{shard_ns}\n"
            + "open StudyWitnessCertificate.Core\n"
            + "\n".join(prover.declarations + shard_bodies)
            + f"\nend StudyWitnessCertificate.{shard_ns}\n"
        )
        shard_mods = [
            "Mathlib",
            "WitnessCore",
            *needed_hand_written_modules(shard_body, extra_modules=extra_space_mods),
        ]
        shard_parts[f"Witness{shard_ns}.lean"] = SourceParts(
            _PREAMBLE,
            tuple(ImportSpec("import", m) for m in dict.fromkeys(shard_mods)),
            scoped_heartbeats(shard_body),
        )

    core_body = (
        "/-!\nGenerated shared definitions, propositional schemas and deduction templates for study witnesses.\n\n"
        "The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)\n"
        "working under the direction of David R. MacIver, who reviews it and is responsible for it.\n"
        "-/\n"
        + GENERATED_STYLE
        + "open Set Filter Topology Cardinal\n"
        + "set_option maxRecDepth 20000\n"
        + "namespace StudyWitnessCertificate.Core\n"
        + "\n".join(
            _study_row_defs(scratch, properties)
            + _mk_realises_helpers(scratch, properties, private=False)
            + render_logic_pool(shared_logic_pool, private=False)
            + render_rules(scratch, shared_rules, private=False)
        )
        + "\nend StudyWitnessCertificate.Core\n"
    )
    core_mods = ["Mathlib", *needed_hand_written_modules(core_body)]
    core_part = SourceParts(
        _PREAMBLE,
        tuple(ImportSpec("import", m) for m in dict.fromkeys(core_mods)),
        scoped_heartbeats(core_body),
    )

    witnesses = []
    facade_bodies = []
    n = len(properties)
    facade_defs = [
        "universe u",
        "/-- The topological proposition at each coordinate of the ordered study. -/",
        f"abbrev studyProperty (X : Type u) [TopologicalSpace X] ({'i' if n > 1 else '_i'} : Fin {n}) : Prop := "
        f"Core.studyProperty X {'i' if n > 1 else '_i'}",
        "/-- The truth values of the ordered study properties on a topological space. -/",
        f"noncomputable abbrev studyRow (X : Type u) [TopologicalSpace X] : Fin {n} → Bool := Core.studyRow X",
    ]
    for index, pattern, recipe, _, sid in selected:
        typ = scratch.spaces[sid].lean["type"]
        terms = [_lit(scratch, pid, bit == "1", typ) for pid, bit in zip(properties, pattern)]
        conjunction = " ∧ ".join("(" + term + ")" for term in terms)
        word = sum((bit == "1") << i for i, bit in enumerate(pattern))
        encoded = f"fun i ↦ ({word} : Nat).testBit i.val"
        shard_ns = f"Shard{witness_shard[index]:02d}"
        facade_bodies += [
            f"-- {pattern}: {recipe}",
            f"theorem witness{index} : {conjunction} := {shard_ns}.witness{index}",
            f"theorem realises{index} : studyRow ({typ}) = ({encoded}) := {shard_ns}.realises{index}",
            f"theorem existsRow{index} : ∃ X : Type, ∃ t : TopologicalSpace X, @studyRow X t = ({encoded}) := {shard_ns}.existsRow{index}",
        ]
        witnesses.append(dict(pattern=pattern, recipe=recipe))
    facade_bodies += counting_declarations(witnesses, n)
    facade_body = (
        "/-!\nGenerated proofs of the signed study properties for explicit witness spaces.\n\n"
        "The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)\n"
        "working under the direction of David R. MacIver, who reviews it and is responsible for it.\n"
        "-/\n"
        + GENERATED_STYLE
        + "open Set Filter Topology Cardinal\n"
        + "set_option maxRecDepth 20000\n"
        + "-- The facade has no tactic scripts to lint; these linters would still walk each declaration.\n"
        + "set_option linter.unusedTactic false\n"
        + "set_option linter.unreachableTactic false\n"
        + _GENERATED_LINTERS
        + "namespace StudyWitnessCertificate\n"
        + "\n".join(facade_defs + facade_bodies)
        + "\nend StudyWitnessCertificate\n"
    )
    shard_module_names = [Path(name).stem for name in sorted(shard_parts)]
    facade_mods = [*_REQUIRED_IMPORTS, "WitnessCore", *shard_module_names]
    facade_part = SourceParts(
        _PREAMBLE,
        tuple(ImportSpec("import", m) for m in dict.fromkeys(facade_mods)),
        scoped_heartbeats(facade_body),
    )

    parts_by_name: dict[str, SourceParts] = {"WitnessCore.lean": core_part}
    parts_by_name.update(shard_parts)
    parts_by_name["AllWitnessRows.lean"] = facade_part
    return parts_by_name, witnesses


def render(content, inventory, *, include_rows=False, imports=None):
    """Render validated witnesses, optionally using an explicit import context.

    The imports select elaboration context only; they carry no proof authority.
    """
    parts, witnesses = render_parts(content, inventory, include_rows=include_rows)
    selected = parts.imports if imports is None else require_modules(imports, _REQUIRED_IMPORTS)
    return parts.render(selected), witnesses


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--inventory", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--manifest", type=Path)
    parser.add_argument(
        "--rows",
        action="store_true",
        help="Also prove Boolean row equalities and witness existence",
    )
    args = parser.parse_args()
    source, witnesses = render(
        load_content(), json.loads(args.inventory.read_text()), include_rows=args.rows
    )
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(source)
    if args.manifest:
        args.manifest.parent.mkdir(parents=True, exist_ok=True)
        args.manifest.write_text(json.dumps(witnesses, indent=2) + "\n")
    print(f"Generated {len(witnesses)} witness proofs; Lean checking still required.")


if __name__ == "__main__":
    main()
