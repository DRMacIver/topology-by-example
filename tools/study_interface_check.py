"""Bind a retained study proof to freshly elaborated current statements.

This small assertion module checks constants already proved in the bundle. It
does not replay witness proofs or the candidate decision certificate. Its source
and the current import environment must be included in verification evidence;
rendering it alone is not evidence of a successful check.
"""

from __future__ import annotations

import re
import sys
from dataclasses import replace
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
sys.path.insert(0, str(Path(__file__).resolve().parent))
from topology_by_example.content import parse_expr
from topology_by_example.content_lean import _expr, _lit, hand_written_modules
from topology_by_example.frontier import Theory
from topology_by_example.recipe_validation import validate_unconditional_recipe
from topology_by_example.sparse_studies import check_solution, recipe_type, solution_id
from study_generated_lean import GENERATED_STYLE, scoped_heartbeats


_MODULE = re.compile(r"[A-Za-z][A-Za-z0-9_]*(?:\.[A-Za-z][A-Za-z0-9_]*)*")


def _word(pattern):
    return sum((bit == "1") << i for i, bit in enumerate(pattern))


def _validate(content, manifest):
    """Reject malformed interfaces before interpolating declaration names."""
    prefix = manifest.get("module_prefix")
    if not isinstance(prefix, str) or not _MODULE.fullmatch(prefix):
        raise ValueError("module_prefix must be a dotted Lean module name")
    properties = manifest.get("properties")
    if (not isinstance(properties, list) or not properties
            or any(not isinstance(p, str) for p in properties)
            or len(set(properties)) != len(properties)):
        raise ValueError("study properties must be nonempty and distinct")
    if any(p not in content.properties or not content.properties[p].lean for p in properties):
        raise ValueError("unknown study property or missing Lean expression")
    n = len(properties)

    def valid_pattern(pattern):
        return isinstance(pattern, str) and len(pattern) == n and not set(pattern) - {"0", "1"}

    candidates = manifest.get("candidate_patterns")
    if (not isinstance(candidates, list) or not candidates
            or any(not valid_pattern(p) for p in candidates)
            or candidates != sorted(set(candidates))):
        raise ValueError("candidate patterns must be distinct, valid and sorted")
    witnesses = manifest.get("witnesses")
    if not isinstance(witnesses, list) or not witnesses:
        raise ValueError("interface requires at least one witness")
    for entry in witnesses:
        if (not isinstance(entry, dict) or not valid_pattern(entry.get("pattern"))
                or not isinstance(entry.get("recipe"), str)
                or type(entry.get("proof_index")) is not int):
            raise ValueError("malformed witness interface")
    patterns = [w["pattern"] for w in witnesses]
    if len(set(patterns)) != len(patterns) or patterns != sorted(patterns, key=_word):
        raise ValueError("witness patterns must be distinct and in word order")
    if not set(patterns) <= set(candidates):
        raise ValueError("witness is absent from candidate cover")
    if sorted(w["proof_index"] for w in witnesses) != list(range(len(witnesses))):
        raise ValueError("witness proof indices must be a permutation")
    for key, expected in (("candidate_count", len(candidates)),
                          ("witness_count", len(witnesses)),
                          ("unresolved_candidate_count", len(candidates) - len(witnesses))):
        if type(manifest.get(key)) is not int or manifest[key] != expected:
            raise ValueError(f"incorrect {key}")
    expected_declarations = {
        "row": prefix + ".Witnesses.studyRow",
        "realised": prefix + ".Witnesses.realisedRows",
        "candidates": prefix + ".Candidates.candidates",
        "witness_rows": prefix + ".Witnesses.witnessRows",
        "classify": prefix + ".Classification.classify",
    }
    expected_lean = {
        "module": prefix + ".StudyClassification",
        "correctness": prefix + ".Classification.classify_correct",
        "coverage": prefix + ".Classification.topology_cover",
        "bounds": prefix + ".Classification.bounds",
    }
    if manifest.get("declarations") != expected_declarations or manifest.get("lean") != expected_lean:
        raise ValueError("unexpected bundle declaration interface")


