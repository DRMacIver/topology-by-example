"""Generate ``lean/TopologyByExample/Generated/ContentCheck.lean`` from ``content/``.

The content is the source of truth; ``lake build`` is the check that it agrees with Lean. The
generated file

* asserts every Mathlib cross-id (kind and module, from the Mathlib crosswalk) with
  ``assert_decl``;
* elaborates every property's ``lean`` expression as a ``Prop`` about a space ``X``, every
  operator's template as a topological space, and every space's ``lean`` type as a topological
  space;
* for every theorem with status ``lean``, states it from the content (implications over an
  arbitrary space; transfer theorems over arbitrary argument spaces) and proves it by the named
  declaration, by ``lean_proof``, or by instance search (``lean: instance``);
* for every property with a ``definition_note``, confirms that the declarations proving its prose
  definition equivalent to the formal one exist;
* for every asserted value with status ``lean`` (of a main or a secondary property), states the
  property (or its negation) at the space's Lean type and proves it the same way;
* for every case of an independent value with status ``lean``, states that the case's axiom
  statements (hypotheses, in order; ``~a`` is the negation of ``a``) imply the property (or its
  negation) at the space's Lean type, and proves it by the named declaration or ``lean_proof``;
* for every result about a space (``spaces/<id>/results/``) with status ``lean``, as for a general
  theorem, confirms that the declaration exists and depends only on the standard axioms (its
  statement is prose: that the page says what the declaration says is the content checker's job).

An implication proved by a named declaration (``lean: <name>``, no ``lean_proof``) is applied to
its hypotheses that are not type classes, in order, as explicit arguments; class hypotheses are
found by instance search. The file opens ``Set Filter Topology Cardinal``, the context in which
the Mathlib crosswalk's expressions are elaborated, so property expressions may use its notation.

It also generates ``lean/TopologyByExample/Generated/SliceCheck.lean`` (:func:`render_slices`):
for every slice with a hand-written Lean module ``TopologyByExample.Slices.<Id>`` (``s1`` ->
``S1``), it checks that module's data against the content (property order and expressions, the
Horn clauses, single implications and chains, in the algorithm's priority order, the base rows and
the top space) and that the Lean algorithm ``SliceData.solve`` gives exactly the Python
:func:`~.slices.decide` result on every row (the Python table is emitted as data and compared by
``decide``). For a study with open rows it checks the module's ``openRows`` against the content's
open rows and compares ``SliceData.solveExcept`` with Python on every row through a compact
``List OutcomeCode`` (by ``decide +kernel``). If the slice's ``lean`` field names its correctness
and completeness theorems, it checks that they exist, have the expected statements (for a study
with open rows, those of ``solveExcept`` and of completeness outside the open rows) and use only
Lean's standard axioms; likewise its ``count`` theorem (the number of realised rows: the number of
consistent rows, or for a study with open rows at least that number less the open rows), and each
entry of the slice's ``conditional`` list (completeness, and the count, with the recorded axioms'
statements as hypotheses in order; for an entry with ``except`` combinations, completeness outside
the Lean list of excepted rows it names, checked to be exactly the content's open rows with those
combinations, and the count as a range). Witness expressions are emitted with the shared tree
constructor ``Expr.node``; a study whose witnesses are products (slice attribute ``combine:
product``; the default is ``sum``) reads them through the product combinator, so its correctness
theorem must have the shape ``(data.solve r).CorrectBy .prod data prop B r``. Finally, it confirms that the Lean declarations an open
problem's ``lean`` list names exist and use only the standard axioms. The file imports each
formalised slice's module and every module under ``Slices/<Id>/``, and, when a problem names Lean
results, every hand-written module under ``Axioms/``, ``Operators/``, ``Spaces/`` and ``Theorems/``.

So the content and the Lean cannot drift. Run ``uv run tools/gen_content_check.py [--check]``.
"""

from __future__ import annotations

import hashlib
import re
import sys
from pathlib import Path
from typing import Any

from . import REPO_ROOT
from .content import space_requirements
from .content import (CONTENT_DIR, Content, Theorem, induced_clauses, load_content, mathlib_declarations,
                      substitute, validate_content)
from .mathlib_crosswalk import CLASS_EXPR_RE, LEAN_DIR, _substitute_x, _wrap

GENERATED = LEAN_DIR / "TopologyByExample" / "Generated" / "ContentCheck.lean"
GENERATED_MODULE = "TopologyByExample.Generated.ContentCheck"
CONTENT_SHARD_THRESHOLD = 64
THEOREM_SHARD_COUNT = 4
INDUCED_SHARD_COUNT = 8
SPACE_SHARD_COUNT = 16
GENERATOR = "tools/gen_content_check.py"
SLICE_GENERATED = LEAN_DIR / "TopologyByExample" / "Generated" / "SliceCheck.lean"
SLICE_GENERATED_MODULE = "TopologyByExample.Generated.SliceCheck"
#: Hand-written Lean the content may name: every module under these directories is imported.
# The triple proofs include generated corollaries. Like the hand-written
# lemmas they use, these are upstream of the canonical content checks.
HAND_WRITTEN_DIRS = ("Axioms", "Cardinals", "ForbiddenTriples", "Operators", "Spaces", "Theorems")
#: Mathlib's per-command style linters for hand-written source, switched off in large generated
#: modules: over thousands of generated declarations they are a large share of elaboration
#: (``dupNamespace`` rescans every declaration range in the file, so it is quadratic). Generated
#: names repeat no namespace, carry no instance hypotheses, and are not prose. Only style
#: linters belong here, never one that catches a real defect (unused variables, deprecations).
GENERATED_STYLE_LINTERS = (
    "dupNamespace", "unnecessarySeqFocus", "style.docString", "style.nameCheck",
    "internalConstructors", "tacticAnalysis", "overlappingInstances", "concreteInstances",
    "unusedDecidableInType", "unusedFintypeInType", "style.whitespace",
)


def generated_linter_options(comment: str) -> str:
    """The Lean commands switching off :data:`GENERATED_STYLE_LINTERS`, after a ``--`` comment."""
    return f"-- {comment}\n" + "".join(f"set_option linter.{name} false\n" for name in GENERATED_STYLE_LINTERS)

_HEADER = """\
/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{imports}

/-!
# Machine check of the canonical content

GENERATED by `{generator}` from `content/`. Do not edit by hand: change the
content and regenerate. The Python tests fail if this file is out of date.

Every theorem and every asserted property value of a space whose verification status in
`content/` is `lean` is stated here from the content (the property expressions of
`content/properties/`, instantiated at the space's Lean type or at the operator's Lean
construction) and proved by the declaration the content names, or by instance search. The
Mathlib declarations the content cites are checked for kind and module. If the content and the
Lean drift apart, `lake build` fails.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped.
set_option linter.style.longLine false
-- The conditions on a family's parameters are bound by name (`h_<condition>`), so that proofs can
-- refer to them, whether or not a given proof does.
set_option linter.unusedVariables false
-- This validation-only module intentionally exports no named declarations.
set_option linter.privateModule false
""" + generated_linter_options(
    "Per-command style linters for hand-written source are a large share of this module's cost.") + """
universe u v

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.ContentCheck
"""

ARG_VARS = ("X", "Y", "Z", "W")


_HW_MODULES_CACHE: dict[Path, tuple[tuple[tuple[str, int], ...], tuple[str, ...]]] = {}


def hand_written_modules(lean_dir: Path = LEAN_DIR) -> list[str]:
    import os

    root = lean_dir.resolve()
    tbe = root / "TopologyByExample"
    dir_mtimes: list[tuple[str, int]] = []
    scan_dirs: list[tuple[str, Path]] = []
    for d in HAND_WRITTEN_DIRS:
        base = tbe / d
        if base.is_dir():
            # Track directory mtimes (including nested subdirectories) so added/removed files invalidate immediately.
            for dirpath, dirnames, _ in os.walk(base):
                dirnames.sort()
                st = os.stat(dirpath)
                dir_mtimes.append((dirpath, st.st_mtime_ns))
            scan_dirs.append((d, base))
    sig = tuple(dir_mtimes)
    cached = _HW_MODULES_CACHE.get(root)
    if cached is not None and cached[0] == sig:
        return list(cached[1])
    out = []
    for d, base in scan_dirs:
        files: list[str] = []
        for dirpath, dirnames, filenames in os.walk(base):
            dirnames.sort()
            rel_dir = os.path.relpath(dirpath, root)
            prefix = rel_dir.replace(os.sep, ".")
            for fn in filenames:
                if fn.endswith(".lean"):
                    files.append(f"{prefix}.{fn[:-5]}")
        files.sort()
        out.extend(files)
    _HW_MODULES_CACHE[root] = (sig, tuple(out))
    return out


_DECL_INDEX_CACHE: dict[tuple[Path, tuple[str, ...]], tuple[dict[str, set[str]], set[str], dict[str, set[str]], dict[str, set[str]]]] = {}

_DECL_LINE_RE = re.compile(
    r"^(?:@\[.*?\]\s*)*(?:(?:public|private|protected|noncomputable|scoped|local|unsafe)\s+)*"
    r"(def|abbrev|theorem|lemma|structure|inductive|class|opaque)\s+([A-Za-z0-9_.']+)"
)
_INST_LINE_RE = re.compile(
    r"^(?:@\[.*?\]\s*)*(?:(?:public|private|protected|noncomputable|scoped|local)\s+)*"
    r"instance\b(.*)$"
)
_IMPORT_LINE_RE = re.compile(
    r"^(?:public )?(?:meta )?import(?: all)? (TopologyByExample\.[A-Za-z0-9_.]+)"
)
_TBE_REF_RE = re.compile(r"TopologyByExample(?:\.[A-Za-z0-9_']+)+")
_DOTTED_REF_RE = re.compile(r"\b[A-Za-z_][A-Za-z0-9_']*(?:\.[A-Za-z_][A-Za-z0-9_']+)+")


def _qualified_name(ns: list[str], name: str) -> str:
    if name.startswith("_root_."):
        return name.removeprefix("_root_.")
    return ".".join([*ns, name])


def _hand_written_index(lean_dir: Path = LEAN_DIR):
    """Index declared symbols and global instance modules across hand-written Lean files."""
    modules = tuple(hand_written_modules(lean_dir))
    key = (lean_dir.resolve(), modules)
    cached = _DECL_INDEX_CACHE.get(key)
    if cached is not None:
        return cached
    decl_to_mods: dict[str, set[str]] = {}
    mod_imports: dict[str, set[str]] = {}
    has_instance: set[str] = set()
    for mod in modules:
        path = lean_dir.joinpath(*mod.split(".")).with_suffix(".lean")
        text = path.read_text(encoding="utf-8")
        imps: set[str] = set()
        stack: list[tuple[str, str | None]] = []
        for line in text.splitlines():
            s = line.strip()
            mi = _IMPORT_LINE_RE.match(s)
            if mi:
                imps.add(mi.group(1))
                continue
            m = re.match(r"^namespace\s+([A-Za-z0-9_.]+)", s)
            if m:
                for seg in m.group(1).split("."):
                    stack.append(("ns", seg))
                continue
            m = re.match(r"^section(?:\s+([A-Za-z0-9_.]+))?\s*$", s)
            if m:
                stack.append(("sec", m.group(1)))
                continue
            m = re.match(r"^end(?:\s+([A-Za-z0-9_.]+))?\s*$", s)
            if m and stack:
                target_end = m.group(1)
                if target_end is None:
                    stack.pop()
                else:
                    segs = target_end.split(".")
                    for seg in reversed(segs):
                        while stack:
                            _, nm = stack.pop()
                            if nm == seg:
                                break
                continue
            ns = [nm for kind, nm in stack if kind == "ns" and nm is not None]
            md = _DECL_LINE_RE.match(s)
            if md:
                name = md.group(2)
                full = _qualified_name(ns, name)
                decl_to_mods.setdefault(full, set()).add(mod)
                continue
            minst = _INST_LINE_RE.match(s)
            if minst:
                # Local instances never escape the module that declares them.
                if "local" in s.split("instance", 1)[0].split():
                    continue
                has_instance.add(mod)
                rest = re.sub(r"^\(priority\s*:=\s*[^)]+\)\s*", "", minst.group(1).strip())
                nm_m = re.match(r"^([A-Za-z_][A-Za-z0-9_.']*)\b", rest)
                if nm_m and nm_m.group(1) not in ("where", "by"):
                    iname = nm_m.group(1)
                    full = _qualified_name(ns, iname)
                    decl_to_mods.setdefault(full, set()).add(mod)
        mod_imports[mod] = imps

    def imports_any_space(mod: str) -> bool:
        seen: set[str] = set()
        queue = list(mod_imports.get(mod, ()))
        while queue:
            cur = queue.pop()
            if cur in seen:
                continue
            seen.add(cur)
            if cur.startswith("TopologyByExample.Spaces."):
                return True
            queue.extend(mod_imports.get(cur, ()))
        return False

    # Core instance modules (in Axioms/Operators/Theorems) that do not depend on any Spaces.* file
    # are always safe to include for global/operator/Mathlib typeclass synthesis without coupling
    # generated files to unrelated space definitions.
    core_instance_mods = {
        mod for mod in has_instance
        if not mod.startswith(("TopologyByExample.Spaces.", "TopologyByExample.Cardinals."))
        and not imports_any_space(mod)
    }
    # Companion Spaces.* modules that define typeclass instances for spaces declared in
    # another Spaces.* module (e.g. Spaces.WheelAdditionalProperties -> Spaces.WheelWithoutHub)
    # without declaring their own TopologicalSpace: pull them in whenever the base space module
    # is selected so `lean: instance` checks always find the companion instances.
    space_ext_instances: dict[str, set[str]] = {}
    for mod in has_instance:
        if mod.startswith("TopologyByExample.Spaces."):
            path = lean_dir.joinpath(*mod.split(".")).with_suffix(".lean")
            text = path.read_text(encoding="utf-8")
            if "instance " in text and "TopologicalSpace " not in re.sub(r"\[[^\]]*TopologicalSpace[^\]]*\]", "", text):
                # A companion may import an intermediate proof module rather
                # than the carrier directly (for example LambdaMetacompactness).
                # Follow only space imports, retaining a cycle guard.
                pending, seen = list(mod_imports.get(mod, ())), {mod}
                while pending:
                    imp = pending.pop()
                    if imp in seen or not imp.startswith("TopologyByExample.Spaces."):
                        continue
                    seen.add(imp)
                    space_ext_instances.setdefault(imp, set()).add(mod)
                    pending.extend(mod_imports.get(imp, ()))
    result = (decl_to_mods, core_instance_mods, mod_imports, space_ext_instances)
    _DECL_INDEX_CACHE[key] = result
    return result


