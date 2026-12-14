# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0"]
# ///
"""Generate the Lean check tying each open-problem solution record to its catalogue statement.

Every file ``data/open-problems/solutions/<ID>.yaml`` names a Lean declaration
(``lean_declaration``) that is supposed to settle the catalogue statement ``P`` of problem
``<ID>`` (``lean_name`` in ``notes/open-problems-survey/catalogue.json``). This script writes
sharded Lean modules with one ``example`` per record asserting that the declaration has the type
its ``resolution`` requires:

* ``proved``: ``P``; ``disproved``: ``¬ P``;
* ``independent``: ``IndependentOfZFC P`` or ``IndependentOfZFC (¬ P)``;
* ``consistent``: ``ConsistentWithZFC P`` or ``ConsistentWithZFC (¬ P)``;
* ``literature_resolution``: any one of the forms above.

Each declaration must depend only on the standard axioms (``assert_standard_axioms``). A
record's ``forcing_declaration``, when present, must name an existing declaration; it is
required for ``independent`` and ``consistent`` resolutions.

    uv run tools/gen_open_problem_solution_check.py [--check] [--out-dir DIR]
    uv run tools/gen_open_problem_solution_check.py --audit --out-dir work/exploit-audit/audit

``--audit`` writes non-library files that classify each declaration's type instead of asserting
it (one ``LINKAUDIT|...`` info line per record, with the axioms it uses), for
``lake env lean <file>`` from ``lean/``; ``tools/gen_open_problem_solution_check.py --summarise
LOG...`` turns those logs into a table. The main library never imports these modules.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

import yaml

REPO_ROOT = Path(__file__).resolve().parents[1]
LEAN_DIR = REPO_ROOT / "lean"
CATALOGUE = REPO_ROOT / "notes" / "open-problems-survey" / "catalogue.json"
SOLUTIONS = REPO_ROOT / "data" / "open-problems" / "solutions"
DEFAULT_OUT = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Solutions" / "LinkCheck"
GENERATOR = "tools/gen_open_problem_solution_check.py"
SHARD_COUNT = 64
BRIDGE_MODULE = "TopologyByExample.Forcing.Bridge.Basic"
AXIOMS_MODULE = "TopologyByExample.Crosswalk.AssertDecl"
FORCING_NS = "TopologyByExample.Forcing"

# Lean source roots: (directory under lean/, module prefix it holds).
SOURCE_ROOTS = (
    ("TopologyByExample", "TopologyByExample"),
    ("OAI", "OAI"),
    ("Vaught", ""),
    ("HilbertSmith", ""),
)

_DECL_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|public|noncomputable|nonrec|unsafe|partial|"
    r"scoped|local|meta)\s+)*"
    r"(?:theorem|lemma|def|abbrev|structure|class|inductive|instance|axiom|opaque|irreducible_def)"
    r"\s+(?P<name>[^\s:({\[⦃]+)"
)
_QUICK_RE = re.compile(
    r"^[^\n]*?\b(?:theorem|lemma|def|abbrev|structure|class|inductive|instance|axiom|opaque|"
    r"irreducible_def)\s+([^\s:({\[⦃]+)",
    re.M,
)
_NAMESPACE_RE = re.compile(r"^namespace\s+(\S+)")
_SECTION_RE = re.compile(r"^(?:@\[[^\]]*\]\s*)*(?:(?:public|noncomputable|private)\s+)*section\b")
_MUTUAL_RE = re.compile(r"^mutual\b")
_END_RE = re.compile(r"^end(?:\s+(\S+))?\s*$")


@dataclass(frozen=True)
class Record:
    problem_id: str
    resolution: str
    declaration: str
    forcing: str
    statement: str
    statement_module: str


def load_records(catalogue: Path = CATALOGUE, solutions: Path = SOLUTIONS) -> list[Record]:
    problems = {p["id"]: p for p in json.loads(catalogue.read_text(encoding="utf-8"))["problems"]}
    out = []
    for path in sorted(solutions.glob("*.yaml")):
        raw = yaml.safe_load(path.read_text(encoding="utf-8"))
        pid = str(raw["problem_id"]).strip()
        problem = problems[pid]
        out.append(Record(
            problem_id=pid,
            resolution=str(raw["resolution"]).strip(),
            declaration=str(raw.get("lean_declaration") or "").strip(),
            forcing=str(raw.get("forcing_declaration") or "").strip(),
            statement=str(problem["lean_name"]).strip(),
            statement_module=str(problem["lean_module"]).strip(),
        ))
    return out


def _strip_comments(text: str) -> str:
    """Remove (nested) block comments and line comments, keeping line breaks."""
    out: list[str] = []
    i, n, depth = 0, len(text), 0
    while i < n:
        if text.startswith("/-", i):
            depth += 1
            i += 2
        elif depth and text.startswith("-/", i):
            depth -= 1
            i += 2
        elif depth:
            if text[i] == "\n":
                out.append("\n")
            i += 1
        elif text.startswith("--", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def _declared_names(text: str) -> list[str]:
    """Full names declared at the top level of a Lean file, tracking namespaces and sections."""
    scopes: list[tuple[str, list[str]]] = []
    names = []
    for line in _strip_comments(text).splitlines():
        line = line.rstrip()
        if m := _NAMESPACE_RE.match(line):
            scopes.append(("namespace", m.group(1).split(".")))
        elif _SECTION_RE.match(line) or _MUTUAL_RE.match(line):
            scopes.append(("section", []))
        elif m := _END_RE.match(line):
            if scopes:
                scopes.pop()
        elif m := _DECL_RE.match(line):
            name = m.group("name")
            if name.startswith("_root_."):
                names.append(name.removeprefix("_root_."))
                continue
            prefix = [part for kind, parts in scopes if kind == "namespace" for part in parts]
            names.append(".".join(prefix + [name]))
    return names


def _module_of(path: Path) -> str:
    rel = path.relative_to(LEAN_DIR).with_suffix("")
    parts = rel.parts
    if parts[0] in ("Vaught", "HilbertSmith"):
        parts = parts[1:]
    return ".".join(parts)


def resolve_modules(names: set[str], lean_dir: Path = LEAN_DIR) -> dict[str, list[str]]:
    """Map each wanted declaration name to the module(s) whose source declares it."""
    shorts = {n.rsplit(".", 1)[-1] for n in names}
    found: dict[str, list[str]] = defaultdict(list)
    for sub, _ in SOURCE_ROOTS:
        root = lean_dir / sub
        if not root.is_dir():
            continue
        for path in sorted(root.rglob("*.lean")):
            if ".lake" in path.parts or "Generated" in path.parts:
                continue
            if path.is_relative_to(DEFAULT_OUT):
                continue
            text = path.read_text(encoding="utf-8", errors="replace")
            # Cheap prefilter: some declaration line ends in a wanted short name.
            if not any(m.group(1).rsplit(".", 1)[-1] in shorts for m in _QUICK_RE.finditer(text)):
                continue
            module = _module_of(path)
            for name in _declared_names(text):
                if name in names:
                    found[name].append(module)
    return found


def _ident(name: str) -> str:
    """A Lean identifier for ``name``, guillemet-quoting components that need it."""
    parts = []
    for part in name.split("."):
        if re.fullmatch(r"[^\W\d][\w'!?₀-₉ₐ-ₜᵢ-ᵪ]*", part):
            parts.append(part)
        else:
            parts.append(f"«{part}»")
    return ".".join(parts)


def _bucket(key: str) -> int:
    return int(hashlib.sha256(key.encode("utf-8")).hexdigest(), 16) % SHARD_COUNT


# Expected forms: (label, Lean type template, proof-term template). `P` is the statement.
FORMS = {
    "P": ("{P}", "{d}"),
    "notP": ("¬ {P}", "{d}"),
    "independent": (f"Nonempty ({FORCING_NS}.IndependentOfZFC {{P}})", "⟨{d}⟩"),
    "independentNot": (f"Nonempty ({FORCING_NS}.IndependentOfZFC (¬ {{P}}))", "⟨{d}⟩"),
    "consistent": (f"Nonempty ({FORCING_NS}.ConsistentWithZFC {{P}})", "⟨{d}⟩"),
    "consistentNot": (f"Nonempty ({FORCING_NS}.ConsistentWithZFC (¬ {{P}}))", "⟨{d}⟩"),
}
ACCEPTED = {
    "proved": ("P",),
    "disproved": ("notP",),
    "independent": ("independent", "independentNot"),
    "consistent": ("consistent", "consistentNot"),
    "literature_resolution": tuple(FORMS),
}
NEEDS_FORCING = {"independent", "consistent"}


def _disjunction(r: Record, labels: tuple[str, ...]) -> list[str]:
    """An ``example`` that the declaration proves one of the accepted forms."""
    P, d = _ident(r.statement), _ident(r.declaration)
    types = [FORMS[k][0].format(P=P) for k in labels]
    proofs = [FORMS[k][1].format(d=d) for k in labels]
    if len(labels) == 1:
        return [f"example : {types[0]} := {proofs[0]}"]
    goal = " ∨ ".join(f"({t})" for t in types)
    lines = [
        "set_option linter.unreachableTactic false in",
        "set_option linter.unusedTactic false in",
        "example :",
        f"    {goal} := by",
        "  first",
    ]
    for i, proof in enumerate(proofs):
        term = proof if i == len(proofs) - 1 else f"Or.inl {proof}"
        for _ in range(i):
            term = f"Or.inr ({term})"
        lines.append(f"  | exact {term}")
    return lines


def render_check_lines(r: Record) -> list[str]:
    lines = [f"-- {r.problem_id} ({r.resolution})"]
    lines += _disjunction(r, ACCEPTED[r.resolution])
    lines.append(f"assert_standard_axioms {_ident(r.declaration)}")
    if r.forcing:
        lines.append(f"example : True := (fun _ ↦ trivial) @{_ident(r.forcing)}")
    elif r.resolution in NEEDS_FORCING:
        lines.append(f"-- {r.problem_id}: `{r.resolution}` resolution without a forcing_declaration")
        lines.append(f"#guard false")
    return lines


AUDIT_PRELUDE = r'''
set_option maxHeartbeats 1000000

open Lean Meta Elab Command in
/-- Classify the type of `decl` against the forms that settle the statement `stmt`. -/
def linkAudit (pid : String) (decl stmt : Name) (forcing : Name) : MetaM Unit := do
  let env ← getEnv
  let out (s : String) : MetaM Unit := logInfo m!"LINKAUDIT|{pid}|{s}"
  unless env.contains stmt do out s!"missing_statement|{stmt}"; return
  let mut forcingNote := "none"
  if !forcing.isAnonymous then
    match env.find? forcing with
    | none => forcingNote := "missing"
    | some ci =>
      let fty := ((toString (← ppExpr ci.type)).replace "\n" " ").take 200
      forcingNote := s!"ok:{fty}"
  let some ci := env.find? decl | out s!"missing_decl|{decl}|forcing={forcingNote}"; return
  let P := mkConst stmt
  let fns := `TopologyByExample.Forcing
  let mk (n : Name) (e : Expr) : Expr := mkApp (mkConst (fns ++ n)) e
  let forms : List (String × Expr) :=
    [("P", P), ("notP", mkNot P),
     ("independent", mk `IndependentOfZFC P), ("independentNot", mk `IndependentOfZFC (mkNot P)),
     ("consistent", mk `ConsistentWithZFC P), ("consistentNot", mk `ConsistentWithZFC (mkNot P)),
     ("split", mk `SplitByConsistentHypotheses P)]
  let ty ← instantiateMVars ci.type
  let classify (t : Expr) : MetaM (Option (String × String)) := do
    for (lbl, f) in forms do
      if t.consumeMData == f then return some (lbl, "syntactic")
    for (lbl, f) in forms do
      let ok ← tryCatchRuntimeEx (withReducible (isDefEq t f)) (fun _ => pure false)
      if ok then return some (lbl, "reducible")
    for (lbl, f) in forms do
      let ok ← tryCatchRuntimeEx (withDefault (isDefEq t f)) (fun _ => pure false)
      if ok then return some (lbl, "defeq")
    return none
  let axs ← collectAxioms decl
  let std := #[``propext, ``Classical.choice, ``Quot.sound]
  let bad := axs.filter (fun a => !std.contains a)
  let axNote := if bad.isEmpty then "std" else s!"NONSTANDARD:{bad.toList}"
  -- The whole type first (`¬ P` and `P` itself may be function types), then the conclusion
  -- after any hypotheses.
  let cls ← match ← classify ty with
    | some (l, h) => pure (some (l, h, ""))
    | none => do
        -- Peel hypotheses one at a time (a full telescope would also open `¬ P`).
        let n := (← forallTelescope ty fun xs _ => pure xs.size)
        let mut found := none
        for k in [1:n+1] do
          if found.isNone then
            found ← forallBoundedTelescope ty (some k) fun xs body => do
              let hyps ← xs.mapM fun x => do return toString (← ppExpr (← inferType x))
              return (← classify body).map fun (l, h) => (l, h, String.intercalate " ; " hyps.toList)
        pure found
  match cls with
  | some (l, h, "") => out s!"ok|{l}|{h}|axioms={axNote}|forcing={forcingNote}"
  | some (l, h, hyps) =>
    let hs := (hyps.replace "\n" " ").take 300
    out s!"conditional|{l}|{h}|hyps={hs}|axioms={axNote}|forcing={forcingNote}"
  | none =>
    let s := (toString (← ppExpr ty)).replace "\n" " "
    out s!"other|{s.take 400}|axioms={axNote}|forcing={forcingNote}"
'''


def render_audit_lines(r: Record) -> list[str]:
    forcing = f"`{_ident(r.forcing)}" if r.forcing else "Lean.Name.anonymous"
    return [
        f'run_meta linkAudit "{r.problem_id}|{r.resolution}" `{_ident(r.declaration)} '
        f"`{_ident(r.statement)} {forcing}"
    ]


HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

{imports}

/-!
# {title}

GENERATED by `{generator}` from `data/open-problems/solutions/`
and the open-problems catalogue. Do not edit by hand. Each `example` checks that a solution record's
`lean_declaration` proves its catalogue statement in the form its `resolution` claims, and
`assert_standard_axioms` that it depends only on the standard axioms.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped.
set_option linter.style.longLine false
-- This validation-only module intentionally exports no named declarations.
set_option linter.privateModule false
"""