def _balanced(values, offset=0):
    if len(values) == 1:
        return values[0]
    half = len(values) // 2
    return (f"(if i.val < {offset + half} then {_balanced(values[:half], offset)} "
            f"else {_balanced(values[half:], offset + half)})")


def render(content, manifest, *, current_imports=None):
    """Render the fresh-context guard for the exact retained bundle interface.

    ``current_imports`` optionally supplies an ordered list of current catalogue
    module names (useful for small real Lean fixtures). The default is the current
    complete hand-written catalogue. The retained bundle is imported first so a
    newly added notation or instance is not hidden by its older import context.
    Framework imports and the retained bundle import cannot be omitted.
    """
    _validate(content, manifest)
    prefix = manifest["module_prefix"]
    c, w, cl = (prefix + suffix for suffix in (".Candidates", ".Witnesses", ".Classification"))
    properties = manifest["properties"]
    n, m, k = len(properties), manifest["witness_count"], manifest["candidate_count"]
    ambient = list(manifest.get("ambient") or ())
    if (any(not isinstance(p, str) or p not in content.properties or not content.properties[p].lean for p in ambient)
            or len(set(ambient)) != len(ambient) or set(ambient) & set(properties)):
        raise ValueError("invalid ambient properties in study manifest")
    amb_binders = "".join(f" (h_amb_{i} : {_expr(content, pid, 'X')})" for i, pid in enumerate(ambient))
    amb_args = "".join(f" h_amb_{i}" for i in range(len(ambient)))
    if isinstance(current_imports, (str, bytes)):
        raise ValueError("current_imports must contain dotted Lean module names")
    imports = list(hand_written_modules() if current_imports is None else current_imports)
    if any(not isinstance(x, str) or not _MODULE.fullmatch(x) for x in imports):
        raise ValueError("current_imports must contain dotted Lean module names")
    # Theory allocates exactly the coordinates used by canonical_certificate,
    # including hidden properties and side conditions; no solver query is run.
    theory = Theory(replace(content))
    try:
        for p in properties:
            theory._v(p)
        for p in ambient:
            theory._v(p)
        variables = list(theory.var)
    finally:
        theory.close()
    q = len(variables)

    def expression(v):
        return content.conditions[v[1:]].lean if v.startswith("?") else _expr(content, v, "X")

    def fin(i):
        return f"⟨{i}, by decide⟩"

    def encoded(pattern):
        return f"(fun i : Fin {n} ↦ ({_word(pattern)} : Nat).testBit i.val)"

    shard_imports = [
        f"import {prefix}.{Path(name).stem}"
        for name in sorted(manifest.get("source_sha256", ()))
        if name.startswith("WitnessShard")
    ]
    lines = [
        "/-",
        "Copyright (c) 2026 David R. MacIver. All rights reserved.",
        "Released under Apache 2.0 license as described in the file LICENSE.",
        "Authors: David R. MacIver",
        "-/",
        "module",
        "import TopologyByExample.Prelude",
        "import TopologyByExample.Crosswalk.AssertDecl",
        "import TopologyByExample.Slices.SparseDecision",
        f"import {prefix}.StudyClassification",
        *shard_imports,
        *("import " + name for name in imports),
        "",
        "/-!",
        "Freshly elaborated statements checked against a retained study bundle.",
        "",
        "The generator was written by Codex (OpenAI's AI model) working under the direction",
        "of David R. MacIver, who reviews it and is responsible for it.",
        "-/",
        GENERATED_STYLE.rstrip(),
        "-- This fresh-context validation module intentionally exports no declarations.",
        "set_option linter.privateModule false",
        "open Set Filter Topology Cardinal",
        "set_option maxRecDepth 20000",
        "set_option Elab.async false",
        "namespace StudyCurrentInterface",
        "universe u",
    ]
    for i, variable in enumerate(variables):
        lines += [f"-- Candidate coordinate {i}: {variable}",
                  "example (X : Type u) [t : TopologicalSpace X] :",
                  f"    @{c}.proposition X t {fin(i)} = ({expression(variable)}) := rfl"]
    for i, pid in enumerate(properties):
        lines += [f"-- Study coordinate {i}: {pid}",
                  "example (X : Type u) [t : TopologicalSpace X] :",
                  f"    @{w}.studyProperty X t {fin(i)} = ({_expr(content, pid, 'X')}) := rfl",
                  f"example : {c}.projection {fin(i)} = ({fin(variables.index(pid))} : Fin {q}) := rfl"]
    for name, expressions in (("proposition", [expression(v) for v in variables]),
                              ("studyProperty", [_expr(content, p, "X") for p in properties])):
        index = "i" if len(expressions) > 1 else "_i"
        label = 'full Boolean theory' if name == 'proposition' else 'ordered study'
        lines += [f"/-- The freshly elaborated topological proposition at each coordinate of the {label}. -/",
                  f"def {name} (X : Type u) [TopologicalSpace X] ({index} : Fin {len(expressions)}) : Prop :=",
                  "  " + _balanced([f"({e})" for e in expressions])]
    for row, prop, size in (("topologyRow", "proposition", q), ("studyRow", "studyProperty", n)):
        lines += [f"/-- The truth values of the freshly elaborated `{prop}` coordinates. -/",
                  f"noncomputable def {row} (X : Type u) [TopologicalSpace X] : Fin {size} → Bool :=",
                  f"  fun i ↦ @decide ({prop} X i) (Classical.propDecidable _)"]
    if ambient:
        amb_prop = " ∧ ".join(f"({_expr(content, pid, 'X')})" for pid in ambient)
        lines += [
            "/-- The freshly elaborated ambient hypotheses assumed for every space in this study. -/",
            f"def ambient (X : Type u) [TopologicalSpace X] : Prop := {amb_prop}",
            "example (X : Type u) [t : TopologicalSpace X] :",
            f"    @{w}.ambient X t = @ambient X t := rfl",
            "/-- The current study assignments realised by topological spaces with carriers in `Type`. -/",
            f"def realisedRows : Set (Fin {n} → Bool) :=",
            "  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @ambient X t ∧ @studyRow X t = r}",
        ]
    else:
        lines += [
            "/-- The current study assignments realised by topological spaces with carriers in `Type`. -/",
            f"def realisedRows : Set (Fin {n} → Bool) :=",
            "  {r | ∃ X : Type, ∃ t : TopologicalSpace X, @studyRow X t = r}",
        ]
    lines += ["example (X : Type u) [t : TopologicalSpace X] :",
              f"    @{w}.studyRow X t = @studyRow X t := rfl",
              "example (X : Type u) [t : TopologicalSpace X] :",
              f"    @{c}.topologyRow X t = @topologyRow X t := rfl",
              f"example : {w}.realisedRows = realisedRows := rfl"]
    for i, pattern in enumerate(manifest["candidate_patterns"]):
        lines += [f"example : {c}.candidates {fin(i)} = {encoded(pattern)} := rfl"]
    for i, entry in enumerate(manifest["witnesses"]):
        index, pattern = entry["proof_index"], entry["pattern"]
        if problem_id := solution_id(entry["recipe"]):
            check_solution(content, problem_id, properties, pattern, ambient)
            guard = "@ambient X t ∧ " if ambient else ""
            stmt = f"∃ X : Type, ∃ t : TopologicalSpace X, {guard}@studyRow X t = {encoded(pattern)}"
            if manifest.get("recipe_table"):
                lines += [f"example : {stmt} := {w}.witnessRows_realised {fin(i)}",
                          f"example : {w}.witnessRows {fin(i)} = {encoded(pattern)} := rfl"]
                continue
            lines += [f"-- Retained solution {problem_id}; table position {i}; pattern {pattern}",
                      f"example : {stmt} := {w}.realises{index}",
                      f"example : {stmt} := {w}.existsRow{index}",
                      f"example : {w}.witnessRows {fin(i)} = {encoded(pattern)} := rfl"]
            continue
        recipe = parse_expr(entry["recipe"])
        validate_unconditional_recipe(content, recipe)
        typ = recipe_type(content, recipe)
        if manifest.get("recipe_table"):
            lines += [f"example : studyRow ({typ}) = {encoded(pattern)} := {w}.realises {fin(i)}",
                      f"example : {w}.witnessRows {fin(i)} = {encoded(pattern)} := rfl"]
            continue
        terms = [_lit(content, pid, bit == "1", typ) for pid, bit in zip(properties, pattern)]
        conjunction = " ∧ ".join(f"({term})" for term in terms)
        if ambient:
            lines += [f"-- Retained witness {index}; table position {i}; pattern {pattern}",
                      f"example : {conjunction} := {w}.witness{index}",
                      f"example : studyRow ({typ}) = {encoded(pattern)} := {w}.realises{index}",
                      "example : ∃ X : Type, ∃ t : TopologicalSpace X,",
                      f"    @ambient X t ∧ @studyRow X t = {encoded(pattern)} := {w}.existsRow{index}",
                      f"example : {w}.witnessRows {fin(i)} = {encoded(pattern)} := rfl"]
        else:
            lines += [f"-- Retained witness {index}; table position {i}; pattern {pattern}",
                      f"example : {conjunction} := {w}.witness{index}",
                      f"example : studyRow ({typ}) = {encoded(pattern)} := {w}.realises{index}",
                      "example : ∃ X : Type, ∃ t : TopologicalSpace X,",
                      f"    @studyRow X t = {encoded(pattern)} := {w}.existsRow{index}",
                      f"example : {w}.witnessRows {fin(i)} = {encoded(pattern)} := rfl"]
    lines += [
        "example (X : Type u) [TopologicalSpace X] :",
        f"    studyRow X = fun i ↦ topologyRow X ({c}.projection i) := {cl}.row_agreement X",
        f"example (X : Type u) [TopologicalSpace X]{amb_binders} :",
        f"    ∃ j, (fun i ↦ topologyRow X ({c}.projection i)) = {c}.candidates j :=",
        f"  {c}.topology_coverage X{amb_args}",
        f"theorem topology_cover (X : Type u) [TopologicalSpace X]{amb_binders} :",
        f"    ∃ i, studyRow X = {c}.candidates i := {cl}.topology_cover X{amb_args}",
        f"example (r : Fin {n} → Bool) (hr : r ∈ realisedRows) :",
        f"    ∃ i, r = {c}.candidates i := {cl}.cover r hr",
        f"example : ∀ i, {w}.witnessRows i ∈ realisedRows := {w}.witnessRows_realised",
        f"example : Function.Injective {w}.witnessRows := {w}.witnessRows_injective",
        f"example : {m} ≤ realisedRows.ncard := {w}.lower_bound",
        f"example : realisedRows.ncard ≤ {k} := {cl}.upper_bound",
        f"theorem bounds : realisedRows.ncard ∈ Set.Icc {m} {k} := {cl}.bounds",
        f"example : (Fin {n} → Bool) → TopologyByExample.Slices.Sparse.Outcome {m} {k} := {cl}.classify",
        f"example (r : Fin {n} → Bool) : {cl}.classify r =",
        f"    TopologyByExample.Slices.Sparse.classify {w}.witnessRows {c}.candidates r := rfl",
        f"theorem classify_correct (r : Fin {n} → Bool) :",
        "    TopologyByExample.Slices.Sparse.Outcome.Correct realisedRows",
        f"      {w}.witnessRows {c}.candidates r ({cl}.classify r) := {cl}.classify_correct r",
        "assert_standard_axioms topology_cover",
        "assert_standard_axioms bounds",
        "assert_standard_axioms classify_correct",
        "end StudyCurrentInterface",
        "",
    ]
    return scoped_heartbeats("\n".join(lines))