def needed_hand_written_modules(
    text: str, lean_dir: Path = LEAN_DIR, *, extra_modules=(), include_core_instances: bool = True,
) -> list[str]:
    """Return a minimal deterministic subset of hand-written modules needed by ``text``.

    Resolves every ``TopologyByExample.*`` and dotted project identifier referenced in ``text``
    to its defining module, plus core non-space instance providers and companion space-instance
    modules so typeclass synthesis always succeeds without coupling the file to unrelated spaces.
    """
    modules = hand_written_modules(lean_dir)
    if not modules:
        return []
    decl_to_mods, core_instance_mods, _, space_ext_instances = _hand_written_index(lean_dir)
    selected: set[str] = (set(core_instance_mods) if include_core_instances else set()) | set(extra_modules)
    for ref in _TBE_REF_RE.findall(text):
        parts = ref.split(".")
        for k in range(len(parts), 1, -1):
            pref = ".".join(parts[:k])
            if pref in decl_to_mods:
                selected.update(decl_to_mods[pref])
                break
    for ref in _DOTTED_REF_RE.findall(text):
        if ref in decl_to_mods:
            selected.update(decl_to_mods[ref])
    # Pull in companion instance-provider modules for any selected Spaces.* module.
    for mod in list(selected):
        if mod in space_ext_instances:
            selected.update(space_ext_instances[mod])
    return [m for m in modules if m in selected]


def _expr(c: Content, prop: str, term: str) -> str:
    e = c.properties[prop].lean
    assert e is not None
    return _substitute_x(e, term)


def _lit(c: Content, prop: str, value: bool, term: str) -> str:
    e = _expr(c, prop, term)
    return e if value else f"¬({e})"


def _binder(c: Content, prop: str, value: bool, term: str, i: int) -> str:
    e = _expr(c, prop, term)
    if value and CLASS_EXPR_RE.match(c.properties[prop].lean or ""):
        return f"[{e}]"
    return f"(h{i} : {_lit(c, prop, value, term)})"


def _proof(lean: str, lean_proof: str | None) -> str:
    if lean_proof is not None:
        return lean_proof
    return "inferInstance" if lean == "instance" else lean


def _axiom_binders(c: Content, t: Theorem) -> list[str]:
    return [f"(a{i} : {axiom_statement(c, a)})" for i, a in enumerate(t.axioms, 1)]


def _space_binders(vars_: list[str]) -> list[str]:
    return [f"({' '.join(vars_)} : Type u)"] + [f"[TopologicalSpace {v}]" for v in vars_]


def _condition_binders(c: Content, t: Theorem, term: dict) -> list[str]:
    """Binders for a theorem's side conditions (after its property hypotheses): a class as an
    instance binder, anything else as an explicit hypothesis ``(cN : ...)``."""
    out = []
    for i, (role, cid) in enumerate(t.conditions, start=1):
        e = _substitute_x(c.conditions[cid].lean, term[role])
        out.append(f"[{e}]" if CLASS_EXPR_RE.match(c.conditions[cid].lean) else f"(c{i} : {e})")
    return out


def _implication(c: Content, t: Theorem) -> list[str]:
    hyps = [_binder(c, p, v, "X", i) for i, (p, v) in enumerate(t.hypotheses, start=1)]
    hyps += _condition_binders(c, t, {None: "X"})
    binders = _axiom_binders(c, t) + _space_binders(["X"]) + hyps
    concl = "False" if t.conclusion is None else _lit(c, *t.conclusion, "X")
    proof = _proof(t.lean, t.lean_proof)
    if t.lean_proof is None and t.lean != "instance":
        # A named declaration takes the class hypotheses by instance search and the others, in
        # order, as explicit arguments.
        explicit = [f"a{i}" for i in range(1, len(t.axioms) + 1)] + [
            b[1:].split(" :", 1)[0] for b in hyps if b.startswith("(")]
        proof = " ".join([proof] + explicit)
    return [f"example {' '.join(binders)} :", f"    {concl} :=", f"    {proof}"]


def _general(t: Theorem) -> list[str]:
    """A general theorem: its statement is prose, so the check confirms that the declaration
    exists (the site's "See it in Lean" target) and depends only on the standard axioms. That the
    page states exactly what the declaration says is the content checker's responsibility."""
    return [f"noncomputable example := @{t.lean}", f"assert_standard_axioms {t.lean}"]


def _transfer(c: Content, t: Theorem) -> list[str]:
    op = c.operators[t.operator]
    vars_ = list(ARG_VARS[: op.arity])
    result = op.lean.format(**{f"arg{i}": v for i, v in enumerate(vars_, start=1)})
    term = {"result": result, **{f"arg{i}": v for i, v in enumerate(vars_, start=1)}}
    binders = _axiom_binders(c, t) + _space_binders(vars_) + _condition_binders(c, t, term)
    proof = _proof(t.lean, t.lean_proof)
    if t.axioms and t.lean_proof is None and t.lean != "instance":
        proof += " " + " ".join(f"a{i}" for i in range(1, len(t.axioms) + 1))
    if t.rule == "iff-all":
        p = t.rule_property
        rhs = " ∧ ".join(f"({_expr(c, p, v)})" for v in vars_)
        out = [f"example {' '.join(binders)} :", f"    ({_expr(c, p, term['result'])}) ↔ {rhs} :=", f"    {proof}"]
        if t.forward_lean is not None:
            # the forward direction, with no side condition
            # (a named declaration takes the class hypotheses by instance search, the others explicitly)
            hyps = [_binder(c, p, True, v, i) for i, v in enumerate(vars_, start=1)]
            fwd = _proof(t.forward_lean, None)
            if t.forward_lean != "instance":
                fwd = " ".join([fwd] + [f'a{i}' for i in range(1,len(t.axioms)+1)] +
                                [b[1:].split(" :", 1)[0] for b in hyps if b.startswith("(")])
            out += ["", f"example {' '.join(_axiom_binders(c, t) + _space_binders(vars_) + hyps)} :", f"    {_expr(c, p, term['result'])} :=",
                    f"    {fwd}"]
        return out
    if t.rule == "all-implies":
        p = t.rule_property
        hyps = [_binder(c, p, True, v, i) for i, v in enumerate(vars_, start=1)]
        return [f"example {' '.join(binders + hyps)} :", f"    {_expr(c, p, term['result'])} :=", f"    {proof}"]
    parts = []
    for cl in t.clauses:
        neg = [_lit(c, p, True, term[r]) if not v else _lit(c, p, False, term[r]) for r, p, v in cl if not v]
        pos = [_lit(c, p, True, term[r]) for r, p, v in cl if v]
        concl = " ∨ ".join(f"({x})" for x in pos) or "False"
        parts.append("(" + " → ".join([f"({x})" for x in neg] + [concl]) + ")")
    return [f"example {' '.join(binders)} :", f"    {' ∧ '.join(parts)} :=", f"    {proof}"]


def _characterisation_concl(c: Content, t: Theorem, term: str = "X") -> str:
    """``Nonempty (X ≃ₜ T₁) ∨ … ∨ Nonempty (X ≃ₜ Tₖ)`` for the listed spaces' Lean types."""
    return " ∨ ".join(f"Nonempty ({term} ≃ₜ {_wrap(c.spaces[s].lean['type'])})" for s in t.spaces)


def _characterisation_binders(c: Content, t: Theorem) -> tuple[list[str], list[str]]:
    """The binders of a characterisation's statement after the space ``X`` (hypotheses, then side
    conditions) and the names of the explicit ones, in order."""
    hyps = [_binder(c, p, v, "X", i) for i, (p, v) in enumerate(t.hypotheses, start=1)]
    hyps += _condition_binders(c, t, {None: "X"})
    return hyps, [b[1:].split(" :", 1)[0] for b in hyps if b.startswith("(")]


def _characterisation(c: Content, t: Theorem) -> list[str]:
    """A characterisation: every space satisfying the hypotheses is homeomorphic to one of the listed
    spaces. The declaration takes the space as an argument named ``X`` (passed by name, so it may be
    explicit or implicit), its class hypotheses by instance search and the others explicitly, in
    order."""
    hyps, explicit = _characterisation_binders(c, t)
    binders = _space_binders(["X"]) + hyps
    proof = " ".join([f"{t.lean} (X := X)"] + explicit)
    return [f"example {' '.join(binders)} :", f"    {_characterisation_concl(c, t)} :=", f"    {proof}"]


def _invariance(c: Content, pid: str) -> list[str]:
    """A property's invariance under homeomorphism: ``X ≃ₜ Y → (P X ↔ P Y)``."""
    p = c.properties[pid]
    return [f"example {{X : Type u}} {{Y : Type v}} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :",
            f"    ({_expr(c, pid, 'X')}) ↔ ({_expr(c, pid, 'Y')}) :=",
            f"    {p.lean_invariant} e"]


def _ident(text: str) -> str:
    return text.replace("-", "_")


def _and_proj(term: str, idx: int, total: int) -> str:
    """Project element ``idx`` (0-based) from a right-nested ``total``-way conjunction."""
    if total == 1:
        return term
    out = term
    for _ in range(idx):
        out = f"({out}).2"
    if idx < total - 1:
        out = f"({out}).1"
    return out


def _and_intro(terms: list[str]) -> str:
    """Build a right-nested conjunction proof from ``terms``."""
    assert terms
    if len(terms) == 1:
        return terms[0]
    return f"⟨{terms[0]}, {_and_intro(terms[1:])}⟩"