def render_shards(
    records: list[Record], *, audit: bool, module_prefix: str, modules: dict[str, list[str]]
) -> dict[str, str]:
    buckets: dict[int, list[Record]] = defaultdict(list)
    for r in records:
        buckets[_bucket(r.problem_id)].append(r)
    shards = {}
    for b, items in sorted(buckets.items()):
        imports = {BRIDGE_MODULE}
        for r in items:
            imports.add(r.statement_module)
            for name in (r.declaration, r.forcing):
                if name and modules.get(name):
                    imports.add(sorted(modules[name])[0])
        body: list[str] = []
        for r in sorted(items, key=lambda r: r.problem_id):
            body += render_audit_lines(r) if audit else render_check_lines(r)
            if not audit:
                body.append("")
        name = f"Shard{b:02d}"
        if audit:
            text = "\n".join(["import Lean"] + [f"import {m}" for m in sorted(imports)]
                             + ["", AUDIT_PRELUDE, *body, ""])
        else:
            text = HEADER.format(
                imports="\n".join([f"import {m}" for m in sorted(imports)]
                                  + [f"meta import {AXIOMS_MODULE}"]),
                title=f"Open-problem solution records against their statements (shard {b:02d})",
                generator=GENERATOR,
            ) + "\n" + "\n".join(body)
        shards[f"{module_prefix}.{name}"] = text
    return shards


