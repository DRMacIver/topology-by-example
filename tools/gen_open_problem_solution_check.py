# /// script
# requires-python = ">=3.12"
# dependencies = ["pyyaml>=6.0"]
# ///
"""Generate the Lean check tying each open-problem award to its catalogue statement.

Every award in ``data/open-problems/solutions/<ID>.yaml`` (a single mapping, or each entry of an
``awards:`` list) names a Lean declaration (``lean_declaration``) that is supposed to establish
its ``side`` of the catalogue statement ``P`` of problem ``<ID>`` (``lean_name`` in
``notes/open-problems-survey/catalogue.json``). This script writes sharded Lean modules with
one ``example`` per award asserting that the declaration has a type the side accepts:

* ``proved``: ``P``; ``disproved``: ``¬ P``;
* ``independent``: ``IndependentOfZFC P`` or ``IndependentOfZFC (¬ P)``;
* ``resolved`` (a ``literature_resolution`` recording no side): any one of the four forms above;
* ``consistent`` (``consistent_not``: the same with ``¬ P``): ``ConsistentWithZFC P``,
  ``ConsistentRelativeToSupercompact P``, or ``H → P`` for a hypothesis ``H`` certified by the
  award's ``forcing_declaration`` as ``ConsistentWithZFC H``, ``IndependentOfZFC H``,
  ``IndependentOfZFC H'`` with ``H = ¬ H'``, or ``ConsistentRelativeToSupercompact H`` (the
  implication and the certificate are checked against the same ``H``);
* ``equivalent`` (to problem ``Q``): ``P ↔ Q`` (``P ↔ ¬ Q`` when ``negated``, also stated as
  ``Q ↔ ¬ P`` or ``¬ P ↔ Q``), either way round.

A model question (``model_question`` in the catalogue) is answered only by its named side or a
full resolution: the generator refuses to write the check while an award on it has the opposite
side or is an equivalence into or out of it.

Each declaration (and the certificate of an ``H → P`` award) must depend only on the standard
axioms (``assert_standard_axioms``). A record's ``forcing_declaration``, when present, must name
an existing declaration; it is required for ``independent`` resolutions.

    uv run tools/gen_open_problem_solution_check.py [--check] [--out-dir DIR]
    uv run tools/gen_open_problem_solution_check.py --orphans [--format text|json]
    uv run tools/gen_open_problem_solution_check.py --audit --out-dir work/exploit-audit/audit

The default output is ``lean/TopologyByExample/OpenProblems/Solutions/LinkCheck/``, built with the
library through the ``TopologyByExample.OpenProblems.+`` glob (the main library never imports it).
It is gitignored and never committed (hash-bucketed shards would make concurrent solution pull
requests conflict): run this before ``lake build`` locally; CI's Lean job runs it before building.
``--orphans`` reports, without failing, catalogue problems with no award for which some
declaration under ``OpenProblems/Solutions/`` looks (by its signature text) like a proof of ``P``
or ``¬ P``. ``--audit`` writes non-library files that classify each declaration's type instead of
asserting it (one ``LINKAUDIT|...`` info line per record, with the axioms it uses), for
``lake env lean <file>`` from ``lean/``; ``--summarise LOG...`` turns those logs into a table.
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

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.open_problems import parse_solution_file  # noqa: E402

REPO_ROOT = Path(__file__).resolve().parents[1]
LEAN_DIR = REPO_ROOT / "lean"
CATALOGUE = REPO_ROOT / "notes" / "open-problems-survey" / "catalogue.json"
SOLUTIONS = REPO_ROOT / "data" / "open-problems" / "solutions"
DEFAULT_OUT = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Solutions" / "LinkCheck"
GENERATOR = "tools/gen_open_problem_solution_check.py"
SHARD_COUNT = 64
BRIDGE_MODULE = "TopologyByExample.Forcing.Bridge.Basic"
SUPERCOMPACT_MODULE = "TopologyByExample.Axioms.Independence.PFA"
SOLUTIONS_LEAN = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Solutions"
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
# A ``namespace`` keyword whose name is wrapped onto the following line(s).
_NAMESPACE_WRAP_RE = re.compile(r"^namespace[ \t]*\n\s*(?=\S)", re.M)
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
    # What the award establishes (``open_problems.VALID_SIDES``); see the module docstring.
    side: str = ""
    # For ``side == "equivalent"``: the other problem's statement and module, and the polarity.
    other: str = ""
    other_module: str = ""
    negated: bool = False
    # The award's position among the problem's awards (1-based) and their number.
    index: int = 1
    count: int = 1
    # The side that answers the problem (and, for an equivalence, the other problem) if it is a
    # model question.
    model_question: str = ""
    other_model_question: str = ""

    def __post_init__(self) -> None:
        if not self.side:
            default = {"proved": "proved", "disproved": "disproved", "independent": "independent",
                       "consistent": "consistent", "equivalent": "equivalent"}
            object.__setattr__(self, "side", default.get(self.resolution, "resolved"))

    @property
    def refusal(self) -> str:
        """Why the award cannot count on a model question, or ``""``."""
        opposite = {"consistent": "consistent_not", "consistent_not": "consistent"}
        if self.model_question and self.side == opposite[self.model_question]:
            return (f"{self.problem_id} is a model question answered only by `{self.model_question}`; "
                    f"a `{self.side}` award does not count")
        if self.side == "equivalent" and (self.model_question or self.other_model_question):
            return f"{self.problem_id}: an equivalence cannot merge into or out of a model question"
        return ""

    @property
    def label(self) -> str:
        award = f" award {self.index}" if self.count > 1 else ""
        side = f", {self.side}" if self.side not in (self.resolution, "resolved") else ""
        return f"{self.problem_id}{award} ({self.resolution}{side})"


def load_records(catalogue: Path = CATALOGUE, solutions: Path = SOLUTIONS) -> list[Record]:
    problems = {p["id"]: p for p in json.loads(catalogue.read_text(encoding="utf-8"))["problems"]}
    out = []
    for path in sorted(solutions.glob("*.yaml")):
        raw = yaml.safe_load(path.read_text(encoding="utf-8"))
        awards = parse_solution_file(raw, source=str(path), expected_pid=path.stem)
        problem = problems[path.stem]
        for i, a in enumerate(awards, 1):
            other = problems.get(a.equivalent_to, {}) if a.equivalent_to else {}
            out.append(Record(
                problem_id=a.problem_id,
                resolution=a.resolution,
                declaration=a.lean_declaration,
                forcing=a.forcing_declaration,
                statement=str(problem["lean_name"]).strip(),
                statement_module=str(problem["lean_module"]).strip(),
                side=a.side,
                other=str(other.get("lean_name") or "").strip(),
                other_module=str(other.get("lean_module") or "").strip(),
                negated=a.negated,
                index=i,
                count=len(awards),
                model_question=str(problem.get("model_question") or "").strip(),
                other_model_question=str(other.get("model_question") or "").strip(),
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
    for line in _NAMESPACE_WRAP_RE.sub("namespace ", _strip_comments(text)).splitlines():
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


# Expected forms: label -> (Lean type template, proof-term templates). `P` is the statement, `Q`
# the other statement of an equivalence, `d` the declaration and `c` the certificate.
_CONS = f"{FORCING_NS}.ConsistentWithZFC"
_SUPER = f"{FORCING_NS}.ConsistentRelativeToSupercompact"
_HYP = f"(Nonempty ({_CONS} H) ∨ Nonempty ({_SUPER} H))"
_HYP_PROOFS = ("⟨_, {d}, Or.inl ⟨{c}⟩⟩", "⟨_, {d}, Or.inl ⟨{c}.toConsistentWithZFC⟩⟩",
               "⟨_, {d}, Or.inl ⟨{c}.consistentNot⟩⟩", "⟨_, {d}, Or.inr ⟨{c}⟩⟩")
FORMS = {
    "P": ("{P}", ("{d}",)),
    "notP": ("¬ {P}", ("{d}",)),
    "independent": (f"Nonempty ({FORCING_NS}.IndependentOfZFC {{P}})", ("⟨{d}⟩",)),
    "independentNot": (f"Nonempty ({FORCING_NS}.IndependentOfZFC (¬ {{P}}))", ("⟨{d}⟩",)),
    "consistent": (f"Nonempty ({_CONS} {{P}})", ("⟨{d}⟩",)),
    "consistentNot": (f"Nonempty ({_CONS} (¬ {{P}}))", ("⟨{d}⟩",)),
    "supercompact": (f"Nonempty ({_SUPER} {{P}})", ("⟨{d}⟩",)),
    "supercompactNot": (f"Nonempty ({_SUPER} (¬ {{P}}))", ("⟨{d}⟩",)),
    "implies": (f"∃ H : Prop, (H → {{P}}) ∧ {_HYP}", _HYP_PROOFS),
    "impliesNot": (f"∃ H : Prop, (H → ¬ {{P}}) ∧ {_HYP}", _HYP_PROOFS),
    "iff": ("{P} ↔ {Q}", ("{d}", "{d}.symm")),
    # Also `Q ↔ ¬ P` and `¬ P ↔ Q`, classically the same statement.
    "iffNot": ("{P} ↔ ¬ {Q}", ("{d}", "{d}.symm", "iff_not_comm.1 {d}", "(not_iff_comm.1 {d}).symm")),
}
# The forms each side accepts.
ACCEPTED = {
    "proved": ("P",),
    "disproved": ("notP",),
    "independent": ("independent", "independentNot"),
    "resolved": ("P", "notP", "independent", "independentNot"),
    "consistent": ("consistent", "supercompact", "implies"),
    "consistent_not": ("consistentNot", "supercompactNot", "impliesNot"),
    "equivalent": ("iff",),
}
# Forms needing the certificate (`forcing_declaration`), and sides needing a forcing declaration.
NEEDS_CERTIFICATE = {"implies", "impliesNot"}
NEEDS_FORCING = {"independent"}
# Resolutions the generator understands (kept in step with `open_problems.VALID_RESOLUTIONS`).
RESOLUTIONS = {"proved", "disproved", "independent", "consistent", "literature_resolution", "equivalent"}


def accepted_forms(r: Record) -> tuple[str, ...]:
    if r.side == "equivalent":
        return ("iffNot",) if r.negated else ("iff",)
    forms = ACCEPTED[r.side]
    if not r.forcing:
        forms = tuple(f for f in forms if f not in NEEDS_CERTIFICATE)
    return forms


def _disjunction(r: Record, labels: tuple[str, ...]) -> list[str]:
    """An ``example`` that the declaration proves one of the accepted forms."""
    P, d = _ident(r.statement), _ident(r.declaration)
    Q = _ident(r.other) if r.other else ""
    c = _ident(r.forcing) if r.forcing else ""
    types = [FORMS[k][0].format(P=P, Q=Q) for k in labels]
    proofs = [[t.format(d=d, c=c) for t in FORMS[k][1]] for k in labels]
    if len(labels) == 1 and len(proofs[0]) == 1:
        return [f"example : {types[0]} := {proofs[0][0]}"]
    goal = " ∨ ".join(f"({t})" for t in types) if len(types) > 1 else types[0]
    lines = [
        "set_option linter.unreachableTactic false in",
        "set_option linter.unusedTactic false in",
        "example :",
        f"    {goal} := by",
        "  first",
    ]
    for i, alternatives in enumerate(proofs):
        for proof in alternatives:
            term = proof if i == len(proofs) - 1 else f"Or.inl {proof}"
            for _ in range(i):
                term = f"Or.inr ({term})"
            lines.append(f"  | exact {term}")
    return lines


def render_check_lines(r: Record) -> list[str]:
    lines = [f"-- {r.label}"]
    if r.refusal:
        return lines + [f"-- {r.refusal}", "#guard false"]
    if r.side == "equivalent" and not r.other:
        return lines + [f"-- {r.problem_id}: equivalence to a problem not in the catalogue", "#guard false"]
    forms = accepted_forms(r)
    lines += _disjunction(r, forms)
    lines.append(f"assert_standard_axioms {_ident(r.declaration)}")
    if r.forcing:
        if r.side in ("consistent", "consistent_not"):
            # The certificate may carry the consistency: it must be standard too.
            lines.append(f"assert_standard_axioms {_ident(r.forcing)}")
        else:
            lines.append(f"example : True := (fun _ ↦ trivial) @{_ident(r.forcing)}")
    elif r.side in NEEDS_FORCING:
        lines.append(f"-- {r.problem_id}: `{r.resolution}` resolution without a forcing_declaration")
        lines.append("#guard false")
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
{imports}

/-!
# {title}

GENERATED by `{generator}` from `data/open-problems/solutions/`
and the open-problems catalogue. Do not edit by hand. Each `example` checks that an award's
`lean_declaration` establishes its side of the catalogue statement in a form that side accepts,
and `assert_standard_axioms` that it depends only on the standard axioms.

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
            if r.other_module:
                imports.add(r.other_module)
            if not audit and r.side in ("consistent", "consistent_not"):
                imports.add(SUPERCOMPACT_MODULE)
            for name in (r.declaration, r.forcing):
                if name and modules.get(name):
                    imports.add(sorted(modules[name])[0])
        body: list[str] = []
        for r in sorted(items, key=lambda r: (r.problem_id, r.index)):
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
                                  + [f"import {AXIOMS_MODULE}"]),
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


_THEOREM_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|public|noncomputable)\s+)*(?:theorem|lemma|def|abbrev)\s+"
    r"(?P<name>[^\s:({\[⦃]+)(?P<rest>.*)$"
)


def solution_signatures(root: Path = SOLUTIONS_LEAN) -> list[tuple[str, str, str]]:
    """``(full name, signature text, file)`` for every theorem or definition under
    ``OpenProblems/Solutions/``
    (the generated checks excluded); the signature runs up to the first ``:=``."""
    out = []
    for path in sorted(root.rglob("*.lean")):
        if path.is_relative_to(DEFAULT_OUT):
            continue
        lines = _strip_comments(path.read_text(encoding="utf-8", errors="replace")).splitlines()
        scopes: list[list[str]] = []
        for i, line in enumerate(lines):
            line = line.rstrip()
            if m := _NAMESPACE_RE.match(line):
                scopes.append(m.group(1).split("."))
            elif _SECTION_RE.match(line) or _MUTUAL_RE.match(line):
                scopes.append([])
            elif _END_RE.match(line):
                if scopes:
                    scopes.pop()
            elif m := _THEOREM_RE.match(line):
                sig = [m.group("rest")]
                j = i + 1
                while ":=" not in sig[-1] and not sig[-1].rstrip().endswith(" where") and j < min(len(lines), i + 40):
                    sig.append(lines[j])
                    j += 1
                text = " ".join(" ".join(sig).split(":=", 1)[0].split())
                name = m.group("name").removeprefix("_root_.")
                prefix = [] if m.group("name").startswith("_root_.") else [x for sc in scopes for x in sc]
                rel = path.relative_to(REPO_ROOT) if path.is_relative_to(REPO_ROOT) else path
                out.append((".".join(prefix + [name]), text, str(rel)))
    return out


def find_orphans(catalogue: Path = CATALOGUE, solutions: Path = SOLUTIONS,
                 root: Path = SOLUTIONS_LEAN) -> list[dict[str, object]]:
    """Catalogue problems with no award whose statement a solution theorem's signature mentions.

    A cheap textual heuristic, for a report: ``exact`` when the signature has no binders and its
    type is the statement or its negation (possibly qualified or parenthesised), else
    ``mentions`` when the statement's name occurs in the conclusion after the last top-level
    colon of the signature (hypotheses alone do not count)."""
    problems = json.loads(catalogue.read_text(encoding="utf-8"))["problems"]
    awarded = {p.stem for p in solutions.glob("*.yaml")}
    by_short: dict[str, list[dict]] = defaultdict(list)
    for p in problems:
        if p["id"] not in awarded:
            by_short[str(p["lean_name"]).rsplit(".", 1)[-1]].append(p)
    word = re.compile(r"(?<![\w.'])(?:[\w']+\.)*([\w']+)(?![\w'])")
    found: dict[str, dict[str, object]] = {}
    for name, sig, path in solution_signatures(root):
        conclusion = sig
        depth, cut = 0, -1
        for k, ch in enumerate(sig):
            if ch in "([{⦃⟨":
                depth += 1
            elif ch in ")]}⦄⟩":
                depth -= 1
            elif ch == ":" and depth == 0 and sig[k:k + 2] != ":=":
                cut = k
        if cut >= 0:
            conclusion = sig[cut + 1:]
        has_binders = cut > 0 and sig[:cut].strip() != ""
        for m in word.finditer(conclusion):
            for prob in by_short.get(m.group(1), ()):
                bare = conclusion.strip().strip("()").strip()
                bare = re.sub(r"^(?:[\w.]*\.)?(?:IndependentOfZFC|ConsistentWithZFC|"
                              r"ConsistentRelativeToSupercompact)\b", "", bare).strip().strip("()").strip()
                bare = bare[1:].strip() if bare.startswith("¬") else bare
                single = re.fullmatch(rf"(?:[\w']+\.)*{re.escape(m.group(1))}", bare.strip("() "))
                kind = "exact" if not has_binders and single else "mentions"
                hit = found.setdefault(prob["id"], {"problem_id": prob["id"], "statement": prob["lean_name"],
                                                     "exact": [], "mentions": []})
                bucket = hit[kind]
                assert isinstance(bucket, list)
                if name not in bucket:
                    bucket.append(name)
                hit.setdefault("files", set()).add(path)  # type: ignore[union-attr]
    out = []
    for pid in sorted(found):
        hit = found[pid]
        hit["files"] = sorted(hit["files"])  # type: ignore[arg-type]
        out.append(hit)
    return out


def report_orphans(fmt: str) -> int:
    orphans = find_orphans()
    if fmt == "json":
        print(json.dumps(orphans, indent=2, ensure_ascii=False))
        return 0
    exact = [o for o in orphans if o["exact"]]
    print(f"{len(orphans)} problem(s) with no award are mentioned in a solution theorem's conclusion; "
          f"{len(exact)} look like an exact proof of P or ¬ P. (Report only: crediting is the owner's call.)")
    for o in sorted(orphans, key=lambda o: (not o["exact"], o["problem_id"])):
        names = o["exact"] or o["mentions"]
        tag = "exact" if o["exact"] else "mentions"
        print(f"{o['problem_id']}\t{tag}\t{o['statement']}\t{', '.join(names)}\t{', '.join(o['files'])}")
    return 0


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--check", action="store_true", help="only check that the files are up to date")
    ap.add_argument("--audit", action="store_true", help="write classifying audit files instead")
    ap.add_argument("--out-dir", type=Path, default=DEFAULT_OUT)
    ap.add_argument("--only", nargs="*", help="restrict to these problem IDs")
    ap.add_argument("--summarise", nargs="*", type=Path, help="summarise audit logs and exit")
    ap.add_argument("--orphans", action="store_true",
                    help="report unawarded problems that a solution theorem seems to settle, and exit")
    ap.add_argument("--format", choices=("text", "json"), default="text", help="--orphans output format")
    args = ap.parse_args(argv)
    if args.summarise is not None:
        return summarise(args.summarise)
    if args.orphans:
        return report_orphans(args.format)
    records = load_records()
    if args.only:
        records = [r for r in records if r.problem_id in set(args.only)]
    unknown = sorted({r.resolution for r in records} - RESOLUTIONS)
    if unknown:
        print(f"unknown resolution(s): {unknown}")
        return 1
    if refused := [r.refusal for r in records if r.refusal]:
        for line in refused:
            print(f"error: {line}")
        return 1
    names = {n for r in records for n in (r.declaration, r.forcing) if n}
    modules = resolve_modules(names)
    unresolved = sorted(names - set(modules))
    for name in unresolved:
        print(f"error: no source declares {name}", file=sys.stderr)
    if unresolved:
        return 1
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