class _ValueProver:
    """Lean proofs of the values of spaces' rows derived without characterisations.

    Supports asserted values, implications (with recorded side conditions), and forward transfers
    (``iff-all``, ``all-implies``, and general clause transfers) on constructed spaces. When
    ``top_level`` is False (default, for standalone ``_induced`` blocks), steps are emitted as
    ``have`` lines inside a single tactic block. When ``top_level`` is True, each ``(sid, prop)``
    and ``(sid, cid)`` is emitted once as a ``private theorem`` so every characterisation in a
    shard can share the verified space values without duplicating proofs.
    """

    def __init__(self, c: Content, sid: str | None = None, *, top_level: bool = False):
        self.c = c
        self.sid = sid
        self.top_level = top_level
        self.lines: list[str] = []
        self.done: dict[tuple[str, str], str] = {}
        self.cond_done: dict[tuple[str, str], str] = {}
        self._rows: dict[str, object] = {}
        self.lemmas = 0
        if sid is not None:
            self._row(sid)

    def _row(self, sid: str):
        if sid not in self._rows:
            from .content import space_row

            if space_requirements(self.c, sid):
                raise ValueError(f"{sid}: conditional-existence witnesses are not supported in characterisations")
            self._rows[sid] = space_row(self.c, sid, induced=False)
        return self._rows[sid]

    def _ty(self, sid: str) -> str:
        return self.c.spaces[sid].lean["type"]

    def lit(self, prop: str, value: bool, sid: str | None = None) -> str:
        s = self.sid if sid is None else sid
        assert s is not None
        return _lit(self.c, prop, value, self._ty(s))

    def _val_name(self, sid: str, prop: str) -> str:
        if not self.top_level and sid == self.sid:
            return f"v_{_ident(prop)}"
        return f"v_{_ident(sid)}__{_ident(prop)}"

    def _cond_name(self, sid: str, cid: str) -> str:
        if not self.top_level and sid == self.sid:
            return f"c_{_ident(cid)}"
        return f"c_{_ident(sid)}__{_ident(cid)}"

    def _emit_fact(self, name: str, typ: str, body_lines: list[str]) -> None:
        if self.top_level:
            if len(body_lines) == 1:
                self.lines.append(f"private theorem {name} : {typ} := {body_lines[0]}")
            else:
                self.lines.append(f"private theorem {name} : {typ} := by")
                self.lines.extend(f"  {ln}" for ln in body_lines)
        else:
            if len(body_lines) == 1:
                self.lines.append(f"have {name} : {typ} := {body_lines[0]}")
            else:
                self.lines.append(f"have {name} : {typ} := by")
                self.lines.extend(f"  {ln}" for ln in body_lines)

    def _prove_family_value(self, sid: str, v, name: str, typ: str) -> str:
        from .content import condition_closure

        sp = self.c.spaces[sid]
        f = self.c.families[sp.family]
        if v.status != "lean":
            raise ValueError(f"{sid}/{v.subject}: family value {v.key} is not Lean-verified")
        closure = condition_closure(f, sp.hypothesis)
        need: list[str] = []

        def add(x: str) -> None:
            if x in need or closure.get(x) is None:
                return
            add(closure[x])
            need.append(x)

        for x in v.when:
            add(x)
        b = re.sub(r"\bType\s+u\b", "Type", f.lean["binders"])
        hyp_binders = [_cond_binder(f, x) for x in sp.hypothesis]
        hyp = " ".join(hyp_binders)
        self.lemmas += 1
        fv = f"fv_{self.lemmas}"
        step_lines: list[str] = [
            f"have {fv} {b}{' ' + hyp if hyp else ''} : {_family_value_stmt(self.c, f, v)} := by",
        ]
        for x in need:
            parent = f.conditions[closure[x]]
            step_lines.append(
                f"  have {_cond_name(x)} : {f.conditions[x].lean} := {parent.implies_proof or 'inferInstance'}"
            )
        step_lines.append(f"  exact {_family_value_proof(f, v)}")
        explicit_hyps: list[str] = []
        for idx, cid in enumerate(sp.hypothesis, start=1):
            hc = f"hc_{idx}"
            cstmt = substitute(f.conditions[cid].lean, sp.witness)
            cproof = sp.witness_proofs.get(cid, "inferInstance")
            step_lines.append(f"have {hc} : {cstmt} := {cproof}")
            if hyp_binders[idx - 1].startswith("("):
                explicit_hyps.append(hc)
        wargs = [f"({k} := {val})" for k, val in sp.witness.items()]
        term = " ".join([fv, *wargs, *explicit_hyps])
        if self.top_level:
            self._emit_fact(name, typ, [*step_lines, f"exact {term}"])
        else:
            self.lines.extend(step_lines)
            self.lines.append(f"have {name} : {typ} := {term}")
        return name

    def condition(self, cid: str, sid: str | None = None) -> str:
        from .content import applicable_family_values

        s = self.sid if sid is None else sid
        assert s is not None
        key = (s, cid)
        if key in self.cond_done:
            return self.cond_done[key]
        sp = self.c.spaces[s]
        name = self._cond_name(s, cid)
        e = _substitute_x(self.c.conditions[cid].lean, self._ty(s))
        sc = sp.conditions.get(cid)
        if sc is not None and sc.status == "lean":
            self._emit_fact(name, e, [_proof(sc.lean, sc.lean_proof)])
            self.cond_done[key] = name
            return name
        if sp.family is not None and sp.family in self.c.families:
            for fv in applicable_family_values(self.c, s):
                if fv.subject == cid and fv.value is True and fv.status == "lean":
                    self._prove_family_value(s, fv, name, e)
                    self.cond_done[key] = name
                    return name
        cond = self.c.conditions[cid]
        row = self._row(s)
        for pid, val in cond.implied_by:
            d = row.derivations.get(pid)
            if d is not None and d.value == val:
                pname = self.prove(pid, sid=s)
                self.lemmas += 1
                ic = f"ic_{self.lemmas}"
                body = [
                    f"have {ic} (X : Type) [TopologicalSpace X] : ({_lit(self.c, pid, val, 'X')}) → ({cond.lean}) := {cond.implied_by_proof}",
                    f"exact {ic} {_wrap(self._ty(s))} {pname}",
                ]
                self._emit_fact(name, e, body)
                self.cond_done[key] = name
                return name
        raise ValueError(f"{s}: the side condition {cid} is not recorded with a Lean proof")

    def _prove_implication(self, sid: str, prop: str, d, t) -> str:
        ty = self._ty(sid)
        name = self._val_name(sid, prop)
        premises = {p: self.prove(p, sid=sid) for _, p, _ in d.premises}
        conds = [self.condition(cid, sid=sid) for _, cid in t.conditions]
        self.lemmas += 1
        lemma = f"i_{self.lemmas}"
        use_var = self.top_level or (t.lean_proof is not None and bool(re.search(r"\bX\b", t.lean_proof)))
        term_ty = "X" if use_var else ty
        hyps = [f"({_lit(self.c, p, v, term_ty)})" for p, v in t.hypotheses]
        hyps += [f"({_substitute_x(self.c.conditions[cid].lean, term_ty)})" for _, cid in t.conditions]
        concl = "False" if t.conclusion is None else _lit(self.c, *t.conclusion, term_ty)
        names = [f"h{i}" for i in range(1, len(t.hypotheses) + 1)] + [f"c{i}" for i in range(1, len(t.conditions) + 1)]
        proof = _proof(t.lean, t.lean_proof)
        if t.lean_proof is None and t.lean != "instance":
            explicit = [f"h{i}" for i, (p, v) in enumerate(t.hypotheses, start=1)
                        if not (v and CLASS_EXPR_RE.match(self.c.properties[p].lean or ""))]
            explicit += [f"c{i}" for i, (_, cid) in enumerate(t.conditions, start=1)
                         if not CLASS_EXPR_RE.match(self.c.conditions[cid].lean)]
            proof = " ".join([proof] + explicit)
        lemma_head = f"{lemma} (X : Type) [TopologicalSpace X]" if use_var else lemma
        lemma_call = f"{lemma} {_wrap(ty)}" if use_var else lemma

        def apply(free: str | None) -> str:
            args = [free if (free is not None and p == prop) else premises[p] for p, _ in t.hypotheses] + conds
            return f"({lemma_call} {' '.join(args)})"

        if t.conclusion is not None and t.conclusion[0] == prop:
            term = apply(None)
        else:
            j = next(v for p, v in t.hypotheses if p == prop)
            inner = apply("hj")
            if t.conclusion is None:
                false = inner
            elif t.conclusion[1]:
                false = f"{premises[t.conclusion[0]]} {inner}"
            else:
                false = f"{inner} {premises[t.conclusion[0]]}"
            term = f"fun hj ↦ {false}" if j else f"Classical.byContradiction fun hj ↦ {false}"

        if self.top_level:
            body = [
                f"have {lemma_head} : {' → '.join(hyps + [concl])} := by",
                f"  intro {' '.join(names)}",
                f"  exact ({proof} : {concl})",
                f"exact {term}",
            ]
            self._emit_fact(name, self.lit(prop, d.value, sid), body)
        else:
            self.lines.append(f"have {lemma_head} : {' → '.join(hyps + [concl])} := by")
            self.lines.append(f"  intro {' '.join(names)}")
            self.lines.append(f"  exact ({proof} : {concl})")
            self.lines.append(f"have {name} : {self.lit(prop, d.value, sid)} := {term}")
        return name

    def _prove_transfer(self, sid: str, prop: str, d, t) -> str:
        sp = self.c.spaces[sid]
        if sp.operator != t.operator or t.axioms:
            raise ValueError(f"{sid}/{prop}: transfer theorem {t.id} cannot be replayed directly")
        op = self.c.operators[t.operator]
        vars_ = list(ARG_VARS[: op.arity])
        role_sid = {"result": sid, **{f"arg{i}": a for i, a in enumerate(sp.args, start=1)}}
        arg_tys = [_wrap(self._ty(a)) for a in sp.args]
        result_var = op.lean.format(**{f"arg{i}": v for i, v in enumerate(vars_, start=1)})
        var_term = {"result": result_var, **{f"arg{i}": v for i, v in enumerate(vars_, start=1)}}
        space_binders = [f"({' '.join(vars_)} : Type)"] + [f"[TopologicalSpace {v}]" for v in vars_]
        cond_binders = _condition_binders(self.c, t, var_term)
        name = self._val_name(sid, prop)
        self.lemmas += 1
        tr = f"tr_{self.lemmas}"
        have_all_conds = True
        for r, cid in t.conditions:
            rs = role_sid[r]
            rsp = self.c.spaces[rs]
            sc = rsp.conditions.get(cid)
            if sc is not None and sc.status == "lean":
                continue
            if rsp.family is not None and rsp.family in self.c.families:
                from .content import applicable_family_values
                if any(fv.subject == cid and fv.value is True and fv.status == "lean"
                       for fv in applicable_family_values(self.c, rs)):
                    continue
            rrow = self._row(rs)
            if any((rd := rrow.derivations.get(pid)) is not None and rd.value == val
                   for pid, val in self.c.conditions[cid].implied_by):
                continue
            have_all_conds = False
            break

        # Collect local `have` lines needed inside this proof block
        step_lines: list[str] = []

        def ensure_conds() -> list[str]:
            explicit_conds: list[str] = []
            for (r, cid), cb in zip(t.conditions, cond_binders):
                cname = self.condition(cid, sid=role_sid[r])
                if cb.startswith("("):
                    explicit_conds.append(cname)
                elif self.top_level:
                    e = _substitute_x(self.c.conditions[cid].lean, self._ty(role_sid[r]))
                    step_lines.append(f"have _ : {e} := {cname}")
            return explicit_conds

        if t.rule == "iff-all" and d.value and not have_all_conds and t.forward_lean is not None:
            p = t.rule_property
            hyps = [_binder(self.c, p, True, v, i) for i, v in enumerate(vars_, start=1)]
            fwd = _proof(t.forward_lean, None)
            if t.forward_lean != "instance":
                fwd = " ".join([fwd] + [b[1:].split(" :", 1)[0] for b in hyps if b.startswith("(")])
            arg_vals = [self.prove(p, sid=a) for a in sp.args]
            explicit_args: list[str] = []
            for a, av, hb in zip(sp.args, arg_vals, hyps):
                if hb.startswith("("):
                    explicit_args.append(av)
                elif self.top_level:
                    step_lines.append(f"have _ : {self.lit(p, True, a)} := {av}")
            step_lines.append(f"have {tr} {' '.join(space_binders + hyps)} : {_expr(self.c, p, result_var)} := {fwd}")
            term = " ".join([tr, *arg_tys, *explicit_args])
        elif t.rule == "iff-all":
            p = t.rule_property
            explicit_conds = ensure_conds()
            rhs = " ∧ ".join(f"({_expr(self.c, p, v)})" for v in vars_)
            tr_stmt = f"({_expr(self.c, p, result_var)}) ↔ {rhs}"
            step_lines.append(f"have {tr} {' '.join(space_binders + cond_binders)} : {tr_stmt} := {_proof(t.lean, t.lean_proof)}")
            tr_app = f"({' '.join([tr, *arg_tys, *explicit_conds])})"
            if d.value:
                arg_vals = [self.prove(p, sid=a) for a in sp.args]
                term = f"{tr_app}.mpr {_and_intro(arg_vals)}"
            else:
                prem_sids = {ps for ps, pp, pv in d.premises if pp == p and not pv}
                idx = next(i for i, a in enumerate(sp.args) if a in prem_sids)
                arg_val = self.prove(p, sid=sp.args[idx])
                proj = _and_proj(f"{tr_app}.mp hr", idx, len(sp.args))
                term = f"fun hr ↦ {arg_val} ({proj})"
        elif t.rule == "all-implies":
            p = t.rule_property
            explicit_conds = ensure_conds()
            hyps = [_binder(self.c, p, True, v, i) for i, v in enumerate(vars_, start=1)]
            arg_vals = [self.prove(p, sid=a) for a in sp.args]
            explicit_args = []
            for a, av, hb in zip(sp.args, arg_vals, hyps):
                if hb.startswith("("):
                    explicit_args.append(av)
                elif self.top_level:
                    step_lines.append(f"have _ : {self.lit(p, True, a)} := {av}")
            step_lines.append(
                f"have {tr} {' '.join(space_binders + cond_binders + hyps)} : "
                f"{_expr(self.c, p, result_var)} := {_proof(t.lean, t.lean_proof)}"
            )
            term = " ".join([tr, *arg_tys, *explicit_conds, *explicit_args])
        else:
            explicit_conds = ensure_conds()
            parts = []
            for cl in t.clauses:
                neg = [_lit(self.c, p, True, var_term[r]) for r, p, v in cl if not v]
                pos = [_lit(self.c, p, True, var_term[r]) for r, p, v in cl if v]
                concl = " ∨ ".join(f"({x})" for x in pos) or "False"
                parts.append("(" + " → ".join([f"({x})" for x in neg] + [concl]) + ")")
            tr_stmt = " ∧ ".join(parts)
            step_lines.append(f"have {tr} {' '.join(space_binders + cond_binders)} : {tr_stmt} := {_proof(t.lean, t.lean_proof)}")
            tr_app = f"({' '.join([tr, *arg_tys, *explicit_conds])})"
            prem_set = set(d.premises)
            chosen_idx = None
            for ci, cl in enumerate(t.clauses):
                if ("result", prop, d.value) not in cl:
                    continue
                if all(
                    (r, q, v) == ("result", prop, d.value) or (role_sid[r], q, not v) in prem_set
                    for r, q, v in cl
                ):
                    chosen_idx = ci
                    break
            if chosen_idx is None:
                # Fallback: match against derived values of role spaces
                for ci, cl in enumerate(t.clauses):
                    if ("result", prop, d.value) not in cl:
                        continue
                    if all(
                        (r, q, v) == ("result", prop, d.value)
                        or ((rd := self._row(role_sid[r]).derivations.get(q)) is not None and rd.value == (not v))
                        for r, q, v in cl
                    ):
                        chosen_idx = ci
                        break
            if chosen_idx is None:
                raise ValueError(f"{sid}/{prop}: no matching clause in transfer {t.id}")
            cl = t.clauses[chosen_idx]
            cl_term = _and_proj(tr_app, chosen_idx, len(t.clauses))
            negs = [(r, q) for r, q, v in cl if not v]
            poss = [(r, q) for r, q, v in cl if v]
            other_proofs = {
                (r, q): self.prove(q, sid=role_sid[r])
                for r, q, v in cl if (r, q, v) != ("result", prop, d.value)
            }
            if not d.value:
                ti = negs.index(("result", prop))
                neg_args = ["htarget" if i == ti else other_proofs[k] for i, k in enumerate(negs)]
                call = f"({cl_term} {' '.join(neg_args)})"
                if not poss:
                    term = f"fun htarget ↦ {call}"
                else:
                    def elim_or(expr: str, proofs: list[str]) -> str:
                        if len(proofs) == 1:
                            return f"{proofs[0]} {expr}"
                        return f"Or.elim {expr} (fun h ↦ {proofs[0]} h) (fun h ↦ {elim_or('h', proofs[1:])})"
                    term = f"fun htarget ↦ {elim_or(call, [other_proofs[k] for k in poss])}"
            else:
                ti = poss.index(("result", prop))
                call = f"({cl_term} {' '.join(other_proofs[k] for k in negs)})" if negs else cl_term
                if len(poss) == 1:
                    term = call
                else:
                    def pick_or(expr: str, idx: int) -> str:
                        if idx == len(poss) - 1:
                            return expr if idx == ti else f"False.elim ({other_proofs[poss[idx]]} {expr})"
                        left = "h" if idx == ti else f"False.elim ({other_proofs[poss[idx]]} h)"
                        return f"Or.elim {expr} (fun h ↦ {left}) (fun h ↦ {pick_or('h', idx + 1)})"
                    term = pick_or(call, 0)

        if self.top_level:
            self._emit_fact(name, self.lit(prop, d.value, sid), [*step_lines, f"exact {term}"])
        else:
            self.lines.extend(step_lines)
            self.lines.append(f"have {name} : {self.lit(prop, d.value, sid)} := {term}")
        return name

    def prove(self, prop: str, sid: str | None = None) -> str:
        """The name of a fact proving ``sid``'s value of ``prop``."""
        s = self.sid if sid is None else sid
        assert s is not None
        key = (s, prop)
        if key in self.done:
            return self.done[key]
        row = self._row(s)
        d = row.derivations[prop]
        name = self._val_name(s, prop)
        if d.asserted:
            if d.family is not None:
                from .content import applicable_family_values

                fv = next(
                    (fv for fv in applicable_family_values(self.c, s) if fv.subject == prop and fv.value == d.value),
                    None,
                )
                if fv is None:
                    raise ValueError(f"{s}/{prop}: family value {d.family} not found")
                self._prove_family_value(s, fv, name, self.lit(prop, d.value, s))
                self.done[key] = name
                return name
            v = self.c.spaces[s].values[prop]
            if v.status != "lean":
                raise ValueError(f"{s}/{prop}: not Lean-verified")
            self._emit_fact(name, self.lit(prop, d.value, s), [_proof(v.lean, v.lean_proof)])
            self.done[key] = name
            return name
        t = self.c.theorems[d.theorem]
        if t.status != "lean":
            raise ValueError(f"{s}/{prop}: derived by {t.id}, which is not Lean-verified")
        if t.kind == "implication":
            name = self._prove_implication(s, prop, d, t)
        elif t.kind == "transfer":
            name = self._prove_transfer(s, prop, d, t)
        else:
            raise ValueError(f"{s}/{prop}: derived by the {t.kind} theorem {t.id}; only implications and "
                             "transfers are supported in the proofs of a characterisation's induced clauses")
        self.done[key] = name
        return name