def summarise(logs: list[Path]) -> int:
    """Print one tab-separated line per audited record from ``lake env lean`` logs."""
    pat = re.compile(r"LINKAUDIT\|(.*)$")
    for log in logs:
        for line in log.read_text(encoding="utf-8", errors="replace").splitlines():
            if m := pat.search(line):
                print(m.group(1).replace("|", "\t"))
    return 0


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true", help="only check that the files are up to date")
    ap.add_argument("--audit", action="store_true", help="write classifying audit files instead")
    ap.add_argument("--out-dir", type=Path, default=DEFAULT_OUT)
    ap.add_argument("--only", nargs="*", help="restrict to these problem IDs")
    ap.add_argument("--summarise", nargs="*", type=Path, help="summarise audit logs and exit")
    args = ap.parse_args(argv)
    if args.summarise is not None:
        return summarise(args.summarise)
    records = load_records()
    if args.only:
        records = [r for r in records if r.problem_id in set(args.only)]
    unknown = sorted({r.resolution for r in records} - set(ACCEPTED))
    if unknown:
        print(f"unknown resolution(s): {unknown}")
        return 1
    names = {n for r in records for n in (r.declaration, r.forcing) if n}
    modules = resolve_modules(names)
    for name in sorted(names - set(modules)):
        print(f"warning: no source declares {name}", file=sys.stderr)
    out_dir: Path = args.out_dir.resolve()
    prefix = ".".join(out_dir.relative_to(LEAN_DIR).parts) if out_dir.is_relative_to(LEAN_DIR) else "LinkCheck"
    shards = render_shards(records, audit=args.audit, module_prefix=prefix, modules=modules)
    status = 0
    expected = set()
    for mod, text in sorted(shards.items()):
        path = out_dir / (mod.rsplit(".", 1)[-1] + ".lean")
        expected.add(path)
        rel = path.relative_to(REPO_ROOT) if path.is_relative_to(REPO_ROOT) else path
        if args.check:
            if not path.is_file() or path.read_text(encoding="utf-8") != text:
                print(f"{rel} is out of date; run `uv run {GENERATOR}`.")
                status = 1
            continue
        path.parent.mkdir(parents=True, exist_ok=True)
        if not path.is_file() or path.read_text(encoding="utf-8") != text:
            path.write_text(text, encoding="utf-8")
            print(f"wrote {rel}")
    if out_dir.is_dir():
        for stale in sorted(out_dir.glob("Shard*.lean")):
            if stale not in expected:
                if args.check:
                    print(f"{stale} is stale; run `uv run {GENERATOR}`.")
                    status = 1
                else:
                    stale.unlink()
    return status


if __name__ == "__main__":
    sys.exit(main())