def _induced(c: Content, x) -> list[str]:
    """An induced clause: from the characterisation, the property's invariance lemma and the listed
    spaces' values (proved from their derivations), every space satisfying the hypotheses has the
    value."""
    t = c.theorems[x.characterisation]
    hyps, explicit = _characterisation_binders(c, t)
    binders = _space_binders(["X"]) + hyps
    inv = c.properties[x.property].lean_invariant
    out = [f"example {' '.join(binders)} :", f"    {_lit(c, x.property, x.value, 'X')} := by"]
    for k, sid in enumerate(t.spaces, start=1):
        pr = _ValueProver(c, sid)
        name = pr.prove(x.property)
        out.append(f"  have s{k} : {pr.lit(x.property, x.value)} := by")
        out += [f"    {line}" for line in pr.lines]
        out.append(f"    exact {name}")
    pattern = " | ".join("h" for _ in t.spaces)
    out.append(f"  rcases {' '.join([f'{t.lean} (X := X)'] + explicit)} with {pattern}")
    for k in range(1, len(t.spaces) + 1):
        step = f"({inv} h.some).2 s{k}" if x.value else f"fun hx ↦ s{k} (({inv} h.some).1 hx)"
        out.append(f"  · exact {step}")
    return out


def _induced_using_cache(c: Content, x, prover: _ValueProver) -> list[str]:
    """An induced clause reusing shard-level ``private theorem`` space values from ``prover``."""
    t = c.theorems[x.characterisation]
    hyps, explicit = _characterisation_binders(c, t)
    binders = _space_binders(["X"]) + hyps
    inv = c.properties[x.property].lean_invariant
    val_names = [prover.prove(x.property, sid=sid) for sid in t.spaces]
    out = [f"example {' '.join(binders)} :", f"    {_lit(c, x.property, x.value, 'X')} := by"]
    pattern = " | ".join("h" for _ in t.spaces)
    out.append(f"  rcases {' '.join([f'{t.lean} (X := X)'] + explicit)} with {pattern}")
    for val in val_names:
        step = f"({inv} h.some).2 {val}" if x.value else f"fun hx ↦ {val} (({inv} h.some).1 hx)"
        out.append(f"  · exact {step}")
    return out


def axiom_statement(c: Content, lit: str) -> str:
    """The Lean statement of an axiom literal (``~a``: the negation of ``a``'s statement)."""
    a = c.axioms[lit.lstrip("~")]
    assert a.lean is not None
    return f"¬({a.lean})" if lit.startswith("~") else a.lean


def required_axiom_name(lit: str) -> str:
    """Stable Lean hypothesis names, independent of construction traversal order."""
    sign = "neg" if lit.startswith("~") else "pos"
    # Hex escapes are injective even for identifiers containing underscores.
    name = "".join(ch if ch.isascii() and ch.isalnum() else f"_{ord(ch):x}_"
                   for ch in lit.lstrip("~"))
    return f"required_{sign}_{name}"


def _required_binders(c: Content, sid: str) -> str:
    requirements = space_requirements(c, sid)
    return "".join(f" ({required_axiom_name(a)} : {axiom_statement(c, a)})"
                   for a in requirements)


def _case(c: Content, cs, prop: str, ty: str, binders: str = "") -> list[str]:
    """A case of an independent value: the case's axiom statements, as hypotheses in order, imply
    the property (or its negation) at the space's type."""
    hyps = " → ".join(f"({axiom_statement(c, a)})" for a in cs.axioms)
    return [f"example{binders} : {hyps} → ({_lit(c, prop, cs.value, ty)}) :=", f"    {_proof(cs.lean, cs.lean_proof)}"]


#: A family condition that is a type class applied to parameters (``Countable X``): bound as an
#: instance; anything else (``𝔠 ≤ #X``) as an explicit hypothesis.
FAMILY_CLASS_RE = re.compile(r"^[A-Z][\w.]*( [\w.]+)+$")


def _cond_name(cid: str) -> str:
    return "h_" + _ident(cid)


def _cond_binder(f, cid: str) -> str:
    e = f.conditions[cid].lean
    return f"[{_cond_name(cid)} : {e}]" if FAMILY_CLASS_RE.match(e) else f"({_cond_name(cid)} : {e})"


def _family_value_stmt(c: Content, f, v) -> str:
    """A family value's statement at the family's space (in the family's parameters)."""
    space = f.lean["space"]
    if v.property is not None:
        return _lit(c, v.property, v.value, space)
    return _substitute_x(c.conditions[v.condition].lean, space)


def _family_value_proof(f, v) -> str:
    """A family value's proof: its declaration applied to the explicit (non-class) conditions of
    ``when``, in order, by name; or its ``lean_proof``; or instance search."""
    proof = _proof(v.lean, v.lean_proof)
    if v.lean_proof is None and v.lean != "instance":
        explicit = [_cond_name(x) for x in v.when if not FAMILY_CLASS_RE.match(f.conditions[x].lean)]
        proof = " ".join([proof] + explicit)
    return proof


def _family_lines(c: Content, f) -> list[str]:
    """A family: its space is a topological space; each implication between its conditions holds;
    each Lean-verified value holds for every parameter satisfying its conditions; each result's
    declaration exists and uses only the standard axioms."""
    b = f.lean["binders"]
    out = [f"-- {f.id}: {f.name}",
           f"noncomputable example {b} : TopologicalSpace ({f.lean['space']}) := inferInstance"]
    for cid, fc in f.conditions.items():
        for y in fc.implies:
            out.append(f"-- Implication in {f.id}: {cid} implies {y}")
            out.append(f"example {b} {_cond_binder(f, cid)} : {f.conditions[y].lean} :=")
            out.append(f"    {fc.implies_proof or 'inferInstance'}")
    for v in f.values.values():
        if v.status != "lean":
            out.append(f"-- {v.key}: status {v.status}")
            continue
        when = " ".join(_cond_binder(f, x) for x in v.when)
        out.append(f"-- Family value {v.key}: {v.subject} = {str(v.value).lower()}"
                   + (f" when {', '.join(v.when)}" if v.when else ""))
        out.append(f"example {b}{' ' + when if when else ''} :")
        out.append(f"    {_family_value_stmt(c, f, v)} :=")
        out.append(f"    {_family_value_proof(f, v)}")
    for r in f.results.values():
        if r.status != "lean":
            continue
        out.append(f"-- Result {r.key}: {r.name}")
        out += [f"noncomputable example := @{r.lean}", f"assert_standard_axioms {r.lean}"]
    return out


def _member_lines(c: Content, sid: str) -> list[str]:
    """A member of a family: the witness satisfies the family's instance binders and each condition
    of the hypothesis (by ``witness_proofs`` or instance search); and every value it takes from the
    family holds for **every** parameter satisfying the member's hypothesis, by deriving the
    value's conditions from the hypothesis through the family's implications and applying the
    value's proof."""
    from .content import applicable_family_values, condition_closure

    sp = c.spaces[sid]
    f = c.families[sp.family]
    b = f.lean["binders"]
    out = [f"-- member {sid} of {f.id}: hypothesis {', '.join(sp.hypothesis) or '(none)'}; witness "
           + ", ".join(f"{k} := {v}" for k, v in sp.witness.items())]
    for inst in re.findall(r"\[([^\]]+)\]", b):
        e = inst.split(":", 1)[1] if re.match(r"^\s*\w+\s*:", inst) else inst
        out.append(f"noncomputable example{_required_binders(c, sid)} : {substitute(e.strip(), sp.witness)} := inferInstance")
    for cid in sp.hypothesis:
        out.append(f"example{_required_binders(c, sid)} : {substitute(f.conditions[cid].lean, sp.witness)} :=")
        out.append(f"    {sp.witness_proofs.get(cid, 'inferInstance')}")
    closure = condition_closure(f, sp.hypothesis)
    hyp = " ".join(_cond_binder(f, x) for x in sp.hypothesis)
    for v in applicable_family_values(c, sid):
        if v.status != "lean":
            continue
        # the conditions the value needs, with what they are derived from, parents first
        need: list[str] = []

        def add(x: str) -> None:
            if x in need or closure.get(x) is None:
                return
            add(closure[x])
            need.append(x)

        for x in v.when:
            add(x)
        out.append(f"-- {sid}: {v.subject} = {str(v.value).lower()}, from {v.key}, for every parameter of the "
                   "hypothesis")
        out.append(f"example {b}{' ' + hyp if hyp else ''} :")
        out.append(f"    {_family_value_stmt(c, f, v)} := by")
        for x in need:
            parent = f.conditions[closure[x]]
            out.append(f"  have {_cond_name(x)} : {f.conditions[x].lean} := {parent.implies_proof or 'inferInstance'}")
        out.append(f"  exact {_family_value_proof(f, v)}")
    return out


def _shard_bucket(key: str, count: int) -> int:
    return int(hashlib.sha256(key.encode("utf-8")).hexdigest(), 16) % count


def _render_shard_file(
    ns: str,
    title: str,
    body_lines: list[str],
    *,
    lean_dir: Path,
    extra_modules: set[str] | tuple[str, ...] = (),
    extra_mathlib: list[str] | tuple[str, ...] = (),
    needs_assert_decl: bool = False,
    include_core_instances: bool = True,
) -> str:
    body_text = "\n".join(body_lines)
    imports = ["public import TopologyByExample.Prelude"]
    for m in sorted(set(extra_mathlib)):
        imports.append(f"public import {m}")
    for m in needed_hand_written_modules(
        body_text, lean_dir, extra_modules=extra_modules, include_core_instances=include_core_instances,
    ):
        imports.append(f"public import {m}")
    if needs_assert_decl or "assert_decl " in body_text or "assert_standard_axioms " in body_text:
        imports.append("public meta import TopologyByExample.Crosswalk.AssertDecl")
    header = _HEADER.replace(
        "# Machine check of the canonical content",
        f"# {title}",
        1,
    ).replace(
        "namespace TopologyByExample.Generated.ContentCheck",
        f"namespace {ns}",
        1,
    )
    lines = header.format(imports="\n".join(dict.fromkeys(imports)), generator=GENERATOR).splitlines()
    lines += body_lines
    lines += ["", f"end {ns}", ""]
    return "\n".join(lines)


def render_content_files(
    c: Content, mathlib_cw=None, lean_dir: Path = LEAN_DIR
) -> tuple[str, dict[str, str]]:
    """Render the Lean check of ``content/`` across stably partitioned parallel shards.

    Small synthetic content trees (below :data:`CONTENT_SHARD_THRESHOLD`) stay in a single
    ``ContentCheck.lean`` file; the canonical library shards into ``ContentCheck/Core.lean``,
    ``ContentCheck/TheoremsNN.lean``, ``ContentCheck/SpacesNN.lean``, and
    ``ContentCheck/DerivedCases.lean``, with ``ContentCheck.lean`` as a thin root importing them.
    """
    if len(c.spaces) + len(c.theorems) < CONTENT_SHARD_THRESHOLD:
        return render(c, mathlib_cw, lean_dir), {}

    decls = mathlib_declarations(mathlib_cw) if mathlib_cw is not None else {}
    cited = sorted({x.cross_ids["mathlib"] for x in list(c.properties.values()) + list(c.theorems.values())
                    if x.cross_ids.get("mathlib")})
    core_extra_mathlib = sorted({
        decls[name].module for name in cited
        if name in decls and decls[name].module.startswith("Mathlib.")
    })

    # 1. Core shard: crosswalk assertions, properties, invariance, axioms, conditions, operators
    core_lines: list[str] = ["", "/-! ## Mathlib declarations cited by the content -/", ""]
    for name in cited:
        d = decls.get(name)
        if d is None:
            core_lines.append(f"-- {name}: not in the Mathlib crosswalk")
        else:
            core_lines.append(f'assert_decl {name} "{d.kind}" {d.module}')

    core_lines += ["", "/-! ## Properties: each `lean` expression is a `Prop` about a space `X` -/", ""]
    for pid, p in c.properties.items():
        if p.lean is None:
            core_lines.append(f"-- {pid}: no Lean expression")
            continue
        core_lines.append(f"-- {pid}")
        core_lines.append(f"example {' '.join(_space_binders(['X']))} : Prop :=")
        core_lines.append(f"    {p.lean}")

    core_lines += ["", "/-! ## Properties invariant under homeomorphism: `X ≃ₜ Y → (P X ↔ P Y)` -/", ""]
    for pid, p in c.properties.items():
        if p.lean_invariant is None or p.lean is None:
            continue
        core_lines.append(f"-- {pid}")
        core_lines += _invariance(c, pid)

    core_lines += ["", "/-! ## Properties defined in prose by an equivalent form: the equivalence lemmas exist -/", ""]
    for pid, p in c.properties.items():
        if p.definition_note is None:
            continue
        core_lines.append(f"-- {pid}")
        core_lines += [f"example := @{d}" for d in p.definition_note.lean]

    core_lines += ["", "/-! ## Axioms beyond ZFC: each statement is a `Prop` (consistency is not formalised) -/", ""]
    for aid, a in c.axioms.items():
        if a.lean is None:
            core_lines.append(f"-- {aid}: no Lean statement")
            continue
        core_lines.append(f"-- {aid}")
        core_lines.append("example : Prop :=")
        core_lines.append(f"    {a.lean}")

    core_lines += ["", "/-! ## Side conditions: each property literal recorded as implying a condition implies it -/", ""]
    for cid, cond in c.conditions.items():
        for pid, value in cond.implied_by:
            core_lines.append(f"-- {cid} is implied by {'' if value else '~'}{pid}")
            core_lines.append(f"example {' '.join(_space_binders(['X']))} :")
            core_lines.append(f"    ({_lit(c, pid, value, 'X')}) → ({cond.lean}) :=")
            core_lines.append(f"    {cond.implied_by_proof}")

    core_lines += ["", "/-! ## Operators: each construction is a topological space -/", ""]
    for oid, o in c.operators.items():
        if o.lean is None:
            core_lines.append(f"-- {oid}: no Lean construction")
            continue
        vars_ = list(ARG_VARS[: o.arity])
        core_lines.append(f"-- {oid}")
        core_lines.append(f"example {' '.join(_space_binders(vars_))} :")
        core_lines.append(f"    TopologicalSpace ({o.lean.format(**{f'arg{i}': v for i, v in enumerate(vars_, start=1)})}) :=")
        core_lines.append("    inferInstance")

    shards: dict[str, str] = {}
    core_mod = f"{GENERATED_MODULE}.Core"
    shards[core_mod] = _render_shard_file(
        core_mod,
        "Machine check of canonical properties, axioms, side conditions, and operators",
        core_lines,
        lean_dir=lean_dir,
        extra_mathlib=core_extra_mathlib,
        needs_assert_decl=True,
    )

    # 2. Theorem shards
    thm_buckets: dict[int, list[str]] = {i: [] for i in range(THEOREM_SHARD_COUNT)}
    thm_extra_mods: dict[int, set[str]] = {i: set() for i in range(THEOREM_SHARD_COUNT)}

    def _collect_space_modules(dest: set[str], sid: str) -> None:
        sp = c.spaces[sid]
        if sp.lean and sp.lean.get("module"):
            dest.add(sp.lean["module"])
        if sp.family and sp.family in c.families and c.families[sp.family].lean:
            fm = c.families[sp.family].lean.get("module")
            if fm:
                dest.add(fm)
        for arg in sp.args:
            _collect_space_modules(dest, arg)

    for tid, t in c.theorems.items():
        b = _shard_bucket(tid, THEOREM_SHARD_COUNT)
        if t.status != "lean":
            thm_buckets[b].append(f"-- {tid}: status {t.status}")
            continue
        thm_buckets[b].append(f"-- {tid}: {t.name}")
        if t.kind == "general":
            thm_buckets[b] += _general(t)
        elif t.kind == "characterisation":
            thm_buckets[b] += _characterisation(c, t)
            thm_buckets[b].append(f"assert_standard_axioms {t.lean}")
            for sid in t.spaces:
                _collect_space_modules(thm_extra_mods[b], sid)
        else:
            thm_buckets[b] += {"implication": _implication, "transfer": _transfer}[t.kind](c, t)

    for b in range(THEOREM_SHARD_COUNT):
        if not thm_buckets[b]:
            continue
        mod = f"{GENERATED_MODULE}.Theorems{b:02d}"
        shards[mod] = _render_shard_file(
            mod,
            f"Machine check of canonical theorems (shard {b:02d})",
            ["", "/-! ## Theorems with status `lean` -/", ""] + thm_buckets[b],
            lean_dir=lean_dir,
            extra_modules=thm_extra_mods[b],
            include_core_instances=False,
        )

    # 2b. Induced-clause shards (shared per-shard private theorems for target spaces)
    ind_provers: dict[int, _ValueProver] = {i: _ValueProver(c, top_level=True) for i in range(INDUCED_SHARD_COUNT)}
    ind_examples: dict[int, list[str]] = {i: [] for i in range(INDUCED_SHARD_COUNT)}
    ind_extra_mods: dict[int, set[str]] = {i: set() for i in range(INDUCED_SHARD_COUNT)}
    for x in induced_clauses(c):
        if x.status != "lean":
            continue
        b = _shard_bucket(x.characterisation, INDUCED_SHARD_COUNT)
        ind_examples[b].append(f"-- {x.characterisation} ⇒ {'' if x.value else '~'}{x.property}")
        ind_examples[b] += _induced_using_cache(c, x, ind_provers[b])
        ct = c.theorems[x.characterisation]
        for sid in ct.spaces:
            _collect_space_modules(ind_extra_mods[b], sid)

    for b in range(INDUCED_SHARD_COUNT):
        if not ind_examples[b]:
            continue
        mod = f"{GENERATED_MODULE}.Induced{b:02d}"
        body = (
            ["", "/-! ## Cached space values for characterisations -/", ""]
            + ind_provers[b].lines
            + ["", "/-! ## Induced clauses with status `lean` -/", ""]
            + ind_examples[b]
        )
        shards[mod] = _render_shard_file(
            mod,
            f"Machine check of characterisation-induced clauses (shard {b:02d})",
            body,
            lean_dir=lean_dir,
            extra_modules=ind_extra_mods[b],
            include_core_instances=True,
        )

    # 3. Space & family shards
    sp_buckets: dict[int, list[str]] = {i: [] for i in range(SPACE_SHARD_COUNT)}
    sp_extra_mods: dict[int, set[str]] = {i: set() for i in range(SPACE_SHARD_COUNT)}

    def _add_space_modules(b: int, sid: str) -> None:
        sp = c.spaces[sid]
        if sp.lean and sp.lean.get("module"):
            sp_extra_mods[b].add(sp.lean["module"])
        for arg in sp.args:
            _add_space_modules(b, arg)

    for fid, f in c.families.items():
        b = _shard_bucket("family:" + fid, SPACE_SHARD_COUNT)
        if f.lean is None:
            sp_buckets[b].append(f"-- family {fid}: no Lean form")
            continue
        if f.lean.get("module"):
            sp_extra_mods[b].add(f.lean["module"])
        sp_buckets[b] += _family_lines(c, f)

    for sid, sp in c.spaces.items():
        key = "family:" + sp.family if (sp.family and sp.family in c.families) else "space:" + sid
        b = _shard_bucket(key, SPACE_SHARD_COUNT)
        _add_space_modules(b, sid)
        if sp.lean is None:
            sp_buckets[b].append(f"-- {sid}: not formalised")
        else:
            sp_buckets[b].append(f"-- {sid}")
            sp_buckets[b].append(
                f"noncomputable example{_required_binders(c, sid)} : TopologicalSpace {_wrap(sp.lean['type'])} := inferInstance"
            )
        if sp.family is not None and sp.family in c.families and c.families[sp.family].lean is not None:
            sp_buckets[b] += _member_lines(c, sid)
        for pid, v in sp.values.items():
            if v.value == "independent":
                for k, cs in enumerate(v.cases, start=1):
                    if cs.status != "lean":
                        continue
                    sp_buckets[b].append(
                        f"-- Case {k} of {sid}/{pid}: {', '.join(cs.axioms)} → {pid} = {str(cs.value).lower()}"
                    )
                    sp_buckets[b] += _case(c, cs, pid, sp.lean["type"], _required_binders(c, sid))
            elif v.status == "lean":
                ty = sp.lean["type"]
                sp_buckets[b].append(f"-- {sid}: {pid} = {v.value}")
                sp_buckets[b].append(f"example{_required_binders(c, sid)} : {_lit(c, pid, v.value == 'true', ty)} :=")
                sp_buckets[b].append(f"    {_proof(v.lean, v.lean_proof)}")
        for r in sp.results.values():
            if r.status != "lean":
                continue
            sp_buckets[b].append(f"-- Result {r.key}: {r.name}")
            sp_buckets[b] += [f"noncomputable example := @{r.lean}", f"assert_standard_axioms {r.lean}"]
        for cid, sc in sp.conditions.items():
            if sc.status != "lean":
                continue
            sp_buckets[b].append(f"-- Condition {cid} of {sid}")
            e = _substitute_x(c.conditions[cid].lean, sp.lean["type"])
            sp_buckets[b].append(f"example{_required_binders(c, sid)} : {e} :=")
            sp_buckets[b].append(f"    {_proof(sc.lean, sc.lean_proof)}")

    for b in range(SPACE_SHARD_COUNT):
        if not sp_buckets[b]:
            continue
        mod = f"{GENERATED_MODULE}.Spaces{b:02d}"
        shards[mod] = _render_shard_file(
            mod,
            f"Machine check of canonical spaces, families, and values (shard {b:02d})",
            ["", "/-! ## Spaces, families, asserted values, results, and side conditions -/", ""] + sp_buckets[b],
            lean_dir=lean_dir,
            extra_modules=sp_extra_mods[b],
        )

    # 4. Derived independent cases shard
    from .conditional_lean import render_derived_cases
    derived_lines = render_derived_cases(c)
    if any(ln.startswith("example ") for ln in derived_lines):
        derived_mod = f"{GENERATED_MODULE}.DerivedCases"
        derived_extra: set[str] = set()
        # The proof text can be many megabytes. Index the case headers once.
        prefix = "-- Derived case of "
        derived_spaces = {line[len(prefix):].partition("/")[0]
                          for line in derived_lines if line.startswith(prefix)}
        for sid in sorted(derived_spaces):
            sp = c.spaces[sid]
            if sp.lean and sp.lean.get("module"):
                derived_extra.add(sp.lean["module"])
                for arg in sp.args:
                    asp = c.spaces[arg]
                    if asp.lean and asp.lean.get("module"):
                        derived_extra.add(asp.lean["module"])
        shards[derived_mod] = _render_shard_file(
            derived_mod,
            "Machine check of derived independent property cases",
            # A chain of checked implications can exceed the handwritten declaration limit.
            ["set_option linter.unreachableTactic false",
             "set_option linter.longDeclaration false", ""] + derived_lines,
            lean_dir=lean_dir,
            extra_modules=derived_extra,
        )

    if (c.root / "cardinals.yaml").exists():
        from .cardinal_lean import checks

        mod = f"{GENERATED_MODULE}.CardinalFunctions"
        shards[mod] = _render_shard_file(
            mod, "Cardinal functions, comparisons and computations", checks(c),
            lean_dir=lean_dir, include_core_instances=False,
            extra_mathlib=[f"TopologyByExample.Cardinals.{name}" for name in
                           ("Bases", "Bridges", "CountableExtent", "CountableSpread", "Density",
                            "FiniteProfileElementary", "FiniteProfileIndiscrete", "FiniteProfileOrders",
                            "FiniteProfilePresentation", "Qualitative", "Sizes")],
        )

    root_imports = "\n".join(f"public import {m}" for m in sorted(shards))
    root_text = "\n".join([
        "/-",
        "Copyright (c) 2026 David R. MacIver. All rights reserved.",
        "Released under Apache 2.0 license as described in the file LICENSE.",
        "Authors: David R. MacIver",
        "-/",
        "module",
        "",
        root_imports,
        "",
        "/-!",
        "# Machine check of the canonical content",
        "",
        f"GENERATED by `{GENERATOR}` from `content/`. Do not edit by hand: change the",
        "content and regenerate. The Python tests fail if this file or any shard under",
        "`Generated/ContentCheck/` is out of date.",
        "",
        "This root module imports the sharded checks (`Core`, `TheoremsNN`, `SpacesNN`,",
        "`DerivedCases`) so `lake build` compiles them in parallel and incremental changes",
        "re-elaborate only the affected shard(s).",
        "",
        "The generator was written by Claude (Anthropic's AI model) and Gemini (Google's AI model)",
        "working under the direction of David R. MacIver, who reviews it and is responsible for it.",
        "-/",
        "",
    ])
    return root_text, shards


def render(c: Content, mathlib_cw=None, lean_dir: Path = LEAN_DIR) -> str:
    """The Lean check file for (valid) content. Deterministic."""
    imports = ["public import Mathlib"]
    imports += [f"public import {m}" for m in hand_written_modules(lean_dir)]
    imports.append("public meta import TopologyByExample.Crosswalk.AssertDecl")
    lines = _HEADER.format(imports="\n".join(imports), generator=GENERATOR).splitlines()

    decls = mathlib_declarations(mathlib_cw) if mathlib_cw is not None else {}
    cited = sorted({x.cross_ids["mathlib"] for x in list(c.properties.values()) + list(c.theorems.values())
                    if x.cross_ids.get("mathlib")})
    lines += ["", "/-! ## Mathlib declarations cited by the content -/", ""]
    for name in cited:
        d = decls.get(name)
        if d is None:
            lines.append(f"-- {name}: not in the Mathlib crosswalk")
        else:
            lines.append(f'assert_decl {name} "{d.kind}" {d.module}')

    lines += ["", "/-! ## Properties: each `lean` expression is a `Prop` about a space `X` -/", ""]
    for pid, p in c.properties.items():
        if p.lean is None:
            lines.append(f"-- {pid}: no Lean expression")
            continue
        lines.append(f"-- {pid}")
        lines.append(f"example {' '.join(_space_binders(['X']))} : Prop :=")
        lines.append(f"    {p.lean}")

    lines += ["", "/-! ## Properties invariant under homeomorphism: `X ≃ₜ Y → (P X ↔ P Y)` -/", ""]
    for pid, p in c.properties.items():
        if p.lean_invariant is None or p.lean is None:
            continue
        lines.append(f"-- {pid}")
        lines += _invariance(c, pid)

    lines += ["", "/-! ## Properties defined in prose by an equivalent form: the equivalence lemmas exist -/", ""]
    for pid, p in c.properties.items():
        if p.definition_note is None:
            continue
        lines.append(f"-- {pid}")
        lines += [f"example := @{d}" for d in p.definition_note.lean]

    lines += ["", "/-! ## Axioms beyond ZFC: each statement is a `Prop` (consistency is not formalised) -/", ""]
    for aid, a in c.axioms.items():
        if a.lean is None:
            lines.append(f"-- {aid}: no Lean statement")
            continue
        lines.append(f"-- {aid}")
        lines.append("example : Prop :=")
        lines.append(f"    {a.lean}")

    lines += ["", "/-! ## Side conditions: each property literal recorded as implying a condition implies it -/",
              ""]
    for cid, cond in c.conditions.items():
        for pid, value in cond.implied_by:
            lines.append(f"-- {cid} is implied by {'' if value else '~'}{pid}")
            lines.append(f"example {' '.join(_space_binders(['X']))} :")
            lines.append(f"    ({_lit(c, pid, value, 'X')}) → ({cond.lean}) :=")
            lines.append(f"    {cond.implied_by_proof}")

    lines += ["", "/-! ## Operators: each construction is a topological space -/", ""]
    for oid, o in c.operators.items():
        if o.lean is None:
            lines.append(f"-- {oid}: no Lean construction")
            continue
        vars_ = list(ARG_VARS[: o.arity])
        lines.append(f"-- {oid}")
        lines.append(f"example {' '.join(_space_binders(vars_))} :")
        lines.append(f"    TopologicalSpace ({o.lean.format(**{f'arg{i}': v for i, v in enumerate(vars_, start=1)})}) :=")
        lines.append("    inferInstance")

    lines += ["", "/-! ## Spaces: each Lean type carries a topology -/", ""]
    for sid, sp in c.spaces.items():
        if sp.lean is None:
            lines.append(f"-- {sid}: not formalised")
            continue
        lines.append(f"-- {sid}")
        # `noncomputable`: a space's topology may be defined noncomputably (e.g. from ℝ).
        lines.append(f"noncomputable example{_required_binders(c, sid)} : TopologicalSpace {_wrap(sp.lean['type'])} := inferInstance")

    lines += ["", "/-! ## Families: each space is a topological space in the parameters; the implications "
              "between the conditions on the parameters; each value for every parameter satisfying its conditions; "
              "the results' declarations -/", ""]
    for fid, f in c.families.items():
        if f.lean is None:
            lines.append(f"-- family {fid}: no Lean form")
            continue
        lines += _family_lines(c, f)

    lines += ["", "/-! ## Members of families: the witness satisfies the hypothesis, and each value taken from the "
              "family holds for every parameter satisfying the hypothesis -/", ""]
    for sid, sp in c.spaces.items():
        if sp.family is None or sp.family not in c.families or c.families[sp.family].lean is None:
            continue
        lines += _member_lines(c, sid)

    lines += ["", "/-! ## Theorems with status `lean` -/", ""]
    for tid, t in c.theorems.items():
        if t.status != "lean":
            lines.append(f"-- {tid}: status {t.status}")
            continue
        lines.append(f"-- {tid}: {t.name}")
        if t.kind == "general":
            lines += _general(t)
        elif t.kind == "characterisation":
            lines += _characterisation(c, t)
            lines.append(f"assert_standard_axioms {t.lean}")
        else:
            lines += {"implication": _implication, "transfer": _transfer}[t.kind](c, t)

    lines += ["", "/-! ## Clauses induced by characterisations with status `lean`: each follows from the "
              "characterisation, the property's invariance and the listed spaces' values -/", ""]
    for x in induced_clauses(c):
        if x.status != "lean":
            continue
        lines.append(f"-- {x.characterisation} ⇒ {'' if x.value else '~'}{x.property}")
        lines += _induced(c, x)

    lines += ["", "/-! ## Asserted values with status `lean` -/", ""]
    for sid, sp in c.spaces.items():
        for pid, v in sp.values.items():
            if v.value == "independent":
                continue
            if v.status != "lean":
                continue
            ty = sp.lean["type"]
            lines.append(f"-- {sid}: {pid} = {v.value}")
            lines.append(f"example{_required_binders(c, sid)} : {_lit(c, pid, v.value == 'true', ty)} :=")
            lines.append(f"    {_proof(v.lean, v.lean_proof)}")

    lines += ["", "/-! ## Cases of independent values with status `lean`: each axiom statement implies the "
              "value -/", ""]
    for sid, sp in c.spaces.items():
        for pid, v in sp.values.items():
            if v.value != "independent":
                continue
            for k, cs in enumerate(v.cases, start=1):
                if cs.status != "lean":
                    continue
                lines.append(f"-- Case {k} of {sid}/{pid}: {', '.join(cs.axioms)} → {pid} = {str(cs.value).lower()}")
                lines += _case(c, cs, pid, sp.lean["type"], _required_binders(c, sid))

    lines += ["", "/-! ## Results about spaces with status `lean`: each declaration exists and uses only the "
              "standard axioms -/", ""]
    for sid, sp in c.spaces.items():
        for r in sp.results.values():
            if r.status != "lean":
                continue
            lines.append(f"-- Result {r.key}: {r.name}")
            lines += [f"noncomputable example := @{r.lean}", f"assert_standard_axioms {r.lean}"]

    lines += ["", "/-! ## Side conditions established for spaces, with status `lean` -/", ""]
    for sid, sp in c.spaces.items():
        for cid, sc in sp.conditions.items():
            if sc.status != "lean":
                continue
            lines.append(f"-- Condition {cid} of {sid}")
            e = _substitute_x(c.conditions[cid].lean, sp.lean["type"])
            lines.append(f"example{_required_binders(c, sid)} : {e} :=")
            lines.append(f"    {_proof(sc.lean, sc.lean_proof)}")

    from .conditional_lean import render_derived_cases
    lines += render_derived_cases(c)
    lines += ["", "end TopologyByExample.Generated.ContentCheck", ""]
    return "\n".join(lines)


_SLICE_HEADER = """\
/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{imports}

/-!
# Machine check of the slices against the canonical content

GENERATED by `{generator}` from `content/`. Do not edit by hand: change the
content (or the hand-written slice module) and regenerate. The Python tests fail if this file
is out of date.

For every slice of `content/slices/` with a hand-written module `TopologyByExample.Slices.<Id>`,
this file checks that the module's data agrees with the content: the properties, in slice order,
with the content's Lean expressions; the Horn clauses (single implications and chains of
implications), in the priority order of the content's algorithm (fewest literals, then key); the
base rows, in the order of `base_spaces`, as derived by the content tooling; and the top space. It
then checks, by kernel evaluation, that the Lean algorithm `SliceData.solve` returns exactly the
result of the Python implementation (`topology_by_example.slices.decide`) on every row. For a
study with open rows (rows an open problem asks about, which the algorithm sets aside), it checks
the module's `openRows` against the content's and compares `SliceData.solveExcept` with the
Python result through a compact table of outcome codes. If the slice's `lean` field names
theorems for the algorithm, it checks that the correctness theorem has the statement of
correctness on every row (for some base library in `Type`), that the completeness theorem states,
in every universe, that a row (other than an open one) is realised iff it is consistent, and that
both use only the standard axioms. If the content, the Python and the Lean drift apart,
`lake build` fails.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped, and the per-row tables are long.
set_option linter.style.longLine false
set_option linter.longDeclaration false
""" + generated_linter_options(
    "Per-command style linters for hand-written source are a large share of this module's cost.") + """
@[expose] public section

universe u

open TopologyByExample.Slices

namespace TopologyByExample.Generated.SliceCheck
"""


def slice_lean_name(s) -> str:
    """The Lean namespace (and module basename) of a slice: its ``lean_name`` if given, else from
    the id (``s1`` -> ``S1``). Accepts a slice or a slice id."""
    if not isinstance(s, str):
        if s.lean_name:
            return s.lean_name
        s = s.id
    return "".join(part[:1].upper() + part[1:] for part in s.split("-"))


def slice_module_path(s, lean_dir: Path = LEAN_DIR) -> Path:
    return lean_dir / "TopologyByExample" / "Slices" / f"{slice_lean_name(s)}.lean"


def _lean_bools(values) -> str:
    return "[" + ", ".join("true" if v else "false" for v in values) + "]"


def _lean_row(values) -> str:
    return "![" + ", ".join("true" if v else "false" for v in values) + "]"


def slice_clauses(c: Content, s) -> list[tuple[Any, list[int], int | None]]:
    """The slice's ZFC basis in the Python algorithm's priority order (:func:`~.slices.study_clauses`:
    single implications and chains), as Horn clauses: (the clause, hypothesis indices in the
    clause's reading order :attr:`~.slices.StudyClause.order`, conclusion index or None for
    `false`). For one implication the hypotheses are in content order; for a chain, in order of
    first appearance along the chain."""
    from .slices import study_clauses

    idx = {p: i for i, p in enumerate(s.properties)}
    if study_clauses(c, s, zfc=False):
        raise ValueError(f"slice {s.id}: implications needing axioms are not supported in Lean yet")
    out = []
    for x in study_clauses(c, s):
        lits = dict(x.literals)
        concl = [p for p, v in lits.items() if not v]
        if len(concl) > 1:
            raise ValueError(f"slice {s.id}: {x.id} is not a Horn clause with positive literals")
        hyps = [idx[p] for p in x.order if lits[p]]
        out.append((x, hyps, idx[concl[0]] if concl else None))
    return out


def _lean_clause(hyps: list[int], concl: int | None) -> str:
    return f"⟨[{', '.join(map(str, hyps))}], {'none' if concl is None else f'some {concl}'}⟩"


#: The ways a study's witnesses may combine base spaces (the slice attribute ``combine``, default
#: ``sum``): the content operator a witness expression's nodes use, and the Lean ``Combinator``
#: that reads the node of a witness tree (``Expr.node``) as that operator.
COMBINATORS = {"sum": ".sum", "product": ".prod"}


def slice_combine(s) -> str:
    """How the slice's witnesses combine base spaces: ``sum`` (the default) or ``product``.

    Read from the slice's ``combine`` attribute when it has one (a study whose properties are
    product-conjunctive, such as connectedness, combines its base spaces by products)."""
    combine = getattr(s, "combine", None) or "sum"
    if combine not in COMBINATORS:
        raise ValueError(f"slice {s.id}: unknown combine {combine!r} (expected one of {sorted(COMBINATORS)})")
    return combine


def _lean_expr(e, index: dict[str, int], combine: str = "sum") -> str:
    """A witness expression as a Lean `Expr` term. The tree is shared by every study: its node
    (`Expr.node`) is read as the study's combinator when the tree is evaluated, so every node of
    the expression must be the study's ``combine`` operator."""
    if isinstance(e, str):
        return f".base {index[e]}"
    op, args = e
    if op != combine or len(args) != 2:
        raise ValueError(f"operator {op!r} is not supported in Lean witness expressions of a study combining by "
                         f"{combine!r}")
    return f".node ({_lean_expr(args[0], index, combine)}) ({_lean_expr(args[1], index, combine)})"


def _expr_leaves(e, index: dict[str, int], combine: str = "sum") -> list[int]:
    if isinstance(e, str):
        return [index[e]]
    op, args = e
    if op != combine or len(args) != 2:
        raise ValueError(f"operator {op!r} is not supported in Lean witness expressions of a study combining by "
                         f"{combine!r}")
    return [k for a in args for k in _expr_leaves(a, index, combine)]


def _hyps(c: Content, axioms) -> tuple[str, str]:
    """The axiom literals' statements as a chain of hypotheses (``(A) → (B) → ``) and the binder
    names (``h₁ h₂``)."""
    stmts = "".join(f"({axiom_statement(c, a)}) → " for a in axioms)
    names = " ".join(f"h{chr(0x2080 + i)}" for i in range(1, len(axioms) + 1))
    return stmts, names


def _guard_axioms(d: str) -> list[str]:
    return [f"/-- info: '{d}' depends on axioms: [{', '.join(STANDARD_AXIOMS)}] -/",
            "#guard_msgs (whitespace := lax) in", f"#print axioms {d}"]


def _render_count(ns: str, n: int, total: int, n_open: int, decl: str, hyps: str = "", names: str = "") -> list[str]:
    """The count theorem's statement: exactly ``total`` rows are realised (``n_open`` = 0, or under
    axioms), or between ``total - n_open`` and ``total``."""
    target = f"= {total}" if not n_open else f"∈ Set.Icc {total - n_open} {total}"
    lam = f"fun {names} ↦ {decl} {names}" if names else decl
    return [f"example : {hyps}{{r : Row {n} | ∃ X : TopCat.{{u}}, Realises {ns}.prop X r}}.ncard {target} :=",
            f"  {lam}"]


def _render_conditional(c: Content, s, ns: str, n: int, total: int, opened=None) -> list[str]:
    """Each conditional result: under the axioms' statements, completeness on every row (and the
    count of realised rows, if named). A result with ``except`` combinations is stated outside the
    Lean list it names (``except_lean``), which is first checked to hold exactly the open rows those
    combinations leave out (in any order); its count lies between ``total`` less those rows and
    ``total``. ``opened``: the slice's open rows (computed if not given)."""
    from .slices import Open, decide, except_rows, row_str

    if opened is None:
        opened = [r for r in range(1 << n) if isinstance(decide(c, s, r), Open)]
    lines = ["", "/-! ### Results assuming axioms beyond ZFC -/", ""]
    for cr in s.conditional:
        hyps, names = _hyps(c, cr.axioms)
        if not cr.except_combinations:
            lines.append(f"-- completeness assuming {', '.join(cr.axioms)}: {cr.completeness}")
            lines.append(f"example : {hyps}∀ r : Row {n},")
            lines.append(f"    ((∃ X : TopCat.{{u}}, Realises {ns}.prop X r) ↔ {ns}.data.Consistent r) :=")
            lines.append(f"  fun {names} r ↦ {cr.completeness} {names} (r := r)")
            lines += _guard_axioms(cr.completeness)
            excepted: list[int] = []
        else:
            excepted = except_rows(s, cr, opened)
            lst = cr.except_lean
            lines.append(f"-- completeness assuming {', '.join(cr.axioms)}, except on the open rows {lst}: "
                         f"{cr.completeness}")
            lines.append("-- The rows it leaves out are the content's open rows with one of its 'except' combinations "
                         "(in any order):")
            for r in excepted:
                lines.append(f"-- {row_str(r, n)}")
            lines.append(f"example : List.Perm ({lst}.map Row.toList) [")
            for k, r in enumerate(excepted):
                sep = "," if k < len(excepted) - 1 else ""
                lines.append(f"    {_lean_bools(r >> i & 1 for i in range(n))}{sep}")
            lines.append("    ] := by decide +kernel")
            lines.append(f"example : {hyps}∀ r : Row {n}, r ∉ {lst} →")
            lines.append(f"    ((∃ X : TopCat.{{u}}, Realises {ns}.prop X r) ↔ {ns}.data.Consistent r) :=")
            lines.append(f"  fun {names} r hr ↦ {cr.completeness} {names} (r := r) hr")
            lines += _guard_axioms(cr.completeness)
        if cr.count is not None:
            lines.append(f"-- the count assuming {', '.join(cr.axioms)}: {cr.count}")
            lines += _render_count(ns, n, total, len(excepted), cr.count, hyps, names)
            lines += _guard_axioms(cr.count)
    return lines


def _render_slice(c: Content, s) -> list[str]:
    from .slices import Open, Refuted, Witness, base_rows, decide_all, row_str

    ns = f"TopologyByExample.Slices.{slice_lean_name(s)}"
    n, m = len(s.properties), len(s.base_spaces)
    combine = slice_combine(s)
    lines = [f"/-! ## Slice `{s.id}`: {s.name} -/", "", f"section {slice_lean_name(s)}", "", "/-! ### Properties, in slice order -/", ""]
    for i, pid in enumerate(s.properties):
        e = c.properties[pid].lean
        if e is None:
            raise ValueError(f"slice {s.id}: property {pid} has no Lean expression")
        lines.append(f"-- {i}: {pid}")
        lines.append(f"example (X : Type u) [TopologicalSpace X] : ({ns}.prop {i}).Holds X ↔ {e} := Iff.rfl")
    lines += ["", "/-! ### Clauses, in priority order -/", ""]
    lines.append(f"example : {ns}.data.clauses = [")
    cls = slice_clauses(c, s)
    for k, (x, hyps, concl) in enumerate(cls):
        sep = "," if k < len(cls) - 1 else ""
        lines.append(f"    {_lean_clause(hyps, concl)}{sep} -- {k}: {x.id}")
    lines.append("    ] := by decide")
    lines += ["", "/-! ### Base rows, in the order of `base_spaces` -/", ""]
    rows = base_rows(c, s)
    index = {b: k for k, b in enumerate(s.base_spaces)}
    for k, b in enumerate(s.base_spaces):
        r = rows[b]
        if r is None:
            raise ValueError(f"slice {s.id}: base space {b} has an undetermined row")
        if space_requirements(c, b):
            raise ValueError(f"slice {s.id}: base spaces needing axioms are not supported in Lean yet")
        lines.append(f"-- {k}: {b} ({row_str(r, n)})")
        lines.append(f"example : ({ns}.data.baseRow {k}).toList = {_lean_bools(r >> i & 1 for i in range(n))} := by decide")
    lines.append(f"-- top space: {s.top_space}")
    lines.append(f"example : {ns}.data.top = {index[s.top_space]} := rfl")
    results = decide_all(c, s)
    for r, res in enumerate(results):
        if not isinstance(res, (Refuted, Witness, Open)):
            raise ValueError(f"slice {s.id}: row {row_str(r, n)} is {res.kind}; not supported in Lean")
    clause_index = {x.id: (k, hyps, concl) for k, (x, hyps, concl) in enumerate(cls)}
    opened = [r for r, res in enumerate(results) if isinstance(res, Open)]
    if opened:
        lines += _render_open_table(s, ns, n, results, opened, clause_index, index, combine)
    else:
        lines += _render_full_table(s, ns, n, m, results, clause_index, index, combine)
    total = sum(1 for res in results if not isinstance(res, Refuted))
    if s.lean is not None:
        lines += _render_slice_theorems(s, ns, n, m, open_rows=bool(opened), combine=combine)
        if s.lean.get("count"):
            lines.append(f"-- the number of realised rows: {s.lean['count']}")
            lines += _render_count(ns, n, total, len(opened), s.lean["count"])
            lines += _guard_axioms(s.lean["count"])
    if s.conditional:
        lines += _render_conditional(c, s, ns, n, total, opened)
    lines += ["", f"end {slice_lean_name(s)}", ""]
    return lines


def _render_full_table(s, ns: str, n: int, m: int, results, clause_index, index, combine: str = "sum") -> list[str]:
    """The Python result on every row as full outcomes, compared with `SliceData.solve` (a study
    with no open rows). Both checks use `decide +kernel`: the elaborator's `decide` exceeds the
    recursion limit on a table of 512 rows, and the kernel is no slower on the smaller ones."""
    from .slices import Refuted, row_str

    table = f"{slice_lean_name(s).lower()}Table"
    lines = ["", "/-! ### The Python algorithm's result on every row -/", ""]
    lines.append(f"/-- The result of the Python `decide` on every row of `{s.id}`, in Python's row order. -/")
    lines.append(f"noncomputable def {table} : List (Row {n} × Outcome {n} {m}) := [")
    for r, res in enumerate(results):
        if isinstance(res, Refuted):
            out = f".refuted {_lean_clause(*clause_index[res.theorem][1:])}"
            note = f"refuted by {res.theorem}"
        else:
            out = f".witness ({_lean_expr(res.expression, index, combine)})"
            note = "witness"
        sep = "," if r < (1 << n) - 1 else ""
        lines.append(f"    ({_lean_row(r >> i & 1 for i in range(n))}, {out}){sep} -- {row_str(r, n)}: {note}")
    lines.append("    ]")
    lines.append("")
    lines.append("-- The table lists every row exactly once, in the order of `Row.all`.")
    lines.append(f"example : {table}.map (·.1.toList) = (Row.all {n}).map Row.toList :=")
    lines.append("  -- Compared through the numbers of the rows, which kernel evaluation computes faster.")
    lines.append("  Row.map_toList_fst_eq_map_toList_all (by decide +kernel)")
    lines.append("-- The Lean algorithm agrees with the Python one on every row.")
    lines.append(f"example : {table}.all (fun e ↦ {ns}.data.solve e.1 == e.2) = true := by")
    lines.append("  decide +kernel")
    return lines


def _render_open_table(s, ns: str, n: int, results, opened, clause_index, index, combine: str = "sum") -> list[str]:
    """For a study with open rows: the module's `openRows` against the content's open rows, and
    the Python result on every row as a compact `OutcomeCode` (refuting clause index, witness
    base indices from left to right, or `open`) in the order of `Row.all`, compared with
    `SliceData.solveExcept` by kernel evaluation."""
    from .slices import Open, Refuted, row_str

    table = f"{slice_lean_name(s)[:1].lower()}{slice_lean_name(s)[1:]}Table"
    lines = ["", "/-! ### The open rows: those an open problem asks about, set aside -/", ""]
    lines.append("-- The module's open rows are the content's, in the order of `Row.all`:")
    for r in opened:
        lines.append(f"-- {row_str(r, n)} (problem {results[r].problem})")
    lines.append(f"example : {ns}.openRows.map Row.toList = [")
    for k, r in enumerate(opened):
        sep = "," if k < len(opened) - 1 else ""
        lines.append(f"    {_lean_bools(r >> i & 1 for i in range(n))}{sep}")
    lines.append("    ] := by decide")
    lines += ["", "/-! ### The Python algorithm's result on every row -/", ""]
    lines.append(f"/-- The result of the Python `decide` on every row of `{s.id}`, in the order of `Row.all`: the")
    lines.append("index of the refuting clause, the base spaces of the witness from left to right, or `open`. -/")
    lines.append(f"noncomputable def {table} : List OutcomeCode := [")
    for r, res in enumerate(results):
        if isinstance(res, Refuted):
            out, note = f".refuted {clause_index[res.theorem][0]}", f"refuted by {res.theorem}"
        elif isinstance(res, Open):
            out, note = ".open", f"open ({res.problem})"
        else:
            out, note = f".witness [{', '.join(map(str, _expr_leaves(res.expression, index, combine)))}]", "witness"
        sep = "," if r < (1 << n) - 1 else ""
        lines.append(f"    {out}{sep} -- {row_str(r, n)}: {note}")
    lines.append("    ]")
    lines.append("")
    lines.append("-- The Lean algorithm, with the open rows set aside, agrees with the Python one on every row")
    lines.append("-- (`Row.all` lists the rows in Python's order, as the table of a study without open rows checks).")
    lines.append(f"example : (Row.all {n}).map (fun r ↦ ({ns}.data.solveExcept {ns}.openRows r).code {ns}.data) =")
    lines.append(f"    {table} := by")
    lines.append("  -- Rows as the binary digits of numbers, which kernel evaluation handles faster.")
    lines.append("  rw [SliceData.map_code_solveExcept_all]")
    lines.append("  decide +kernel")
    return lines


#: The axioms a slice's correctness and completeness theorems may use (Lean's standard three).
STANDARD_AXIOMS = ("propext", "Classical.choice", "Quot.sound")


def _render_slice_theorems(s, ns: str, n: int, m: int, open_rows: bool = False,
                           combine: str = "sum") -> list[str]:
    """Checks of the slice's ``lean`` field: the named theorems exist, have the statement shape of
    correctness (for some base library in `Type`) and of universe-polymorphic completeness, and
    use only the standard axioms. For a study with open rows, the shapes are those of the
    algorithm with the open rows set aside: correctness of `solveExcept` (which answers `open`
    exactly on the open rows), and completeness on every row that is not open. For a study whose
    witnesses are products (``combine: product``), correctness reads the witness trees through the
    product combinator: `(data.solve r).CorrectBy .prod data prop B r`."""
    corr, comp = s.lean["correctness"], s.lean["completeness"]
    lines = ["", "/-! ### The algorithm's correctness and completeness theorems -/", ""]
    lines.append(f"-- correctness: {corr}")
    if combine != "sum" and open_rows:
        raise ValueError(f"slice {s.id}: a study combining by {combine!r} with open rows is not supported in Lean yet")
    if combine != "sum":
        lines.append(f"example : ∃ B : Fin {m} → TopCat.{{0}}, ∀ r : Row {n},")
        lines.append(f"    ({ns}.data.solve r).CorrectBy {COMBINATORS[combine]} {ns}.data {ns}.prop B r :=")
        lines.append(f"  ⟨_, fun r ↦ {corr} r⟩")
        lines.append(f"-- completeness, in every universe: {comp}")
        lines.append(f"example : ∀ r : Row {n}, (∃ X : TopCat.{{u}}, Realises {ns}.prop X r) ↔ {ns}.data.Consistent r :=")
        lines.append(f"  fun r ↦ {comp} r")
    elif open_rows:
        lines.append(f"example : ∃ B : Fin {m} → TopCat.{{0}}, ∀ r : Row {n},")
        lines.append(f"    ({ns}.data.solveExcept {ns}.openRows r).Correct {ns}.data {ns}.openRows {ns}.prop B r :=")
        lines.append(f"  ⟨_, fun r ↦ {corr} (r := r)⟩")
        lines.append(f"-- completeness outside the open rows, in every universe: {comp}")
        lines.append(f"example : ∀ r : Row {n}, r ∉ {ns}.openRows →")
        lines.append(f"    ((∃ X : TopCat.{{u}}, Realises {ns}.prop X r) ↔ {ns}.data.Consistent r) :=")
        lines.append(f"  fun r hr ↦ {comp} (r := r) hr")
    else:
        lines.append(f"example : ∃ B : Fin {m} → TopCat.{{0}}, ∀ r : Row {n},")
        lines.append(f"    ({ns}.data.solve r).Correct {ns}.data {ns}.prop B r :=")
        lines.append(f"  ⟨_, fun r ↦ {corr} r⟩")
        lines.append(f"-- completeness, in every universe: {comp}")
        lines.append(f"example : ∀ r : Row {n}, (∃ X : TopCat.{{u}}, Realises {ns}.prop X r) ↔ {ns}.data.Consistent r :=")
        lines.append(f"  fun r ↦ {comp} r")
    for d in (corr, comp):
        lines += _guard_axioms(d)
    return lines


def _render_dense_slice_module(c: Content, s, lean_dir: Path) -> tuple[str, str]:
    """Render one formalised dense slice into its own parallel check module."""
    name = slice_lean_name(s)
    mod_name = f"TopologyByExample.Generated.SliceCheckDense{name}"
    body_lines = ["", *_render_slice(c, s), f"end {mod_name}", ""]
    body_text = "\n".join(body_lines)
    imports = [f"public import TopologyByExample.Slices.{name}", "import TopologyByExample.Slices.Open"]
    if s.lean is not None and f"public import {s.lean['module']}" not in imports:
        imports.append(f"import {s.lean['module']}")
    sub = slice_module_path(s, lean_dir).with_suffix("")
    if sub.is_dir():
        for f in sorted(sub.rglob("*.lean")):
            sub_mod = '.'.join(f.relative_to(lean_dir).with_suffix('').parts)
            if f"public import {sub_mod}" not in imports and f"import {sub_mod}" not in imports:
                imports.append(f"import {sub_mod}")
    if "assert_standard_axioms" in body_text:
        imports.append("meta import TopologyByExample.Crosswalk.AssertDecl")
    for m in needed_hand_written_modules(body_text, lean_dir):
        if f"public import {m}" not in imports and f"import {m}" not in imports:
            imports.append(f"import {m}")
    header = (
        f"/-\nCopyright (c) 2026 David R. MacIver. All rights reserved.\n"
        f"Released under Apache 2.0 license as described in the file LICENSE.\n"
        f"Authors: David R. MacIver\n-/\nmodule\n\n"
        + "\n".join(imports)
        + f"\n\n/-!\n# Machine check of dense slice `{s.id}`\n\n"
        f"GENERATED by `{GENERATOR}` from `content/`. Do not edit by hand.\n\n"
        "The generator was written by Claude (Anthropic's AI model) and Gemini (Google's AI model)\n"
        "working under the direction of David R. MacIver, who reviews it and is responsible for it.\n-/\n\n"
        "-- Generated lines are not wrapped, and the per-row tables are long.\n"
        "set_option linter.style.longLine false\n"
        "set_option linter.longDeclaration false\n"
        + generated_linter_options(
            "Per-command style linters for hand-written source are a large share of this module's cost."
        )
        + "\npublic section\n\nuniverse u\n\nopen TopologyByExample.Slices\n\n"
        f"namespace {mod_name}\n"
    )
    return mod_name, header + body_text


def render_slice_files(c: Content, lean_dir: Path = LEAN_DIR) -> tuple[str, dict[str, str]]:
    """The Lean check of the slices plus any sharded dense/sparse/conditional modules. Deterministic."""
    formalised = [s for s in c.slices.values() if
                  (s.lean is not None if s.sparse is not None else slice_module_path(s, lean_dir).is_file())]
    dense_formalised = [s for s in formalised if s.sparse is None]
    shard_dense = len(dense_formalised) >= 2
    imports: list[str] = []
    if not shard_dense:
        imports = [f"public import TopologyByExample.Slices.{slice_lean_name(s)}" for s in dense_formalised]
    conditional_sources: dict[str, str] = {}
    conditional_maps: dict[str, dict[int, tuple[str, str]]] = {}
    sharded_sparse: set[str] = set()
    sharded_sparse_mods: list[str] = []
    sharded_dense: set[str] = set()
    for s in formalised:
        if s.sparse is not None:
            from .sparse_studies import render_conditional_shards, render_sparse_check_modules
            if s.sparse.manifest['candidate_count'] >= 32:
                sparse_mods = render_sparse_check_modules(c, s, lean_dir)
                conditional_sources.update(sparse_mods)
                sharded_sparse.add(s.id)
                for sparse_mod in sorted(sparse_mods):
                    if sparse_mod not in sharded_sparse_mods:
                        sharded_sparse_mods.append(sparse_mod)
            elif s.lean is not None and f"public import {s.lean['module']}" not in imports:
                imports.append(f"public import {s.lean['module']}")
            shard_sources, shard_map = render_conditional_shards(c, s)
            if shard_sources:
                conditional_sources.update(shard_sources)
                conditional_maps[s.id] = shard_map
                for mod in sorted(shard_sources):
                    if not mod.endswith("Core") and f"public import {mod}" not in imports:
                        imports.append(f"public import {mod}")
            continue
        if shard_dense:
            dense_mod, dense_text = _render_dense_slice_module(c, s, lean_dir)
            conditional_sources[dense_mod] = dense_text
            sharded_dense.add(s.id)
            if f"import {dense_mod}" not in imports:
                imports.append(f"import {dense_mod}")
            continue
        if s.lean is not None and f"public import {s.lean['module']}" not in imports:
            imports.append(f"public import {s.lean['module']}")
        sub = slice_module_path(s, lean_dir).with_suffix("")
        if sub.is_dir():
            for f in sorted(sub.rglob("*.lean")):
                mod = f"public import {'.'.join(f.relative_to(lean_dir).with_suffix('').parts)}"
                if mod not in imports:
                    imports.append(mod)
    if sharded_sparse_mods:
        # Aggregate sharded sparse slice checks in a separate root module imported by
        # `TopologyByExample.lean`, so `Generated/SliceCheck.lean` (conditional witnesses +
        # open problems) compiles in parallel with the sparse witness shards instead of waiting
        # on the final `SliceCheckSparse*` tail.
        sparse_root_lines = [
            "/-",
            "Copyright (c) 2026 David R. MacIver. All rights reserved.",
            "Released under Apache 2.0 license as described in the file LICENSE.",
            "Authors: David R. MacIver",
            "-/",
            "module",
            "",
            *[f"import {m}" for m in sharded_sparse_mods],
            "",
            "/-!",
            "# Sparse study slice-check aggregator",
            "",
            f"GENERATED by `{GENERATOR}` from `content/`. Do not edit by hand.",
            "",
            "The generator was written by Claude (Anthropic's AI model) working under the direction of",
            "David R. MacIver, who reviews it and is responsible for it.",
            "-/",
            "",
        ]
        conditional_sources["TopologyByExample.Generated.SliceCheckSparse"] = "\n".join(sparse_root_lines)

    problem_decls = [(pid, x) for pid, pr in c.open_problems.items() for x in pr.lean]
    body_lines: list[str] = [""]
    for s in c.slices.values():
        if s not in formalised:
            body_lines += [f"-- slice {s.id}: no Lean module TopologyByExample.Slices.{slice_lean_name(s)}", ""]
            continue
        if s.sparse is not None:
            from .sparse_studies import render_check, render_conditional_check
            if s.id in sharded_sparse:
                if s.id in conditional_maps:
                    body_lines += render_conditional_check(c, s, conditional_maps[s.id])
                elif s.sparse.conditional_recipes:
                    body_lines += render_conditional_check(c, s)
            else:
                body_lines += render_check(c, s, conditional_shard_map=conditional_maps.get(s.id))
        elif s.id not in sharded_dense:
            body_lines += _render_slice(c, s)
    if problem_decls:
        body_lines += ["/-! ## Open problems: the Lean results each problem's page relies on exist and use only the "
                       "standard axioms -/", ""]
        for pid, x in problem_decls:
            body_lines.append(f"-- problem {pid}: {x.declaration}")
            body_lines.append(f"noncomputable example := @{x.declaration}")
            body_lines += _guard_axioms(x.declaration)
        body_lines.append("")
    body_lines += ["end TopologyByExample.Generated.SliceCheck", ""]
    if problem_decls or conditional_maps:
        # Import only the hand-written modules needed by the open problems and slice checks.
        body_text = "\n".join(body_lines)
        if "assert_standard_axioms" in body_text and "public meta import TopologyByExample.Crosswalk.AssertDecl" not in imports:
            imports.append("public meta import TopologyByExample.Crosswalk.AssertDecl")
        if shard_dense:
            for s in dense_formalised:
                name = slice_lean_name(s)
                if f"TopologyByExample.Slices.{name}." not in body_text:
                    continue
                if f"import TopologyByExample.Slices.{name}" not in imports:
                    imports.append(f"import TopologyByExample.Slices.{name}")
                sub = slice_module_path(s, lean_dir).with_suffix("")
                if sub.is_dir():
                    for f in sorted(sub.rglob("*.lean")):
                        sub_mod = f"import {'.'.join(f.relative_to(lean_dir).with_suffix('').parts)}"
                        if sub_mod not in imports:
                            imports.append(sub_mod)
        for m in needed_hand_written_modules(body_text, lean_dir):
            if f"public import {m}" not in imports:
                imports.append(f"public import {m}")
    if not imports:
        imports = ["public import TopologyByExample.Slices.Horn"]
    lines = _SLICE_HEADER.format(imports="\n".join(imports), generator=GENERATOR).splitlines() + body_lines
    return "\n".join(lines), conditional_sources


def render_slices(c: Content, lean_dir: Path = LEAN_DIR) -> str:
    """The Lean check of the slices for (valid, slice-checked) content. Deterministic."""
    text, _ = render_slice_files(c, lean_dir)
    return text


def main(argv: list[str] | None = None) -> int:
    import argparse

    from .content import load_references

    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true", help="only check that the Lean file is up to date")
    ap.add_argument("--content", type=Path, default=CONTENT_DIR)
    ap.add_argument("--output", type=Path, default=GENERATED)
    ap.add_argument("--slice-output", type=Path, default=SLICE_GENERATED,
                    help="the slice check (default: %(default)s)")
    args = ap.parse_args(argv)
    c = load_content(args.content)
    refs = load_references()
    problems = validate_content(c, refs)
    if problems:
        print("\n".join(problems))
        print(f"{len(problems)} problem(s); not generating.")
        return 1
    root_text, content_shards = render_content_files(c, refs.mathlib_crosswalk)
    outputs = [(args.output, root_text)]
    expected_content_shard_paths: set[Path] = set()
    content_shard_dir = args.output.with_suffix("")
    for mod, text in sorted(content_shards.items()):
        path = content_shard_dir / (mod.rsplit(".", 1)[-1] + ".lean")
        expected_content_shard_paths.add(path)
        outputs.append((path, text))
    expected_cond_paths: set[Path] = set()
    if args.slice_output is not None:
        slice_text, cond_sources = render_slice_files(c)
        outputs.append((args.slice_output, slice_text))
        for mod, text in sorted(cond_sources.items()):
            path = args.slice_output.parent / (mod.rsplit(".", 1)[-1] + ".lean")
            expected_cond_paths.add(path)
            outputs.append((path, text))
    status = 0
    for path, text in outputs:
        rel = path.relative_to(REPO_ROOT) if path.is_relative_to(REPO_ROOT) else path
        if args.check:
            current = path.read_text(encoding="utf-8") if path.is_file() else None
            if current != text:
                print(f"{rel} is out of date; run `uv run {GENERATOR}`.")
                status = 1
            else:
                print(f"{rel} is up to date.")
            continue
        path.parent.mkdir(parents=True, exist_ok=True)
        if path.is_file() and path.read_bytes() == text.encode("utf-8"):
            continue
        path.write_text(text, encoding="utf-8")
        print(f"wrote {rel}")
    if content_shard_dir.is_dir():
        for stale in sorted(content_shard_dir.glob("*.lean")):
            if stale not in expected_content_shard_paths:
                rel = stale.relative_to(REPO_ROOT) if stale.is_relative_to(REPO_ROOT) else stale
                if args.check:
                    print(f"{rel} is stale; run `uv run {GENERATOR}`.")
                    status = 1
                else:
                    stale.unlink()
                    print(f"removed stale {rel}")
    if args.slice_output is not None and args.slice_output.parent.is_dir():
        stale_candidates = sorted(
            [*args.slice_output.parent.glob("SliceCheckConditional*.lean"),
             *args.slice_output.parent.glob("SliceCheckSparse*.lean"),
             *args.slice_output.parent.glob("SliceCheckDense*.lean")]
        )
        for stale in stale_candidates:
            if stale not in expected_cond_paths:
                rel = stale.relative_to(REPO_ROOT) if stale.is_relative_to(REPO_ROOT) else stale
                if args.check:
                    print(f"{rel} is stale; run `uv run {GENERATOR}`.")
                    status = 1
                else:
                    stale.unlink()
                    print(f"removed stale {rel}")
    return status


if __name__ == "__main__":
    sys.exit(main())
