"""Automated candidate-batch mining and LLM-triaged admission for open problems.

Implements a human/agent-in-the-loop expansion pipeline over the repository's proof-
and conjecture-mining tools:

1. ``mine`` (:func:`mine_candidate_batch`): harvests candidate open problems from
   five sources — unformalized ``content/problems/`` cells, mature sparse-study
   minimal unresolved frontiers, ``tools/sharpness.py`` candidate sharpenings,
   ``tools/mine_conjectures.py`` ambient-aware implications, and operator transfer
   rules — deduplicating against ``catalogue.json`` and ``FrontierMined/`` (both
   syntactically and by SAT equivalence), filtering against ``ConstructionSearch`` and
   π-Base, flagging partial-profile near-miss spaces already in ``content/spaces/``,
   and synthesizing draft Lean 4 ``Prop`` statements from ``content/properties/*.md``.
2. Agent triage (via :func:`format_triage_prompt`): an LLM/mathematician works through
   the batch, knocking out easy candidates directly into ``content/`` + ``lean/``
   (so the main body of theory absorbs them and they never resurface) and assigning
   tier/score/domain/logical-type estimates to genuinely hard survivors.
3. ``admit`` (:func:`admit_triaged_batch`): validates triaged ``"admit"`` decisions,
   appends Lean 4 ``Prop`` declarations to ``FrontierMined/Admissions.lean``, allocates sequential
   ``TBE-OP-XXXX`` IDs, and updates ``catalogue.json`` and its summary counters.
"""

from __future__ import annotations

import argparse
from collections import Counter
from dataclasses import asdict, dataclass, field
from datetime import date
import hashlib
from itertools import combinations
import json
from pathlib import Path
import re
import textwrap
from typing import Any, Iterator, Mapping, Sequence

from . import REPO_ROOT
from .construct import Refutations
from .content import (
    CONTENT_DIR,
    Content,
    STATUS_RANK,
    established_conditions,
    evaluate,
    load_content,
    parse_expr,
)
from .content_lean import _expr, _lit, needed_hand_written_modules
from .mathlib_crosswalk import LEAN_DIR
from .mine_conjectures import (
    _select_property_group,
    mine_implication_conjectures,
    mine_transfer_conjectures,
)
from .neighborhood import _row_bool_map, all_space_profiles, cross_join_target
from .open_problems import (
    DEFAULT_CATALOGUE_PATH,
    DEFAULT_SOLUTIONS_PATH,
    FRONTIER_NAMESPACE,
    HALF_SIDES,
    PROVENANCE_LABELS,
    DIFFICULTY_DESCRIPTIONS,
    TIER_DESCRIPTIONS,
    TIER_ORDER,
    TYPE_SLUGS,
    is_frontier_module,
    load_open_problems_catalogue,
    read_catalogue_dedup_fast,
    read_catalogue_json,
    validate_difficulty,
)
try:
    from ._query import parse_frontier_lean_defs as _NATIVE_PARSE_FRONTIER_DEFS
except ImportError:
    _NATIVE_PARSE_FRONTIER_DEFS = None
from .sharpness import _load_pibase_space_rows, analyze_sharpness

ADMISSIONS_MODULE = f"{FRONTIER_NAMESPACE}.Admissions"
DEFAULT_FRONTIER_LEAN = LEAN_DIR.joinpath(*ADMISSIONS_MODULE.split(".")).with_suffix(".lean")
DEFAULT_DEFINITIONS_LEAN = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Definitions.lean"
MINED_SUPPLEMENTS = ("CompactProfiles", "CompactOpenQuestions", "HomeomorphismProfiles", "DomainProfiles", "PolishProfiles")
FRONTIER_REL_PATH = DEFAULT_FRONTIER_LEAN.relative_to(REPO_ROOT).as_posix()

VALID_SOURCES = ("problems", "frontier", "sharpness", "implications", "transfers")

DOMAIN_LABELS: dict[str, str] = {
    "set-theoretic-topology": "Set-Theoretic Topology",
    "beta-nat-ultrafilters": "βℕ, ℕ*, Ultrafilters & MAD Families",
    "selection-principles-reals": "Selection Principles & Special Sets of Reals",
    "compacta-homogeneity": "Compacta, Homogeneity & Efimov/Corson Spaces",
    "general-ordered-topology": "General, Ordered & Generalized Metric Spaces",
    "cp-theory-function-spaces": "C_p-Theory & Function Spaces",
    "topological-groups": "Topological Groups & Topological Algebra",
    "continua-dimension": "Continua, Hyperspaces & Dimension Theory",
    "cardinal-invariants-partitions": "Cardinal Invariants, Scattered Spaces & Partitions",
    "frontier-mined": "Project Frontier & Dataset-Mined Conjectures",
}

STUDY_TO_DOMAIN: dict[str, str] = {
    "compact-hausdorff": "compacta-homogeneity",
    "compact-connected-cw-complexes": "continua-dimension",
    "non-hausdorff-domain-theory": "general-ordered-topology",
    "polish-spaces": "continua-dimension",
    "homeomorphism-groups": "topological-groups",
    "connectedness-separation-covering": "set-theoretic-topology",
    "other-properties": "frontier-mined",
}

STUDY_TO_SOURCE_ID: dict[str, str] = {
    "compact-hausdorff": "pearl-2007-open-problems-ii",
    "compact-connected-cw-complexes": "steen-seebach-2e",
    "non-hausdorff-domain-theory": "gierz-hofmann-keimel-lawson-mislove-scott-2003",
    "polish-spaces": "kechris-1995-classical-dst",
    "homeomorphism-groups": "van-mill-2001-infinite-dimensional",
    "connectedness-separation-covering": "steen-seebach-2e",
    "other-properties": "steen-seebach-2e",
}

TIER_SCORE_BANDS: dict[str, tuple[int, int]] = {
    "S": (93, 99),
    "A": (86, 92),
    "B": (76, 85),
    "C": (55, 75),
}

# Aliases used inside OpenProblems/FrontierMined/Admissions.lean (from OpenProblems/Definitions.lean)
# mapped back to canonical property IDs for accurate SAT deduplication.
_OPEN_PROBLEMS_LEAN_ALIASES: dict[str, str] = {
    "T25Space": "urysohn",
    "CountablyTightSpace": "countable-tightness",
    "CardinalityAtMostContinuum": "cardinality-at-most-c",
    "WeightAtMostContinuum": "weight-at-most-c",
    "HasNontrivialConvergentSequence": "has-nontrivial-convergent-sequence",
    "ContainsBetaNat": "contains-beta-nat",
    "CorsonCompactSpace": "corson-compact",
    "EberleinCompactSpace": "eberlein-compact",
    "RadialSpace": "radial",
    "FrechetUrysohnSpace": "frechet-urysohn",
    "SequentialSpace": "sequential",
    "HereditarilyParacompactSpace": "hereditarily-paracompact",
    "HereditarilySeparableSpace": "hereditarily-separable",
    "CompletelyNormalSpace": "completely-normal",
    "PerfectlyNormalSpace": "perfectly-normal",
    "WeaklyLocallyCompactSpace": "weakly-locally-compact",
    "ZeroDimensionalSpace": "zero-dimensional",
    "TotallySeparatedSpace": "totally-separated",
    "IsCompletelyMetrizableSpace": "completely-metrizable",
    "BiconnectedSpace": "biconnected",
    "HasDispersionPoint": "has-dispersion-point",
    "HasCountableDispersionSet": "has-countable-dispersion-set",
    "FSpace": "f-space",
    "FiniteCantorBendixsonRankSpace": "finite-cantor-bendixson-rank",
    "CountablyCompactSpace": "countably-compact",
    "CountablyParacompactSpace": "countably-paracompact",
    "CountablyMetacompactSpace": "countably-metacompact",
    "MetacompactSpace": "metacompact",
    "ParacompactSpace": "paracompact",
    "ScatteredSpace": "scattered",
    "CompletelyRegularSpace": "completely-regular",
}

_LEAN_IDENT_RE = re.compile(r"^[A-Z][A-Za-z0-9_]*$")
_DEF_RE = re.compile(r"^def\s+([A-Za-z_][A-Za-z0-9_']*)\s*:\s*Prop\s*:=", re.M)


def _fmt_lit(prop: str, val: bool) -> str:
    return prop if val else f"~{prop}"


def _camel_case(text: str) -> str:
    parts = re.split(r"[^A-Za-z0-9]+", text)
    out = "".join(p[:1].upper() + p[1:] for p in parts if p)
    if not out or not out[0].isalpha():
        out = "Mined" + out
    return out


def _canonical_query_key(
    lits: Sequence[tuple[str, bool]],
    conditions: Sequence[str] = (),
) -> tuple[tuple[tuple[str, bool], ...], tuple[str, ...]]:
    return (tuple(sorted(set(lits))), tuple(sorted(set(conditions))))


def _make_candidate_id(source: str, canonical_payload: str) -> str:
    digest = hashlib.sha256(f"{source}:{canonical_payload}".encode("utf-8")).hexdigest()[:8]
    return f"CAND-{source}-{digest}"


@dataclass
class MinedCandidate:
    """One candidate open problem emitted by :func:`mine_candidate_batch`."""

    candidate_id: str
    source: str  # problems | frontier | sharpness | implications | transfers
    kind: str  # space_property | existence | implication | transfer
    title: str
    statement_prose: str
    logical_signature: dict[str, Any]
    lean_name_suggestion: str
    lean_prop_draft: str
    lean_imports_needed: list[str]
    suggested_domain: str
    suggested_source_id: str
    suggested_locator: str
    suggested_standing_assumptions: list[str]
    provenance_detail: dict[str, Any] = field(default_factory=dict)
    conditional_note: str = ""
    partial_profile_suspects: list[dict[str, Any]] = field(default_factory=list)
    literature_leads: list[dict[str, Any]] = field(default_factory=list)

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


# ---------------------------------------------------------------------------
# Lean Prop synthesizer
# ---------------------------------------------------------------------------

def _lean_condition_expr(cid: str, var: str = "X") -> str:
    if cid == "nonempty":
        return f"Nonempty {var}"
    if cid == "infinite":
        return f"Infinite {var}"
    if cid == "finite":
        return f"Finite {var}"
    if cid == "nontrivial":
        return f"Nontrivial {var}"
    raise ValueError(f"Unknown condition {cid!r} in a draft statement")


def synthesize_existence_prop(
    content: Content,
    lits: Sequence[tuple[str, bool]],
    conditions: Sequence[str] = (),
) -> str:
    """Synthesize ``∃ (X : Type) (_ : TopologicalSpace X), ...`` from canonical properties."""
    conjuncts: list[str] = [_lean_condition_expr(c, "X") for c in conditions]
    for pid, val in lits:
        expr = _lit(content, pid, val, "X")
        # Keep each compound property together, including when parsing it back.
        if any(tok in expr for tok in ("∀", "∃", "→", "∧", "∨")) and not (
            expr.startswith("(") and expr.endswith(")")
        ):
            expr = f"({expr})"
        conjuncts.append(expr)
    body = " ∧\n    ".join(conjuncts) if conjuncts else "True"
    return f"∃ (X : Type) (_ : TopologicalSpace X),\n    {body}"


def synthesize_implication_prop(
    content: Content,
    hypotheses: Sequence[tuple[str, bool]],
    conclusion: tuple[str, bool] | None,
    conditions: Sequence[str] = (),
) -> str:
    """Synthesize ``∀ (X : Type) [TopologicalSpace X], H1 → ... → C``."""
    hyps: list[str] = [_lean_condition_expr(c, "X") for c in conditions]
    for pid, val in hypotheses:
        hyps.append(_lit(content, pid, val, "X"))
    rhs = _lit(content, conclusion[0], conclusion[1], "X") if conclusion is not None else "False"
    if not hyps:
        return f"∀ (X : Type) [TopologicalSpace X],\n    {rhs}"
    chain = " →\n    ".join([*hyps, rhs])
    return f"∀ (X : Type) [TopologicalSpace X],\n    {chain}"


def synthesize_transfer_prop(
    content: Content,
    operator_id: str,
    premises: Sequence[tuple[str, str, bool]],
    conclusion: tuple[str, str, bool],
    assumed_conditions: Sequence[tuple[str, str]] = (),
) -> str:
    """Synthesize a Lean ``Prop`` for an operator transfer conjecture."""
    op = content.operators[operator_id]
    assert op.lean is not None
    if op.arity == 1:
        result_ty = "(" + op.lean.format(arg1="X") + ")"
        role_var = {"arg1": "X", "result": result_ty}
        header = "∀ (X : Type) [TopologicalSpace X],"
    elif op.arity == 2:
        result_ty = "(" + op.lean.format(arg1="X", arg2="Y") + ")"
        role_var = {"arg1": "X", "arg2": "Y", "result": result_ty}
        header = "∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],"
    else:
        raise ValueError(f"unsupported operator arity {op.arity} for {operator_id}")

    hyps: list[str] = []
    for role, cid in assumed_conditions:
        hyps.append(_lean_condition_expr(cid, role_var[role]))
    for role, pid, val in premises:
        hyps.append(_lit(content, pid, val, role_var[role]))
    cr, cp, cv = conclusion
    rhs = _lit(content, cp, cv, role_var[cr])
    chain = " →\n    ".join([*hyps, rhs]) if hyps else rhs
    return f"{header}\n    {chain}"


def _space_lean_type(sp: Any) -> str | None:
    lean = getattr(sp, "lean", None)
    if isinstance(lean, dict):
        t = lean.get("type")
        return str(t).strip() if t else None
    if isinstance(lean, str) and lean.strip():
        return lean.strip()
    return None


def _space_lean_module(sp: Any) -> str | None:
    lean = getattr(sp, "lean", None)
    if isinstance(lean, dict):
        m = lean.get("module")
        return str(m).strip() if m else None
    return None


def synthesize_space_property_prop(
    content: Content,
    space_id: str,
    prop_id: str,
) -> str | None:
    """Synthesize ``P SpaceType`` for a canonical space and property."""
    sp = content.spaces.get(space_id)
    if sp is None:
        return None
    sp_ty = _space_lean_type(sp)
    if not sp_ty:
        return None
    return _expr(content, prop_id, sp_ty)


def _compute_needed_imports(
    lean_prop: str,
    lean_dir: Path = LEAN_DIR,
    existing_imports: set[str] | None = None,
) -> list[str]:
    mods = needed_hand_written_modules(
        lean_prop, lean_dir=lean_dir, include_core_instances=False
    )
    if existing_imports is None:
        return mods
    return [m for m in mods if m not in existing_imports]


def _frontier_definitions(admissions: Path) -> Iterator[tuple[str, str]]:
    """Scan all statement modules, including questions from earlier batches."""
    for path in sorted(admissions.parent.glob("*.lean")):
        yield from _parse_frontier_lean_defs(path)


def _read_existing_imports(lean_file: Path, definitions_file: Path | None = None) -> set[str]:
    imp_re = re.compile(r"^(?:public\s+)?import\s+([A-Za-z0-9_.]+)", re.M)
    found: set[str] = set()
    for path in (lean_file, definitions_file):
        if path is not None and path.is_file():
            found.update(imp_re.findall(path.read_text(encoding="utf-8")))
    return found


# ---------------------------------------------------------------------------
# Deduplication against existing FrontierMined modules + catalogue.json
# ---------------------------------------------------------------------------

_DEF_LINE_RE = re.compile(r"^def\s+([A-Za-z_][A-Za-z0-9_']*)\s*:\s*Prop\s*:=(.*)$")
_FRONTIER_DEFS_CACHE: dict[tuple[str, int, int], tuple[tuple[str, str], ...]] = {}
_CATALOGUE_META_CACHE: dict[tuple[str, int, int], tuple[frozenset[str], frozenset[str], frozenset[str]]] = {}
_HEAD_PATTERN_CACHE: dict[str, re.Pattern[str]] = {}
_HEAD_TOKEN_RE = re.compile(r"[A-Za-z_][\w.']*")
_SHARPNESS_NOTE_RE = re.compile(r"Mined sharpness candidate from ([a-z0-9-]+)")


def _parse_frontier_lean_defs(lean_file: Path) -> list[tuple[str, str]]:
    """Extract ``(short_name, body_text)`` for every ``def ... : Prop :=`` in ``lean_file``."""
    sig = _stat_sig(lean_file)
    if sig is None or not lean_file.is_file():
        return []
    cached = _FRONTIER_DEFS_CACHE.get(sig)
    if cached is not None:
        return list(cached)
    lines = lean_file.read_text(encoding="utf-8").splitlines()
    out: list[tuple[str, str]] = []
    i = 0
    n = len(lines)
    match_def = _DEF_LINE_RE.match
    while i < n:
        line = lines[i]
        if not line.startswith("def "):
            i += 1
            continue
        m = match_def(line)
        if not m:
            i += 1
            continue
        name = m.group(1)
        body_lines = [m.group(2)]
        j = i + 1
        while j < n:
            s = lines[j]
            if (
                s.startswith("/--")
                or s.startswith("/-!")
                or s.startswith("def ")
                or s.startswith("end ")
                or s.startswith("theorem ")
                or s.startswith("abbrev ")
            ):
                break
            body_lines.append(s)
            j += 1
        out.append((name, "\n".join(body_lines).strip()))
        i = j
    if len(_FRONTIER_DEFS_CACHE) >= 128:
        _FRONTIER_DEFS_CACHE.clear()
    _FRONTIER_DEFS_CACHE[sig] = tuple(out)
    return out


_SPLIT_AND_RE = re.compile(r"[()\[\]{}∧]")
_SPLIT_ARR_RE = re.compile(r"[()\[\]{}→]")


def _split_top_level(text: str, sep: str, pat: re.Pattern[str]) -> list[str]:
    if "(" not in text and "[" not in text and "{" not in text:
        return [p.strip() for p in text.split(sep)] if text else []
    parts: list[str] = []
    depth = 0
    start = 0
    for m in pat.finditer(text):
        ch = m.group(0)
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            if depth > 0:
                depth -= 1
        elif depth == 0:
            parts.append(text[start:m.start()].strip())
            start = m.end()
    if start < len(text):
        parts.append(text[start:].strip())
    return parts


def _extract_query_from_lean_body(
    expressions: Mapping[str, str],
    body: str,
    prop_head_to_id: Mapping[str, str],
    atoms: dict[str, tuple[str, bool] | None] | None = None,
) -> tuple[tuple[str, bool], ...] | None:
    """Best-effort extraction of canonical counterexample-existence literals from a Lean Prop body.

    ``atoms`` remembers the literal of each atom between calls with the same ``expressions`` and
    ``prop_head_to_id`` (statements share most of their atoms)."""
    flat = " ".join(body.split())
    is_exists = flat.startswith("∃")
    is_forall = flat.startswith("∀")
    if not (is_exists or is_forall):
        return None

    # Strip outer quantifier binder header up to the first top-level comma
    comma_idx = flat.find(",")
    if comma_idx < 0:
        return None
    inner = flat[comma_idx + 1 :].strip()

    def _match_atom(atom: str) -> tuple[str, bool] | None:
        if atoms is None:
            return _match_new_atom(atom)
        if atom not in atoms:
            atoms[atom] = _match_new_atom(atom)
        return atoms[atom]

    def _match_new_atom(atom: str) -> tuple[str, bool] | None:
        s = atom.strip()
        neg = False
        while True:
            if s.startswith("(") and s.endswith(")"):
                s = s[1:-1].strip()
                continue
            if s.startswith("¬"):
                neg = not neg
                s = s[1:].strip()
                continue
            break
        # Prefer the complete expression, including parameters and cardinal bounds.
        if s in expressions:
            return (expressions[s], not neg)
        # Special-case expanded expressions in frontier statements.
        if "PairwiseDisjoint" in s and "IsOpen" in s and "Countable" in s:
            return ("countable-chain-condition", not neg)
        if "OrderTopology" in s and "LinearOrder" in s:
            return ("linearly-orderable", not neg)
        # Match property head identifier (possibly qualified) via O(1) token lookup
        # instead of scanning all ~300 property heads per unseen atom.
        toks = _HEAD_TOKEN_RE.findall(s)
        for tok in toks:
            pid = prop_head_to_id.get(tok)
            if pid is not None:
                return (pid, not neg)
            if "." in tok:
                # Qualified heads may match a suffix or prefix registered in prop_head_to_id
                parts = tok.split(".")
                for i in range(1, len(parts)):
                    pid = prop_head_to_id.get(".".join(parts[i:]))
                    if pid is not None:
                        return (pid, not neg)
        return None

    if is_exists:
        # Split on top-level `∧` (ignoring `∧` inside parentheses, e.g. expanded ccc).
        parts = _split_top_level(inner, "∧", _SPLIT_AND_RE)
        lits: list[tuple[str, bool]] = []
        for part in parts:
            m = _match_atom(part)
            if m is None:
                return None
            lits.append(m)
        return tuple(sorted(set(lits)))

    # ∀ X, H1 → H2 → ... → C  maps to counterexample query H1 ∧ H2 ∧ ... ∧ ¬C
    # Ignore arrows inside parentheses
    parts = _split_top_level(inner, "→", _SPLIT_ARR_RE)
    if len(parts) < 2:
        return None

    lits = []
    for h in parts[:-1]:
        m = _match_atom(h)
        if m is None:
            return None
        lits.append(m)
    cm = _match_atom(parts[-1])
    if cm is None:
        return None
    lits.append((cm[0], not cm[1]))
    return tuple(sorted(set(lits)))


_EXISTING_INDEX_CACHE: dict[Any, tuple[frozenset[str], frozenset[str], tuple[tuple[str, tuple[tuple[str, bool], ...]], ...], frozenset[tuple[str, str]], frozenset[str]]] = {}


def _stat_sig(path: Path) -> tuple[str, int, int] | None:
    try:
        st = path.stat()
    except OSError:
        return None
    return (str(path), st.st_mtime_ns, st.st_size)


class ExistingOpenProblemsIndex:
    """Index of existing open problems for syntactic and SAT-equivalence deduplication."""

    def __init__(
        self,
        content: Content,
        catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
        frontier_lean_path: Path = DEFAULT_FRONTIER_LEAN,
    ):
        self.content = content
        self.existing_short_names: set[str] = set()
        self.existing_full_names: set[str] = set()
        self.existing_queries: list[tuple[str, tuple[tuple[str, bool], ...]]] = []
        self.existing_space_props: set[tuple[str, str]] = set()
        self.existing_sharpness_keys: set[str] = set()

        # Check process-local stat-guarded cache for large real-repo scans.
        frontier_files = sorted(frontier_lean_path.parent.glob("*.lean")) if frontier_lean_path.parent.is_dir() else []
        supp_files = [frontier_lean_path.parent.parent / f"{module}.lean" for module in MINED_SUPPLEMENTS]
        cache_key = None
        if len(content.properties) >= 50 and len(frontier_files) >= 5:
            file_sigs = tuple(
                sig for p in (catalogue_path, *frontier_files, *supp_files)
                if (sig := _stat_sig(p)) is not None
            )
            prop_sig = tuple((pid, p.lean) for pid, p in content.properties.items() if p.lean)
            space_sig = tuple((sid, ty) for sid, sp in content.spaces.items() if (ty := _space_lean_type(sp)))
            cache_key = (file_sigs, prop_sig, space_sig)
            cached = _EXISTING_INDEX_CACHE.get(cache_key)
            if cached is not None:
                short_n, full_n, queries, sp_props, sharp = cached
                self.existing_short_names = set(short_n)
                self.existing_full_names = set(full_n)
                self.existing_queries = list(queries)
                self.existing_space_props = set(sp_props)
                self.existing_sharpness_keys = set(sharp)
                self._exact_query_set = {frozenset(q) for _, q in self.existing_queries}
                return

        # Build property Lean head -> canonical property id table
        prop_head_to_id: dict[str, str] = dict(_OPEN_PROBLEMS_LEAN_ALIASES)
        expressions: dict[str, str] = {}
        for pid, prop in content.properties.items():
            if not prop.lean:
                continue
            expression = " ".join(prop.lean.split())
            expressions[expression] = pid
            # A conjunction starting with SeparableSpace X, for example, must
            # never register its first conjunct as an alias for the whole.
            if match := re.fullmatch(r"([A-Z][\w.]*) X", expression):
                head = match[1]
                short_head = head.rsplit(".", 1)[-1]
                prop_head_to_id.setdefault(head, pid)
                prop_head_to_id.setdefault(short_head, pid)

        # Space Lean type -> space_id lookup, indexed by longest Lean identifier token so
        # non-query definitions only scan the ~1–3 candidate spaces whose anchor token appears.
        space_lean_to_id: dict[str, str] = {
            ty: sid
            for sid, sp in content.spaces.items()
            if (ty := _space_lean_type(sp))
        }
        space_by_token: dict[str, list[tuple[str, str]]] = {}
        space_no_token: list[tuple[str, str]] = []
        for sp_lean, sid in space_lean_to_id.items():
            toks = _HEAD_TOKEN_RE.findall(sp_lean)
            if toks:
                anc = max(toks, key=len)
                space_by_token.setdefault(anc, []).append((sp_lean, sid))
            else:
                space_no_token.append((sp_lean, sid))

        if catalogue_path.is_file():
            cat_sig = _stat_sig(catalogue_path)
            cat_hit = _CATALOGUE_META_CACHE.get(cat_sig) if cat_sig is not None else None
            if cat_hit is not None:
                c_full, c_short, c_sharp = cat_hit
                self.existing_full_names.update(c_full)
                self.existing_short_names.update(c_short)
                self.existing_sharpness_keys.update(c_sharp)
            else:
                c_full_s: set[str] = set()
                c_short_s: set[str] = set()
                c_sharp_s: set[str] = set()
                fast_dedup = read_catalogue_dedup_fast(catalogue_path)
                if fast_dedup is not None:
                    for ln, lm, notes in fast_dedup:
                        if ln:
                            c_full_s.add(ln)
                            if is_frontier_module(lm):
                                c_short_s.add(ln.rsplit(".", 1)[-1])
                        if "Mined sharpness candidate from " in notes:
                            m_sh = _SHARPNESS_NOTE_RE.search(notes)
                            if m_sh:
                                c_sharp_s.add(m_sh.group(1))
                else:
                    raw = read_catalogue_json(catalogue_path)  # (shared: only read here)
                    for p in raw.get("problems", ()):
                        ln = str(p.get("lean_name") or "")
                        if ln:
                            c_full_s.add(ln)
                            if is_frontier_module(p.get("lean_module") or ""):
                                c_short_s.add(ln.rsplit(".", 1)[-1])
                        notes = str(p.get("status_notes") or "")
                        if "Mined sharpness candidate from " in notes:
                            m_sh = _SHARPNESS_NOTE_RE.search(notes)
                            if m_sh:
                                c_sharp_s.add(m_sh.group(1))
                self.existing_full_names.update(c_full_s)
                self.existing_short_names.update(c_short_s)
                self.existing_sharpness_keys.update(c_sharp_s)
                if cat_sig is not None:
                    if len(_CATALOGUE_META_CACHE) >= 32:
                        _CATALOGUE_META_CACHE.clear()
                    _CATALOGUE_META_CACHE[cat_sig] = (frozenset(c_full_s), frozenset(c_short_s), frozenset(c_sharp_s))

        all_def_files = [*frontier_files, *supp_files]
        if _NATIVE_PARSE_FRONTIER_DEFS is not None and len(all_def_files) >= 2:
            to_read: list[tuple[str, tuple[str, int, int]]] = []
            for p in all_def_files:
                sig = _stat_sig(p)
                if sig is not None and sig not in _FRONTIER_DEFS_CACHE and p.is_file():
                    to_read.append((str(p), sig))
            if to_read:
                parsed_batch = _NATIVE_PARSE_FRONTIER_DEFS([path_s for path_s, _ in to_read])
                if len(_FRONTIER_DEFS_CACHE) + len(to_read) >= 128:
                    _FRONTIER_DEFS_CACHE.clear()
                for (_, sig), pairs in zip(to_read, parsed_batch):
                    _FRONTIER_DEFS_CACHE[sig] = tuple(pairs)
        definitions: list[tuple[str, str]] = []
        for path in all_def_files:
            definitions.extend(_parse_frontier_lean_defs(path))
        # Precompute a required substring anchor per property (longest non-`X` identifier/token in
        # its Lean expression) so we only render `_expr(content, pid, sp_lean)` for properties
        # whose anchor actually appears in `flat`, avoiding ~66k `_substitute_x` calls.
        prop_anchors: list[tuple[str, str]] = []
        for pid, prop in content.properties.items():
            if not prop.lean:
                continue
            tokens = [tok for tok in _HEAD_TOKEN_RE.findall(prop.lean) if tok != "X"]
            anchor = max(tokens, key=len) if tokens else ""
            prop_anchors.append((pid, anchor))
        rendered_expr_cache: dict[tuple[str, str], str] = {}
        atoms: dict[str, tuple[str, bool] | None] = {}
        head_items = list(prop_head_to_id.items())
        head_pat_cache = _HEAD_PATTERN_CACHE
        for short_name, body in definitions:
            self.existing_short_names.add(short_name)
            q = _extract_query_from_lean_body(expressions, body, prop_head_to_id, atoms)
            if q is not None:
                self.existing_queries.append((short_name, q))
            else:
                # Check if it's a single space-property statement `Prop SpaceType`
                flat = " ".join(body.split())
                head_pids: list[str] | None = None
                matching_prop_ids: list[str] | None = None
                cand_spaces: list[tuple[str, str]] = list(space_no_token)
                sbt_get = space_by_token.get
                for tok in set(_HEAD_TOKEN_RE.findall(flat)):
                    bucket = sbt_get(tok)
                    if bucket is not None:
                        cand_spaces.extend(bucket)
                for sp_lean, sid in cand_spaces:
                    if sp_lean in flat:
                        if matching_prop_ids is None:
                            matching_prop_ids = [pid for pid, anc in prop_anchors if not anc or anc in flat]
                        for pid in matching_prop_ids:
                            ck = (pid, sp_lean)
                            expected = rendered_expr_cache.get(ck)
                            if expected is None:
                                expected = rendered_expr_cache[ck] = " ".join(_expr(content, pid, sp_lean).split())
                            if expected == flat:
                                self.existing_space_props.add((sid, pid))
                        if head_pids is None:
                            head_pids = []
                            for head, pid in head_items:
                                if head in flat:
                                    pat = head_pat_cache.get(head)
                                    if pat is None:
                                        pat = head_pat_cache[head] = re.compile(
                                            rf"(?:^|[\s.(]){re.escape(head)}(?:\s|$|\))"
                                        )
                                    if pat.search(flat):
                                        head_pids.append(pid)
                        for pid in head_pids:
                            self.existing_space_props.add((sid, pid))

        self._exact_query_set: set[frozenset[tuple[str, bool]]] = {
            frozenset(q) for _, q in self.existing_queries
        }
        if cache_key is not None:
            if len(_EXISTING_INDEX_CACHE) >= 8:
                _EXISTING_INDEX_CACHE.clear()
            _EXISTING_INDEX_CACHE[cache_key] = (
                frozenset(self.existing_short_names),
                frozenset(self.existing_full_names),
                tuple(self.existing_queries),
                frozenset(self.existing_space_props),
                frozenset(self.existing_sharpness_keys),
            )

    def query_already_covered(
        self,
        query: Sequence[tuple[str, bool]],
        refutations: Refutations | None = None,
    ) -> str | None:
        """Return matching existing declaration name if ``query`` is identical or SAT-equivalent."""
        q_fs = frozenset(query)
        if q_fs in self._exact_query_set:
            for name, eq in self.existing_queries:
                if frozenset(eq) == q_fs:
                    return name
        if refutations is None:
            return None
        for name, eq in self.existing_queries:
            if _queries_sat_equivalent(refutations, query, eq):
                return name
        return None


def _queries_sat_equivalent(
    refutations: Refutations,
    q1: Sequence[tuple[str, bool]],
    q2: Sequence[tuple[str, bool]],
) -> bool:
    """Return True iff canonical SAT proves ``⋀ q1 ⇔ ⋀ q2``."""
    # Quick filter: if sizes differ wildly, still cheap to check only when every lit of q2
    # is forced by q1 and vice versa.
    for p, v in q2:
        if refutations.refute((*q1, (p, not v))) is None:
            return False
    for p, v in q1:
        if refutations.refute((*q2, (p, not v))) is None:
            return False
    return True


# ---------------------------------------------------------------------------
# Partial-profile near-miss detector
# ---------------------------------------------------------------------------

def _expr_satisfies_conditions(
    content: Content,
    expr_name: str,
    rmap: Mapping[str, bool],
    conditions: Sequence[str],
) -> bool:
    if not conditions:
        return True
    est = established_conditions(content, expr_name)
    for cid in conditions:
        if est.get(cid) == "lean":
            continue
        cond = content.conditions.get(cid)
        if cond is not None and any(rmap.get(p) is v for p, v in cond.implied_by):
            continue
        return False
    return True


def _fast_targeted_refutation(
    content: Content,
    profiles: Mapping[str, Mapping[str, bool]],
    query: Sequence[tuple[str, bool]],
    *,
    conditions: Sequence[str] = (),
    assume: Sequence[str] = (),
    max_per_side: int = 12,
) -> str | None:
    """Fast depth-1 targeted refutation check via unary operators and ``sum(a, b)``.

    Complements bounded :class:`ConstructionSearch` by directly probing unary operators
    (e.g. ``open-extension(cocountable-reals)``) and targeted disjoint sums
    (e.g. ``sum(cantor-set, real-line)``) built from spaces matching the rarest literals
    of ``query``.
    """
    if not query:
        return None
    assume_fs = frozenset(assume)
    # Count literal rarity across canonical profiles
    lit_spaces: dict[tuple[str, bool], list[str]] = {}
    for lit in query:
        p, v = lit
        lit_spaces[lit] = [sid for sid, prof in profiles.items() if prof.get(p) is v]

    rarest_lits = sorted(query, key=lambda l: len(lit_spaces[l]))
    # 1. Targeted unary probes: prioritize spaces matching all-but-one literal of query
    # (so e.g. `open-extension(cocountable-reals)` immediately supplies the missing `compact`),
    # falling back to spaces matching the rarest literals.
    unary_ops = [
        oid for oid, op in sorted(content.operators.items())
        if not op.stub and op.arity == 1
    ]
    drop_one_seeds: list[str] = []
    if len(query) >= 2:
        for drop_idx in range(len(query)):
            sub = [l for j, l in enumerate(query) if j != drop_idx]
            hits = [
                sid for sid, prof in profiles.items()
                if all(prof.get(p) is v for p, v in sub)
            ]
            hits.sort(key=lambda s: (len(s), s))
            for s in hits[:4]:
                if s not in drop_one_seeds:
                    drop_one_seeds.append(s)
    seed_unary = list(dict.fromkeys([*drop_one_seeds, *lit_spaces[rarest_lits[0]][:max_per_side]]))[: max_per_side * 2]
    for oid in unary_ops:
        for sid in seed_unary:
            expr_name = f"{oid}({sid})"
            try:
                ev = evaluate(content, (oid, (sid,)), axioms=assume_fs)
                rmap = _row_bool_map(ev, min_status="lean")
            except Exception:
                continue
            if all(rmap.get(p) is v for p, v in query) and _expr_satisfies_conditions(content, expr_name, rmap, conditions):
                return expr_name

    # 2. Targeted `sum(a, b)` probes when `sum` is active
    if "sum" in content.operators and not content.operators["sum"].stub:
        pos_lits = [l for l in query if l[1]]
        neg_lits = [l for l in query if not l[1]]
        if pos_lits and neg_lits:
            # Spaces matching ALL positive literals of query
            pos_cands = [
                sid for sid, prof in profiles.items()
                if all(prof.get(p) is True for p, _ in pos_lits)
            ]
            # Prefer diverse spaces (different subsets of neg_lits, shorter names first)
            pos_cands.sort(key=lambda s: (len(s), s))
            left_pool = pos_cands[:max_per_side]
            # Right pool: spaces matching positive literals and differing on negative literals
            right_pool = [
                sid for sid in pos_cands
                if any(profiles[sid].get(p) is False for p, _ in neg_lits)
            ][:max_per_side]
            if not right_pool:
                right_pool = left_pool
            for i, s1 in enumerate(left_pool):
                for s2 in right_pool:
                    if s1 == s2:
                        continue
                    expr_name = f"sum({s1}, {s2})"
                    try:
                        ev = evaluate(content, ("sum", (s1, s2)), axioms=assume_fs)
                        rmap = _row_bool_map(ev, min_status="lean")
                    except Exception:
                        continue
                    if all(rmap.get(p) is v for p, v in query) and _expr_satisfies_conditions(content, expr_name, rmap, conditions):
                        return expr_name
    return None


def find_partial_profile_suspects(
    content: Content,
    profiles: Mapping[str, Mapping[str, bool]],
    space_conds: Mapping[str, set[str]],
    query: Sequence[tuple[str, bool]],
    *,
    conditions: Sequence[str] = (),
    max_missing: int = 2,
    limit: int = 5,
) -> list[dict[str, Any]]:
    """Find canonical spaces matching all known literals of ``query`` with 1..``max_missing`` unknowns.

    These are high-value triage leads: filling the missing cell(s) on an already-formalized
    space can knock out a false-alarm candidate in seconds.
    """
    cond_set = set(conditions)
    suspects: list[tuple[int, int, str, list[str], list[str]]] = []
    for sid, prof in profiles.items():
        if cond_set and not (cond_set <= space_conds.get(sid, set())):
            continue
        missing: list[str] = []
        matched: list[str] = []
        conflict = False
        for p, v in query:
            actual = prof.get(p)
            if actual is (not v):
                conflict = True
                break
            if actual is v:
                matched.append(_fmt_lit(p, v))
            else:
                missing.append(_fmt_lit(p, v))
        if conflict or not (1 <= len(missing) <= max_missing):
            continue
        suspects.append((len(missing), len(sid), sid, missing, matched))

    suspects.sort(key=lambda t: (t[0], t[1], t[2]))
    return [
        {
            "space": sid,
            "space_name": content.spaces[sid].name,
            "missing": missing,
            "matched": matched,
        }
        for _, _, sid, missing, matched in suspects[:limit]
    ]


# ---------------------------------------------------------------------------
# Individual source miners
# ---------------------------------------------------------------------------

def _mine_from_problems(
    content: Content,
    existing: ExistingOpenProblemsIndex,
    existing_imports: set[str],
    lean_dir: Path,
) -> list[MinedCandidate]:
    out: list[MinedCandidate] = []
    for prob_id, prob in sorted(content.open_problems.items()):
        if prob.status != "open":
            continue
        for sp_id, prop_id in prob.cells:
            if (sp_id, prop_id) in existing.existing_space_props:
                continue
            sp = content.spaces.get(sp_id)
            prop = content.properties.get(prop_id)
            if sp is None or prop is None or not _space_lean_type(sp) or not prop.lean:
                continue
            lean_prop = synthesize_space_property_prop(content, sp_id, prop_id)
            if not lean_prop:
                continue
            lean_name = _camel_case(f"{sp_id}-{prop_id}")
            if lean_name in existing.existing_short_names:
                continue
            cid = _make_candidate_id("problems", f"{sp_id}:{prop_id}")
            src_id = prob.references[0].source if prob.references else "steen-seebach-2e"
            imports_needed = _compute_needed_imports(lean_prop, lean_dir, existing_imports)
            sp_mod = _space_lean_module(sp)
            if sp_mod and sp_mod not in existing_imports and sp_mod not in imports_needed:
                imports_needed.append(sp_mod)
            out.append(
                MinedCandidate(
                    candidate_id=cid,
                    source="problems",
                    kind="space_property",
                    title=f"Is {sp.name} {prop.name.lower()}?",
                    statement_prose=(
                        f"Does the {sp.name} have the property '{prop.name.lower()}' in ZFC? "
                        f"(From curated open problem `content/problems/{prob_id}.md`.)"
                    ),
                    logical_signature={"space": sp_id, "property": prop_id, "problem_id": prob_id},
                    lean_name_suggestion=lean_name,
                    lean_prop_draft=lean_prop,
                    lean_imports_needed=imports_needed,
                    suggested_domain="set-theoretic-topology",
                    suggested_source_id=src_id,
                    suggested_locator=f"content/problems/{prob_id}.md ({sp_id} / {prop_id})",
                    suggested_standing_assumptions=[sp.name],
                    provenance_detail={
                        "content_problem": prob_id,
                        "axioms": list(prob.axioms),
                        "origin": prob.origin,
                    },
                    conditional_note=(
                        f"Conditional/partial results recorded under: {', '.join(prob.axioms)}"
                        if prob.axioms
                        else ""
                    ),
                )
            )
    return out


def _minimal_unresolved_from_manifest(
    manifest_path: Path,
    *,
    max_size: int = 3,
) -> tuple[list[str], list[str], dict[int, list[tuple[int, list[tuple[str, bool]]]]]]:
    """Compute minimal ZFC-unresolved combinations up to ``max_size`` from a study manifest."""
    data = json.loads(manifest_path.read_text(encoding="utf-8"))
    props: list[str] = list(data["properties"])
    ambient: list[str] = list(data.get("ambient") or ())
    cands: list[str] = list(data["candidate_patterns"])
    raw_wits = data["witnesses"]
    wits: list[str] = [w["pattern"] if isinstance(w, dict) else w for w in raw_wits]
    n = len(props)

    cand_bits: dict[tuple[int, int], int] = {}
    wit_bits: dict[tuple[int, int], int] = {}
    for i in range(n):
        cb0 = cb1 = wb0 = wb1 = 0
        for idx, c in enumerate(cands):
            if c[i] == "1":
                cb1 |= 1 << idx
            else:
                cb0 |= 1 << idx
        for idx, w in enumerate(wits):
            if w[i] == "1":
                wb1 |= 1 << idx
            else:
                wb0 |= 1 << idx
        cand_bits[(i, 0)], cand_bits[(i, 1)] = cb0, cb1
        wit_bits[(i, 0)], wit_bits[(i, 1)] = wb0, wb1

    all_lits = [(i, v) for i in range(n) for v in (0, 1)]
    unres_sets: set[frozenset[tuple[int, int]]] = set()
    by_size: dict[int, list[tuple[int, list[tuple[str, bool]]]]] = {}

    full_c = (1 << len(cands)) - 1
    full_w = (1 << len(wits)) - 1
    for sz in range(1, max_size + 1):
        found: list[tuple[int, list[tuple[str, bool]]]] = []
        for comb in combinations(all_lits, sz):
            if len({i for i, _ in comb}) < sz:
                continue
            cm = full_c
            wm = full_w
            for lit in comb:
                cm &= cand_bits[lit]
                wm &= wit_bits[lit]
            if cm == 0 or wm != 0:
                continue
            if any(frozenset(sub) in unres_sets for sub in combinations(comb, sz - 1)):
                continue
            unres_sets.add(frozenset(comb))
            lits = [(props[i], bool(v)) for i, v in comb]
            found.append((cm.bit_count(), lits))
        found.sort(key=lambda t: (-t[0], t[1]))
        by_size[sz] = found
    return props, ambient, by_size


def _conditional_witness_axioms_for_study(
    content: Content,
    study_id: str,
) -> list[tuple[tuple[str, ...], dict[str, bool]]]:
    """Evaluate a study's ``conditional_recipes`` to detect conditional witnesses."""
    sl = content.slices.get(study_id)
    sparse = getattr(sl, "sparse", None) if sl is not None else None
    cond_recipes = getattr(sparse, "conditional_recipes", None) if sparse is not None else None
    if not cond_recipes:
        return []
    out: list[tuple[tuple[str, ...], dict[str, bool]]] = []
    for rec in cond_recipes:
        recipe = getattr(rec, "recipe", None)
        axioms = tuple(getattr(rec, "axioms", ()))
        if not recipe or not axioms:
            continue
        try:
            ev = evaluate(content, parse_expr(str(recipe)), axioms=frozenset(axioms))
            rmap = _row_bool_map(ev, min_status="lean")
            out.append((axioms, rmap))
        except Exception:
            continue
    return out


def _mine_from_frontiers(
    content: Content,
    existing: ExistingOpenProblemsIndex,
    refutations: Refutations,
    profiles: Mapping[str, Mapping[str, bool]],
    space_conds: Mapping[str, set[str]],
    pibase_rows: Mapping[str, Mapping[str, bool]] | None,
    existing_imports: set[str],
    lean_dir: Path,
    *,
    studies: Sequence[str] = (),
    frontier_size: int = 3,
    mature_only: bool = True,
    use_search: bool = True,
    assume: Sequence[str] = (),
    seen_queries: set[frozenset[tuple[str, bool]]],
) -> list[MinedCandidate]:
    cert_dir = content.root / "certificates"
    if not cert_dir.is_dir():
        return []

    target_studies = (
        list(studies)
        if studies
        else sorted(p.parent.name for p in cert_dir.glob("*/manifest.json"))
    )

    out: list[MinedCandidate] = []
    for sid in target_studies:
        manifest = cert_dir / sid / "manifest.json"
        if not manifest.is_file():
            continue
        _, ambient, by_size = _minimal_unresolved_from_manifest(manifest, max_size=frontier_size)
        if mature_only and not studies:
            # Skip early-WIP studies whose size-2 frontier is still huge (>20), keeping mature ones
            if len(by_size.get(1, ())) > 0 or len(by_size.get(2, ())) > 20:
                continue

        cond_wits = _conditional_witness_axioms_for_study(content, sid)
        ambient_lits = [(a, True) for a in ambient]
        study_name = content.slices[sid].name if sid in content.slices else sid

        for sz in range(1, frontier_size + 1):
            for idx, (cand_count, lits) in enumerate(by_size.get(sz, ()), 1):
                full_query = tuple(sorted(set(ambient_lits + lits)))
                q_fs = frozenset(full_query)
                if q_fs in seen_queries:
                    continue
                if existing.query_already_covered(full_query, refutations) is not None:
                    seen_queries.add(q_fs)
                    continue

                # Skip if already witnessed by a canonical space in content/ (even with a partial profile)
                if any(all(prof.get(p) is v for p, v in full_query) for prof in profiles.values()):
                    seen_queries.add(q_fs)
                    continue

                # Skip if witnessed by a depth-1 unary/sum construction
                if use_search and _fast_targeted_refutation(content, profiles, full_query, assume=assume) is not None:
                    seen_queries.add(q_fs)
                    continue

                # Skip if witnessed by a π-Base space
                if pibase_rows:
                    if any(all(row.get(p) is v for p, v in full_query) for row in pibase_rows.values()):
                        seen_queries.add(q_fs)
                        continue

                seen_queries.add(q_fs)

                # Check conditional witnesses
                cond_axioms: list[str] = []
                for ax_tuple, rmap in cond_wits:
                    if all(rmap.get(p) is v for p, v in full_query):
                        label = " ∧ ".join(ax_tuple)
                        if label not in cond_axioms:
                            cond_axioms.append(label)

                lits_phrase = ", ".join(
                    (content.properties[p].name.lower() if v else f"not {content.properties[p].name.lower()}")
                    for p, v in lits
                )
                ambient_phrase = (
                    " ".join(content.properties[a].name.lower() for a in ambient) + " "
                    if ambient
                    else ""
                )
                lean_prop = synthesize_existence_prop(content, full_query)
                name_bits = "And".join(
                    (_camel_case(p) if v else "Not" + _camel_case(p)) for p, v in lits
                )
                lean_name = f"{_camel_case(sid)}Frontier{sz}x{idx:02d}{name_bits}"[:96]
                cid = _make_candidate_id(
                    "frontier",
                    f"{sid}:" + ",".join(_fmt_lit(p, v) for p, v in full_query),
                )
                suspects = find_partial_profile_suspects(content, profiles, space_conds, full_query)
                out.append(
                    MinedCandidate(
                        candidate_id=cid,
                        source="frontier",
                        kind="existence",
                        title=f"{study_name} Frontier (size {sz}): {lits_phrase}",
                        statement_prose=(
                            f"Does there exist in ZFC a {ambient_phrase}topological space that is "
                            f"{lits_phrase}?"
                        ),
                        logical_signature={
                            "query": [[p, v] for p, v in full_query],
                            "study": sid,
                            "ambient": ambient,
                            "size": sz,
                        },
                        lean_name_suggestion=lean_name,
                        lean_prop_draft=lean_prop,
                        lean_imports_needed=_compute_needed_imports(lean_prop, lean_dir, existing_imports),
                        suggested_domain=STUDY_TO_DOMAIN.get(sid, "frontier-mined"),
                        suggested_source_id=STUDY_TO_SOURCE_ID.get(sid, "steen-seebach-2e"),
                        suggested_locator=f"{study_name} minimal ZFC-unresolved size-{sz} combination",
                        suggested_standing_assumptions=(
                            [f"{ambient_phrase.strip().capitalize()} topological space"]
                            if ambient
                            else ["Arbitrary topological space"]
                        ),
                        provenance_detail={
                            "study": sid,
                            "tuple_size": sz,
                            "unresolved_candidates_covered": cand_count,
                        },
                        conditional_note=(
                            f"Witnessed conditionally under: {', '.join(cond_axioms)}"
                            if cond_axioms
                            else ""
                        ),
                        partial_profile_suspects=suspects,
                    )
                )
    return out


def _mine_from_sharpness(
    content: Content,
    existing: ExistingOpenProblemsIndex,
    refutations: Refutations,
    profiles: Mapping[str, Mapping[str, bool]],
    space_conds: Mapping[str, set[str]],
    existing_imports: set[str],
    lean_dir: Path,
    *,
    use_search: bool = True,
    search_steps: int = 300,
    assume: Sequence[str] = (),
    seen_queries: set[frozenset[tuple[str, bool]]],
) -> tuple[list[MinedCandidate], int]:
    report = analyze_sharpness(
        content,
        use_search=use_search,
        use_sources=True,
        max_search_steps=search_steps,
        assume=assume,
    )
    out: list[MinedCandidate] = []
    for item in report["candidate_sharpenings"]:
        tid = item["theorem_id"]
        thm = content.theorems.get(tid)
        if thm is None:
            continue
        conds = [cid for _, cid in thm.conditions]
        # Reconstruct kept hypotheses & conclusion from theorem
        dropped_str = item["dropped_hypothesis"]
        dropped_lit = (dropped_str.lstrip("~"), not dropped_str.startswith("~"))
        kept = [h for h in thm.hypotheses if h != dropped_lit]
        concl = thm.conclusion

        # Counterexample query: kept ∧ ¬concl (note: sharpness checks kept ∧ ¬dropped ∧ ¬concl,
        # while the weakened theorem `kept => concl` is refuted by `kept ∧ ¬concl`).
        weak_query = list(kept)
        if concl is not None:
            weak_query.append((concl[0], not concl[1]))
        full_query = tuple(sorted(set(weak_query)))
        q_fs = frozenset(full_query)
        if q_fs in seen_queries:
            continue
        if not conds and existing.query_already_covered(full_query, refutations) is not None:
            seen_queries.add(q_fs)
            continue
        if use_search and _fast_targeted_refutation(content, profiles, full_query, conditions=conds, assume=assume) is not None:
            seen_queries.add(q_fs)
            continue
        seen_queries.add(q_fs)

        lean_prop = synthesize_implication_prop(content, kept, concl, conds)
        kept_phrase = ", ".join(
            (content.properties[p].name.lower() if v else f"not {content.properties[p].name.lower()}")
            for p, v in kept
        )
        concl_phrase = (
            (content.properties[concl[0]].name.lower() if concl[1] else f"not {content.properties[concl[0]].name.lower()}")
            if concl is not None
            else "impossible"
        )
        drop_phrase = content.properties[dropped_lit[0]].name.lower()
        lean_name = f"Sharpness{_camel_case(tid)}Drop{_camel_case(dropped_lit[0])}"[:96]
        cid = _make_candidate_id("sharpness", f"{tid}:drop:{dropped_str}")
        suspects = find_partial_profile_suspects(
            content, profiles, space_conds, full_query, conditions=conds
        )
        out.append(
            MinedCandidate(
                candidate_id=cid,
                source="sharpness",
                kind="implication",
                title=f"Does {kept_phrase} imply {concl_phrase} without {drop_phrase}?",
                statement_prose=(
                    f"Does every topological space that is {kept_phrase}"
                    + (f" ({', '.join(conds)})" if conds else "")
                    + f" satisfy {concl_phrase}, dropping the hypothesis '{drop_phrase}' from `{tid}`?"
                ),
                logical_signature={
                    "hypotheses": [[p, v] for p, v in kept],
                    "conclusion": [concl[0], concl[1]] if concl is not None else None,
                    "conditions": conds,
                    "query": [[p, v] for p, v in full_query],
                    "theorem_id": tid,
                    "dropped_hypothesis": dropped_str,
                },
                lean_name_suggestion=lean_name,
                lean_prop_draft=lean_prop,
                lean_imports_needed=_compute_needed_imports(lean_prop, lean_dir, existing_imports),
                suggested_domain="frontier-mined",
                suggested_source_id="steen-seebach-2e",
                suggested_locator=f"tools/sharpness.py candidate sharpening of {tid} (drop {dropped_str})",
                suggested_standing_assumptions=[f"Space satisfying {kept_phrase}"],
                provenance_detail={
                    "theorem_id": tid,
                    "dropped_hypothesis": dropped_str,
                    "original_statement": item["statement"],
                    "weakened_statement": item["weakened_statement"],
                },
                partial_profile_suspects=suspects,
            )
        )
    return out, int(report["counts"].get("redundant", 0))


def _mine_from_implications(
    content: Content,
    existing: ExistingOpenProblemsIndex,
    refutations: Refutations,
    profiles: Mapping[str, Mapping[str, bool]],
    space_conds: Mapping[str, set[str]],
    existing_imports: set[str],
    lean_dir: Path,
    *,
    studies: Sequence[str] = (),
    groups: Sequence[str] = (),
    use_search: bool = True,
    search_steps: int = 300,
    assume: Sequence[str] = (),
    seen_queries: set[frozenset[tuple[str, bool]]],
) -> list[MinedCandidate]:
    scopes: list[tuple[str, list[str], list[str]]] = []
    if studies:
        for sid in studies:
            if sid in content.slices:
                sl = content.slices[sid]
                scopes.append((f"study:{sid}", list(sl.properties), list(sl.ambient)))
    if groups:
        for gid in groups:
            scopes.append((f"group:{gid}", _select_property_group(content, gid), []))
    if not scopes:
        # Default: well-defined non-study property groups
        for gid in ("further-compactness", "extreme-connectedness", "further-separation", "further-countability"):
            try:
                scopes.append((f"group:{gid}", _select_property_group(content, gid), []))
            except ValueError:
                continue

    out: list[MinedCandidate] = []
    for scope_label, props, ambient in scopes:
        res = mine_implication_conjectures(
            content,
            properties=props,
            ambient=ambient,
            assume=assume,
            max_premises=2,
            min_support=3,
            try_refute=use_search,
            refute_steps=search_steps,
            use_sources=True,
            limit=40,
        )
        for item in res["candidates"]:
            hyps = [(p, bool(v)) for p, v in item["hypotheses"]]
            cp, cv = item["conclusion"][0], bool(item["conclusion"][1])
            full_query = tuple(sorted(set([*hyps, (cp, not cv)])))
            q_fs = frozenset(full_query)
            if q_fs in seen_queries:
                continue
            if existing.query_already_covered(full_query, refutations) is not None:
                seen_queries.add(q_fs)
                continue
            if use_search and _fast_targeted_refutation(content, profiles, full_query, assume=assume) is not None:
                seen_queries.add(q_fs)
                continue
            seen_queries.add(q_fs)

            lean_prop = synthesize_implication_prop(content, hyps, (cp, cv))
            hyp_phrase = ", ".join(
                (content.properties[p].name.lower() if v else f"not {content.properties[p].name.lower()}")
                for p, v in hyps
            )
            concl_phrase = (
                content.properties[cp].name.lower() if cv else f"not {content.properties[cp].name.lower()}"
            )
            lean_name = (
                "Conjecture"
                + "And".join(_camel_case(p) if v else "Not" + _camel_case(p) for p, v in hyps)
                + "Implies"
                + (_camel_case(cp) if cv else "Not" + _camel_case(cp))
            )[:96]
            cid = _make_candidate_id("implications", item["statement"])
            suspects = find_partial_profile_suspects(content, profiles, space_conds, full_query)
            out.append(
                MinedCandidate(
                    candidate_id=cid,
                    source="implications",
                    kind="implication",
                    title=f"Does {hyp_phrase} imply {concl_phrase}?",
                    statement_prose=f"Does every topological space that is {hyp_phrase} satisfy {concl_phrase}?",
                    logical_signature={
                        "hypotheses": item["hypotheses"],
                        "conclusion": item["conclusion"],
                        "query": [[p, v] for p, v in full_query],
                        "scope": scope_label,
                    },
                    lean_name_suggestion=lean_name,
                    lean_prop_draft=lean_prop,
                    lean_imports_needed=_compute_needed_imports(lean_prop, lean_dir, existing_imports),
                    suggested_domain="frontier-mined",
                    suggested_source_id="steen-seebach-2e",
                    suggested_locator=f"tools/mine_conjectures.py implications ({scope_label})",
                    suggested_standing_assumptions=[f"Space satisfying {hyp_phrase}"],
                    provenance_detail={
                        "scope": scope_label,
                        "statement": item["statement"],
                        "support_count": item["support_count"],
                        "unknown_cell_unlocks": item["unknown_cell_unlocks"],
                    },
                    partial_profile_suspects=suspects,
                )
            )
    return out


def _mine_from_transfers(
    content: Content,
    existing: ExistingOpenProblemsIndex,
    existing_imports: set[str],
    lean_dir: Path,
    *,
    operators: Sequence[str] = (),
    include_secondary: bool = False,
    assume: Sequence[str] = (),
) -> list[MinedCandidate]:
    res = mine_transfer_conjectures(
        content,
        operators=operators,
        assume=assume,
        min_support=3,
        same_property_only=True,
        include_secondary=include_secondary,
        limit_per_operator=10,
    )
    out: list[MinedCandidate] = []
    # Filter trivial cardinality ceiling noise unless explicitly requested
    noisy_props = {"cardinality-at-most-2-to-c", "cardinality-c", "cardinality-less-than-c"}
    for oid, block in res["by_operator"].items():
        op = content.operators[oid]
        if not op.lean:
            continue
        for item in block.get("conjectures", ()):
            prems = [(r, p, bool(v)) for r, p, v in item["premises"]]
            cr, cp, cv = item["conclusion"][0], item["conclusion"][1], bool(item["conclusion"][2])
            conds = [(r, c) for r, c in item.get("assumed_conditions", ())]
            if cp in noisy_props:
                continue
            lean_prop = synthesize_transfer_prop(content, oid, prems, (cr, cp, cv), conds)
            lean_name = f"Transfer{_camel_case(oid)}{_camel_case(item['direction'])}{_camel_case(cp)}"[:96]
            if lean_name in existing.existing_short_names:
                continue
            cid = _make_candidate_id("transfers", item["statement"])
            out.append(
                MinedCandidate(
                    candidate_id=cid,
                    source="transfers",
                    kind="transfer",
                    title=f"Operator transfer ({op.name}): {item['statement']}",
                    statement_prose=(
                        f"Does the {op.name.lower()} operator satisfy the transfer rule "
                        f"`{item['statement']}`?"
                    ),
                    logical_signature={
                        "operator": oid,
                        "direction": item["direction"],
                        "premises": item["premises"],
                        "conclusion": item["conclusion"],
                        "assumed_conditions": item.get("assumed_conditions", []),
                    },
                    lean_name_suggestion=lean_name,
                    lean_prop_draft=lean_prop,
                    lean_imports_needed=_compute_needed_imports(lean_prop, lean_dir, existing_imports),
                    suggested_domain="frontier-mined",
                    suggested_source_id="steen-seebach-2e",
                    suggested_locator=f"tools/mine_conjectures.py transfers ({oid})",
                    suggested_standing_assumptions=[f"{op.name} construction"],
                    provenance_detail={
                        "operator": oid,
                        "direction": item["direction"],
                        "support_count": item["support_count"],
                        "support_spaces": item["support_spaces"],
                        "unlocks_recorded_count": item["unlocks_recorded_count"],
                    },
                )
            )
    return out


# ---------------------------------------------------------------------------
# Unified batch miner
# ---------------------------------------------------------------------------

def mine_candidate_batch(
    content: Content,
    *,
    sources: Sequence[str] = VALID_SOURCES,
    studies: Sequence[str] = (),
    groups: Sequence[str] = (),
    operators: Sequence[str] = (),
    frontier_size: int = 3,
    mature_only: bool = True,
    use_search: bool = True,
    search_steps: int = 300,
    include_secondary_transfers: bool = False,
    with_cross_join: bool = False,
    assume: Sequence[str] = (),
    limit_per_source: int = 15,
    limit: int = 40,
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    frontier_lean_path: Path = DEFAULT_FRONTIER_LEAN,
    lean_dir: Path = LEAN_DIR,
) -> dict[str, Any]:
    """Produce a pre-filtered, deduplicated candidate batch ready for agent triage."""
    unknown_src = [s for s in sources if s not in VALID_SOURCES]
    if unknown_src:
        raise ValueError(f"unknown mining source(s): {', '.join(unknown_src)}")

    profiles = all_space_profiles(content, min_status="lean", assume=assume)
    min_rank = STATUS_RANK["lean"]
    space_conds = {
        sid: {
            cid
            for cid, st in established_conditions(content, sid).items()
            if st in STATUS_RANK and STATUS_RANK[st] >= min_rank
        }
        for sid in profiles
    }
    pibase_rows = _load_pibase_space_rows(content)
    refutations = Refutations(content, assume)
    existing = ExistingOpenProblemsIndex(content, catalogue_path, frontier_lean_path)
    existing_imports = _read_existing_imports(frontier_lean_path, DEFAULT_DEFINITIONS_LEAN)

    seen_queries: set[frozenset[tuple[str, bool]]] = set()
    by_source: dict[str, list[MinedCandidate]] = {}
    redundant_hypotheses_notice = 0

    try:
        if "problems" in sources:
            by_source["problems"] = _mine_from_problems(
                content, existing, existing_imports, lean_dir
            )
        if "frontier" in sources:
            by_source["frontier"] = _mine_from_frontiers(
                content,
                existing,
                refutations,
                profiles,
                space_conds,
                pibase_rows,
                existing_imports,
                lean_dir,
                studies=studies,
                frontier_size=frontier_size,
                mature_only=mature_only,
                use_search=use_search,
                assume=assume,
                seen_queries=seen_queries,
            )
        if "sharpness" in sources:
            sharp_cands, redundant_hypotheses_notice = _mine_from_sharpness(
                content,
                existing,
                refutations,
                profiles,
                space_conds,
                existing_imports,
                lean_dir,
                use_search=use_search,
                search_steps=search_steps,
                assume=assume,
                seen_queries=seen_queries,
            )
            # Prefer candidates with fewer partial-profile suspects (less likely trivial false alarms)
            sharp_cands.sort(
                key=lambda c: (
                    len(c.partial_profile_suspects) > 0,
                    len(c.logical_signature.get("query", ())),
                    c.title,
                )
            )
            by_source["sharpness"] = sharp_cands
        if "implications" in sources:
            by_source["implications"] = _mine_from_implications(
                content,
                existing,
                refutations,
                profiles,
                space_conds,
                existing_imports,
                lean_dir,
                studies=studies,
                groups=groups,
                use_search=use_search,
                search_steps=search_steps,
                assume=assume,
                seen_queries=seen_queries,
            )
        if "transfers" in sources:
            by_source["transfers"] = _mine_from_transfers(
                content,
                existing,
                existing_imports,
                lean_dir,
                operators=operators,
                include_secondary=include_secondary_transfers,
                assume=assume,
            )
    finally:
        refutations.close()

    # Select up to limit_per_source from each source in priority order, capped by total limit
    selected: list[MinedCandidate] = []
    totals_by_source = {k: len(v) for k, v in by_source.items()}
    for src in VALID_SOURCES:
        if src not in by_source:
            continue
        for cand in by_source[src][:limit_per_source]:
            selected.append(cand)
            if len(selected) >= limit:
                break
        if len(selected) >= limit:
            break

    # Optional cross-join literature leads for the selected batch
    if with_cross_join:
        for cand in selected:
            q_raw = cand.logical_signature.get("query")
            if not q_raw:
                continue
            q = [(p, bool(v)) for p, v in q_raw]
            try:
                cj = cross_join_target(content, q, lean_index=None)
                cand.literature_leads = list(cj.get("literature_matches", ()))[:3]
            except Exception:
                continue

    return {
        "format": "topology-by-example.open-problem-candidates.v1",
        "generated": date.today().isoformat(),
        "sources_requested": list(sources),
        "totals_by_source": totals_by_source,
        "selected_count": len(selected),
        "redundant_hypotheses_notice": redundant_hypotheses_notice,
        "candidates": [c.to_dict() for c in selected],
    }


def format_triage_prompt(batch: Mapping[str, Any]) -> str:
    """Render a self-contained LLM triage prompt for a mined candidate batch."""
    cands = batch.get("candidates", ())
    lines = [
        "# Open-Problem Candidate Triage Batch",
        "",
        f"You are triaging **{len(cands)}** candidate open problems mined from *Topology by Example*.",
        "",
        "## Your two goals",
        "",
        "1. **Knock out the easy ones into our main body of theory (`content/` + `lean/`):**",
        "   - First check `partial_profile_suspects` — if an existing space in `content/spaces/` already",
        "     refutes the candidate once a missing property cell is proved in Lean, add that value cell",
        "     (or add a counterexample space / Lean theorem to `content/`).",
        "   - Once absorbed into `content/`, the miner will automatically stop emitting it — no separate",
        "     rejection ledger is needed.",
        "   - Mark these with `\"decision\": \"knocked_out\"` and explain the resolution.",
        "2. **Estimate tier & metadata for the genuinely hard survivors (`\"decision\": \"admit\"`):**",
        "   - Verify that the Lean 4 `Prop` statement is faithful, nontrivial, and not already solved",
        "     by a routine textbook argument or duplicate of an existing problem in `catalogue.json`.",
        "   - Assess importance by the consequences of a solution.",
        *(f"     - **{tier}** — {desc}" for tier, desc in TIER_DESCRIPTIONS.items()),
        "   - Estimate mathematical difficulty independently. Give evidence in `difficulty_reason`",
        "     or `status_notes`. Omit the estimate when evidence is insufficient.",
        *(f"     - **{level}** — {desc}" for level, desc in DIFFICULTY_DESCRIPTIONS.items()),
        "   - Choose `logical_type`: `\"Type A (ZFC)\"`, `\"Type B (Conditional)\"`, or `\"Type C (Consistency)\"`.",
        f"   - Choose `domain` from: `{', '.join(sorted(DOMAIN_LABELS))}`.",
        "   - Choose `provenance`: `\"frontier-mined\"` or `\"literature-and-frontier\"`.",
        "",
        "## Output format for `tools/expand_open_problems.py admit`",
        "",
        "Return a JSON object `{ \"decisions\": [ ... ] }` where each `\"admit\"` item has:",
        "`candidate_id`, `decision`, `tier`, `logical_type`, `domain`,",
        "`provenance`, `title`, `statement_prose`, `standing_assumptions`, `origin_authors`,",
        "`source_id`, `locator`, `axioms_or_forcing_note`, `status_notes`, `lean_name`, `lean_prop`,",
        "and optional `difficulty`, `difficulty_reason`, `literature_search` and `extra_imports`.",
        "For a question asking only for a model, include `model_question` with value",
        "`consistent` or `consistent_not` and state the underlying proposition in `lean_prop`.",
        "",
        "## Candidates",
        "",
    ]
    for i, c in enumerate(cands, 1):
        lines.append(f"### {i}. `{c['candidate_id']}` [{c['source']} / {c['kind']}] — {c['title']}")
        lines.append(f"- **Statement:** {c['statement_prose']}")
        if c.get("conditional_note"):
            lines.append(f"- **Conditional note:** {c['conditional_note']}")
        if c.get("partial_profile_suspects"):
            susp_s = "; ".join(
                f"`{s['space']}` (missing: {', '.join(s['missing'])})"
                for s in c["partial_profile_suspects"][:4]
            )
            lines.append(f"- **Partial-profile suspects (check these first!):** {susp_s}")
        if c.get("literature_leads"):
            leads_s = "; ".join(
                f"{m.get('source', '?')} {m.get('label', '')}: {m.get('title', '')}"
                for m in c["literature_leads"][:3]
            )
            lines.append(f"- **Literature leads:** {leads_s}")
        lines.append(f"- **Suggested Lean name:** `{c['lean_name_suggestion']}`")
        lines.append("```lean")
        lines.append(f"def {c['lean_name_suggestion']} : Prop :=")
        for ln in str(c["lean_prop_draft"]).splitlines():
            lines.append(f"  {ln}")
        lines.append("```")
        lines.append("")
    return "\n".join(lines).rstrip() + "\n"


# ---------------------------------------------------------------------------
# Admission into FrontierMined/Admissions.lean + catalogue.json
# ---------------------------------------------------------------------------

def _recompute_catalogue_summary(problems: Sequence[Mapping[str, Any]]) -> dict[str, Any]:
    by_tier = Counter(p["tier"] for p in problems)
    by_type = Counter(p["logical_type"] for p in problems)
    by_prov = Counter(p["provenance"] for p in problems)
    by_wave = Counter(p["wave"] for p in problems)
    by_domain_counts = Counter(p["domain"] for p in problems)
    by_module: dict[str, dict[str, Any]] = {}
    for p in problems:
        mod = p["lean_module"]
        short_mod = mod.rsplit(".", 1)[-1]
        if short_mod not in by_module:
            by_module[short_mod] = {"wave": p["wave"], "lean_module": mod, "count": 0}
        by_module[short_mod]["count"] += 1
    return {
        "by_tier": {t: by_tier.get(t, 0) for t in ("S", "A", "B", "C")},
        "by_logical_type": dict(by_type),
        "by_provenance": dict(by_prov),
        "by_wave": dict(by_wave),
        "by_domain": {
            dom: {"label": DOMAIN_LABELS.get(dom, dom), "count": cnt}
            for dom, cnt in by_domain_counts.items()
        },
        "by_module": by_module,
    }


def _validate_admit_item(
    item: Mapping[str, Any],
    existing_short_names: set[str],
    existing_full_names: set[str],
) -> list[str]:
    errors: list[str] = []
    cid = str(item.get("candidate_id") or item.get("lean_name") or "<unknown>")
    for req in (
        "title",
        "statement_prose",
        "tier",
        "logical_type",
        "domain",
        "provenance",
        "lean_name",
        "lean_prop",
    ):
        if item.get(req) in (None, ""):
            errors.append(f"{cid}: missing required field '{req}'")
    try:
        validate_difficulty(item)
    except ValueError as exc:
        errors.append(f"{cid}: {exc}")
    tier = str(item.get("tier") or "")
    if tier not in TIER_ORDER:
        errors.append(f"{cid}: invalid tier {tier!r}")
    else:
        score = item.get("importance_score", TIER_SCORE_BANDS[tier][0])
        if not isinstance(score, int):
            errors.append(f"{cid}: importance_score must be an integer, got {score!r}")
        else:
            lo, hi = TIER_SCORE_BANDS[tier]
            if not (lo <= score <= hi):
                errors.append(f"{cid}: importance_score {score} outside tier {tier} band [{lo}, {hi}]")
    lt = str(item.get("logical_type") or "")
    if lt not in TYPE_SLUGS:
        errors.append(f"{cid}: invalid logical_type {lt!r}")
    if "model_question" in item and item["model_question"] not in HALF_SIDES:
        errors.append(f"{cid}: model_question must be consistent or consistent_not")
    dom = str(item.get("domain") or "")
    if dom not in DOMAIN_LABELS:
        errors.append(f"{cid}: invalid domain {dom!r}")
    prov = str(item.get("provenance") or "")
    if prov not in PROVENANCE_LABELS:
        errors.append(f"{cid}: invalid provenance {prov!r}")
    ln = str(item.get("lean_name") or "")
    if not _LEAN_IDENT_RE.match(ln):
        errors.append(f"{cid}: invalid lean_name {ln!r} (expected UpperCamelCase identifier)")
    if ln in existing_short_names or f"{FRONTIER_NAMESPACE}.{ln}" in existing_full_names:
        errors.append(f"{cid}: lean_name '{ln}' already exists in FrontierMined / catalogue")
    return errors


def _format_lean_def_block(item: Mapping[str, Any]) -> str:
    title = str(item["title"]).strip()
    source_id = str(item.get("source_id") or "steen-seebach-2e").strip()
    locator = str(item.get("locator") or "Automated frontier mining").strip()
    logical_type = str(item["logical_type"]).strip()
    prose = str(item["statement_prose"]).strip()
    lean_name = str(item["lean_name"]).strip()
    lean_prop = str(item["lean_prop"]).strip()
    doc_text = f"{title} [{source_id}, {locator}; {logical_type}]. {prose}"
    # Avoid accidental Lean comment terminators in docstrings
    doc_text = doc_text.replace("-/", "- /").replace("/-", "/ -")
    wrapped = textwrap.wrap(
        f"/-- {doc_text} -/",
        width=98,
        break_long_words=False,
        break_on_hyphens=False,
    )
    doc_block = "\n".join(wrapped)
    wrapped_prop_lines: list[str] = []
    for ln in lean_prop.splitlines():
        if not ln.strip():
            wrapped_prop_lines.append("")
            continue
        indented = f"  {ln}"
        if len(indented) <= 98:
            wrapped_prop_lines.append(indented)
        else:
            lead = len(indented) - len(indented.lstrip(" "))
            wrapped_prop_lines.extend(
                textwrap.wrap(
                    indented.strip(),
                    width=98,
                    initial_indent=" " * lead,
                    subsequent_indent=" " * (lead + 2),
                    break_long_words=False,
                    break_on_hyphens=False,
                )
            )
    indented_prop = "\n".join(wrapped_prop_lines)
    return f"{doc_block}\ndef {lean_name} : Prop :=\n{indented_prop}\n"


def admit_triaged_batch(
    decisions_payload: Any,
    *,
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    frontier_lean_path: Path = DEFAULT_FRONTIER_LEAN,
    definitions_lean_path: Path = DEFAULT_DEFINITIONS_LEAN,
    lean_dir: Path = LEAN_DIR,
    dry_run: bool = False,
) -> dict[str, Any]:
    """Append reviewed declarations once. Existing definitions are owned by their authors."""
    if isinstance(decisions_payload, dict):
        raw_items = decisions_payload.get("decisions") or decisions_payload.get("candidates") or []
    elif isinstance(decisions_payload, list):
        raw_items = decisions_payload
    else:
        raise ValueError("triaged payload must be a JSON list or an object with 'decisions'")

    decision_counts = Counter(str(x.get("decision") or "unknown") for x in raw_items)
    admit_items = [x for x in raw_items if x.get("decision") == "admit"]
    if not admit_items:
        return {
            "admitted_count": 0,
            "decision_counts": dict(decision_counts),
            "admitted": [],
            "dry_run": dry_run,
        }

    cat_data = json.loads(catalogue_path.read_text(encoding="utf-8"))
    problems: list[dict[str, Any]] = list(cat_data.get("problems") or ())
    existing_ids = {str(p.get("id") or "") for p in problems}
    existing_full_names = {str(p.get("lean_name") or "") for p in problems}
    existing_short_names = {name for name, _ in _frontier_definitions(frontier_lean_path)}
    existing_imports = _read_existing_imports(frontier_lean_path, definitions_lean_path)

    all_errors: list[str] = []
    batch_names: set[str] = set()
    for item in admit_items:
        all_errors.extend(_validate_admit_item(item, existing_short_names, existing_full_names))
        ln = str(item.get("lean_name") or "")
        if ln in batch_names:
            all_errors.append(f"duplicate lean_name '{ln}' within batch")
        batch_names.add(ln)
        follow_up_to = str(item.get("follow_up_to") or "").strip()
        if follow_up_to and follow_up_to not in existing_ids:
            all_errors.append(
                f"{item.get('candidate_id') or ln}: follow_up_to {follow_up_to!r} not found in catalogue"
            )
    if all_errors:
        raise ValueError("Invalid triage admission batch:\n  - " + "\n  - ".join(all_errors))

    # Determine next sequential TBE-OP-XXXX id and rank
    max_num = max(
        (int(m.group(1)) for p in problems if (m := re.search(r"(\d+)$", str(p.get("id", ""))))),
        default=0,
    )
    next_rank = max((int(p.get("rank") or 0) for p in problems), default=len(problems))

    lean_text = frontier_lean_path.read_text(encoding="utf-8")
    end_marker = f"end {FRONTIER_NAMESPACE}"
    if end_marker not in lean_text:
        raise ValueError(f"Could not locate '{end_marker}' in {frontier_lean_path}")

    # Collect any missing public imports needed by the new Lean Prop bodies
    new_imports: list[str] = []
    for item in admit_items:
        needed = _compute_needed_imports(str(item["lean_prop"]), lean_dir, existing_imports)
        for extra in item.get("extra_imports") or ():
            if extra not in existing_imports and extra not in needed:
                needed.append(str(extra))
        for mod in needed:
            if mod not in existing_imports and mod not in new_imports:
                new_imports.append(mod)

    updated_lean = lean_text
    if new_imports:
        # Insert after the last `public import` line
        import_matches = list(re.finditer(r"^(?:public\s+)?import\s+\S+.*$", updated_lean, re.M))
        insert_block = "\n".join(f"public import {m}" for m in new_imports)
        if import_matches:
            pos = import_matches[-1].end()
            updated_lean = updated_lean[:pos] + "\n" + insert_block + updated_lean[pos:]
        else:
            updated_lean = insert_block + "\n" + updated_lean

    # Append def blocks right before `end TopologyByExample.OpenProblems.FrontierMined`
    end_idx = updated_lean.rindex(end_marker)
    prefix = updated_lean[:end_idx]
    if not prefix.endswith("\n\n"):
        prefix += "\n"
    suffix = updated_lean[end_idx:]

    admitted_summary: list[dict[str, Any]] = []
    new_cat_entries: list[dict[str, Any]] = []
    for item in admit_items:
        max_num += 1
        next_rank += 1
        prob_id = f"TBE-OP-{max_num:04d}"
        block = _format_lean_def_block(item)
        # Compute 1-based line number of the `def <lean_name>` line
        def_offset = next(
            idx for idx, ln in enumerate(block.splitlines()) if ln.startswith(f"def {item['lean_name']} ")
        )
        lean_line = prefix.count("\n") + 1 + def_offset
        prefix += block + "\n"

        dom = str(item["domain"])
        entry: dict[str, Any] = {
            "lean_name": f"{FRONTIER_NAMESPACE}.{item['lean_name']}",
            "lean_module": ADMISSIONS_MODULE,
            "lean_file": FRONTIER_REL_PATH,
            "lean_line": lean_line,
            "wave": "Core",
            "title": str(item["title"]).strip(),
            "domain": dom,
            "domain_label": DOMAIN_LABELS[dom],
            "provenance": str(item["provenance"]),
            "logical_type": str(item["logical_type"]),
            "importance_score": item.get("importance_score", TIER_SCORE_BANDS[item["tier"]][0]),
            "tier": str(item["tier"]),
            "statement_prose": str(item["statement_prose"]).strip(),
            "standing_assumptions": list(item.get("standing_assumptions") or ["Arbitrary topological space"]),
            "origin_authors": list(item.get("origin_authors") or ["Topology by Example Frontier"]),
            "source_id": str(item.get("source_id") or "steen-seebach-2e"),
            "locator": str(item.get("locator") or "Automated frontier mining"),
            "axioms_or_forcing_note": str(item.get("axioms_or_forcing_note") or ""),
            "status_notes": str(item.get("status_notes") or ""),
            "rank": next_rank,
            "id": prob_id,
        }
        for field in ("difficulty", "difficulty_reason", "literature_search", "model_question"):
            if field in item:
                entry[field] = item[field]
        follow_up_to = str(item.get("follow_up_to") or "").strip()
        if follow_up_to:
            entry["follow_up_to"] = follow_up_to
        new_cat_entries.append(entry)
        admitted_summary.append(
            {
                "id": prob_id,
                "tier": entry["tier"],
                "importance_score": entry["importance_score"],
                "lean_name": entry["lean_name"],
                "lean_line": lean_line,
                "title": entry["title"],
            }
        )

    final_lean = prefix + suffix
    all_problems = problems + new_cat_entries
    # Only declarations in the admission file move when its imports change.
    if new_imports:
        line_of_def: dict[str, int] = {}
        for idx, ln in enumerate(final_lean.splitlines(), 1):
            m = re.match(r"^def\s+([A-Za-z_][A-Za-z0-9_']*)\s*:\s*Prop\b", ln)
            if m:
                line_of_def[m.group(1)] = idx
        for p in all_problems:
            if p.get("lean_module") == ADMISSIONS_MODULE:
                sn = str(p.get("lean_name") or "").rsplit(".", 1)[-1]
                if sn in line_of_def:
                    p["lean_line"] = line_of_def[sn]
    cat_data["problems"] = all_problems
    cat_data["total_problems"] = len(all_problems)
    cat_data["total_modules"] = len({p["lean_module"] for p in all_problems})
    cat_data["generated"] = date.today().isoformat()
    cat_data["summary"] = _recompute_catalogue_summary(all_problems)

    if not dry_run:
        frontier_lean_path.write_text(final_lean, encoding="utf-8")
        catalogue_path.write_text(
            json.dumps(cat_data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
        )

    return {
        "admitted_count": len(admitted_summary),
        "decision_counts": dict(decision_counts),
        "new_imports": new_imports,
        "new_total_problems": len(all_problems),
        "admitted": admitted_summary,
        "dry_run": dry_run,
    }


# ---------------------------------------------------------------------------
# Monograph open-row coverage miner (minimal unrealised assignments + partial matches)
# ---------------------------------------------------------------------------

def _find_row_min_muas_exact(
    row: str,
    wit_bits: Mapping[tuple[int, int], int],
    n_props: int,
    n_wits: int,
    *,
    cap: int = 30,
) -> tuple[int, list[tuple[tuple[int, int], ...]]]:
    """Return ``(min_size, muas)`` for all minimal-size unrealised assignments of ``row`` (up to ``cap``)."""
    row_lits = [(i, 1 if row[i] == "1" else 0) for i in range(n_props)]
    masks = [wit_bits[lit] for lit in row_lits]
    full = (1 << n_wits) - 1
    for limit in range(1, n_props + 1):
        found: list[tuple[tuple[int, int], ...]] = []
        seen: set[tuple[tuple[int, int], ...]] = set()

        def _hs(cur_mask: int, allowed: list[int], chosen: list[int]) -> bool:
            if cur_mask == 0:
                t = tuple(sorted(row_lits[i] for i in chosen))
                if t not in seen:
                    seen.add(t)
                    found.append(t)
                return True
            if len(chosen) >= limit:
                return False
            lsb = cur_mask & -cur_mask
            cands = [i for i in allowed if (masks[i] & lsb) == 0]
            if not cands:
                return False
            new_allowed = list(allowed)
            any_found = False
            for c in cands:
                new_allowed.remove(c)
                if _hs(cur_mask & masks[c], new_allowed, chosen + [c]):
                    any_found = True
                    if len(found) >= cap:
                        return True
            return any_found

        if _hs(full, list(range(n_props)), []):
            return limit, found
    return -1, []


def _lower_prose_preserving_math(text: str) -> str:
    """Lowercase prose while preserving LaTeX math spans (``$...$``) verbatim."""
    parts = re.split(r"(\$[^$]+\$)", text)
    return "".join(p if p.startswith("$") and p.endswith("$") else p.lower() for p in parts)


_IMPORT_CANDIDATE_RE = re.compile(r"import\s+(TopologyByExample\.[A-Za-z0-9_.]+)")


def _modules_transitively_importing(lean_dir: Path, target_module: str) -> set[str]:
    """Return all ``TopologyByExample.*`` modules that transitively import ``target_module``."""
    rev_graph: dict[str, set[str]] = {}
    root = lean_dir / "TopologyByExample"
    if not root.is_dir():
        return set()
    try:
        from ._query import scan_lean_dir_imports as _native_scan
    except ImportError:
        _native_scan = None
    if _native_scan is not None:
        for rel, imps in _native_scan(str(root), [], []):
            mod = "TopologyByExample." + rel.removesuffix(".lean").replace("/", ".")
            for imp in imps:
                if imp.startswith("TopologyByExample."):
                    rev_graph.setdefault(imp, set()).add(mod)
    else:
        for lean_file in root.rglob("*.lean"):
            rel = lean_file.relative_to(lean_dir).with_suffix("")
            mod = ".".join(rel.parts)
            try:
                text = lean_file.read_text(encoding="utf-8")
            except OSError:
                continue
            # An import is ``^(?:public\s+)?import\s+(TopologyByExample\.[A-Za-z0-9_.]+)`` (multiline),
            # but that pattern has no literal prefix and is tried at every line of every file. Find
            # the candidates by the literal instead, and keep those at the start of a line, alone or
            # after ``public`` (itself at the start of a line) and whitespace.
            for m in _IMPORT_CANDIDATE_RE.finditer(text):
                start = m.start()
                if start and text[start - 1] != "\n":
                    end = start
                    while end and text[end - 1].isspace():
                        end -= 1
                    if end == start or not text.startswith("public", max(end - 6, 0), end) or end < 6:
                        continue
                    if end > 6 and text[end - 7] != "\n":
                        continue
                rev_graph.setdefault(m.group(1), set()).add(mod)
    visited: set[str] = {target_module}
    stack = [target_module]
    while stack:
        cur = stack.pop()
        for parent in rev_graph.get(cur, ()):
            if parent not in visited:
                visited.add(parent)
                stack.append(parent)
    return visited


def _unique_lean_name(base: str, used_names: set[str], payload: str, max_len: int = 80) -> str:
    """Return a valid unique UpperCamelCase Lean identifier (no underscores) not in ``used_names``."""
    clean = re.sub(r"[^A-Za-z0-9]", "", base)
    if not clean or not clean[0].isupper():
        clean = "Mined" + clean
    if len(clean) <= max_len and clean not in used_names:
        used_names.add(clean)
        return clean
    h = hashlib.sha256(payload.encode("utf-8")).hexdigest()[:6].upper()
    prefix = clean[: max_len - 7]
    cand = f"{prefix}H{h}"
    idx = 2
    while cand in used_names:
        cand = f"{prefix}H{h}{idx}"
        idx += 1
    used_names.add(cand)
    return cand


def _classify_monograph_mua(
    study_id: str,
    mua_size: int,
    cond_axioms: Sequence[str],
    covered_rows: int,
) -> tuple[str, int]:
    """Assign ``(tier, importance_score)`` for a monograph-row minimal unrealised assignment."""
    if study_id == "connectedness-separation-covering":
        score = 80 if mua_size <= 4 else 78
        return "B", score
    if study_id == "compact-hausdorff":
        score = 82 if mua_size <= 2 else (79 if mua_size == 3 else 77)
        return "B", score
    if study_id in ("non-hausdorff-domain-theory", "polish-spaces"):
        base = 70 if mua_size <= 2 else (67 if mua_size == 3 else (64 if mua_size == 4 else 62))
        if cond_axioms:
            base = min(74, base + 4)
        return "C", base
    if study_id == "other-properties":
        if cond_axioms:
            return "C", 70
        if mua_size <= 5:
            return "C", 65
        if mua_size <= 8:
            return "C", 61
        return "C", 58
    # Early WIP monographs (compact-connected-cw-complexes, homeomorphism-groups)
    base = 64 if mua_size <= 2 else (61 if mua_size == 3 else 58)
    if covered_rows >= 200:
        base = min(68, base + 2)
    return "C", base


def mine_monograph_rows(
    content: Content,
    *,
    studies: Sequence[str] = (),
    cover_k: int = 2,
    include_partial_matches: bool = True,
    partial_max_missing: int = 1,
    partial_per_mua: int = 2,
    catalogue_path: Path = DEFAULT_CATALOGUE_PATH,
    solutions_path: Path = DEFAULT_SOLUTIONS_PATH,
    frontier_lean_path: Path = DEFAULT_FRONTIER_LEAN,
    definitions_lean_path: Path = DEFAULT_DEFINITIONS_LEAN,
    lean_dir: Path = LEAN_DIR,
) -> dict[str, Any]:
    """Build an admit-ready batch covering every uncovered open row across open monographs.

    For each target monograph slice:
    1. Identifies every ZFC-open row (including partial rows with one-direction non-ZFC
       resolutions) not yet represented by an unsolved problem in ``FrontierMined/``.
    2. Computes minimal-size unrealised assignments (MUAs) for each uncovered row.
    3. Greedily covers every uncovered row with up to ``cover_k`` (default 2) minimally
       overlapping minimal-size MUAs (always including the study's ambient properties).
    4. Optionally emits concrete ``(space, property)`` problems for existing canonical
       spaces that are genuine partial matches (satisfying all ambient properties,
       matching at least one non-ambient MUA literal, and missing ``1..partial_max_missing``
       properties).
    """
    existing = ExistingOpenProblemsIndex(content, catalogue_path, frontier_lean_path)
    existing_imports = _read_existing_imports(frontier_lean_path, definitions_lean_path)
    cycle_modules = _modules_transitively_importing(lean_dir, ADMISSIONS_MODULE)
    profiles = all_space_profiles(content, min_status="lean")
    refutations = Refutations(content, assume=())

    # Identify already-solved FrontierMined short names so solved problems do NOT count
    # as representing an open row (while still preventing re-emission of the same query).
    solved_short_names: set[str] = set()
    if catalogue_path.is_file():
        try:
            cat = load_open_problems_catalogue(
                catalogue_path=catalogue_path, solutions_path=solutions_path
            )
            for p in cat.problems:
                if is_frontier_module(p.lean_module) and p.is_solved:
                    solved_short_names.add(p.lean_name.rsplit(".", 1)[-1])
        except Exception:
            pass

    unsolved_existing_queries = [
        (name, q) for name, q in existing.existing_queries if name not in solved_short_names
    ]

    cert_dir = content.root / "certificates"
    target_studies = (
        list(studies)
        if studies
        else sorted(
            {p.parent.name for p in cert_dir.glob("*/manifest.json")}
            | {sid for sid, sl in content.slices.items() if sl.sparse is not None}
        )
    )

    used_lean_names: set[str] = set(existing.existing_short_names)
    used_lean_names.update(fn.rsplit(".", 1)[-1] for fn in existing.existing_full_names)

    emitted_queries: list[tuple[str, tuple[tuple[str, bool], ...]]] = []
    emitted_query_sets: set[frozenset[tuple[str, bool]]] = set()
    emitted_space_props: set[tuple[str, str]] = set(existing.existing_space_props)
    space_prop_reasons: dict[tuple[str, str], list[str]] = {}
    space_prop_study: dict[tuple[str, str], str] = {}

    decisions: list[dict[str, Any]] = []
    study_summaries: dict[str, dict[str, Any]] = {}

    try:
        for sid in target_studies:
            manifest = cert_dir / sid / "manifest.json"
            if manifest.is_file():
                data = json.loads(manifest.read_text(encoding="utf-8"))
                props: list[str] = list(data["properties"])
                ambient: list[str] = list(data.get("ambient") or ())
                cands: list[str] = list(data["candidate_patterns"])
                raw_wits = data["witnesses"]
                wits: list[str] = [w["pattern"] if isinstance(w, dict) else w for w in raw_wits]
            else:
                from .sparse_studies import enumerate_candidates, load_witnesses_config

                sl = content.slices.get(sid)
                if sl is None or sl.sparse is None or not sl.sparse.witnesses_path.is_file():
                    continue
                props = list(sl.properties)
                ambient = list(sl.ambient)
                cands = list(enumerate_candidates(content, props, ambient=ambient))
                config = load_witnesses_config(sl.sparse.witnesses_path, props)
                wits = [w["pattern"] for w in config["witnesses"]]
            wit_set = set(wits)
            open_rows = [c for c in cands if c not in wit_set]

            # Build witness bitmasks over BOTH manifest witnesses AND all canonical spaces
            # in content/spaces/ that satisfy all ambient properties (even partial profiles),
            # so every MUA is genuinely unrealised across the entire Lean library.
            ambient_profiles = [
                prof for prof in profiles.values()
                if all(prof.get(a) is True for a in ambient)
            ]
            total_wits = len(wits) + len(ambient_profiles)
            n = len(props)
            wit_bits: dict[tuple[int, int], int] = {}
            for i in range(n):
                wb0 = wb1 = 0
                for idx, w in enumerate(wits):
                    if w[i] == "1":
                        wb1 |= 1 << idx
                    else:
                        wb0 |= 1 << idx
                pr = props[i]
                base_idx = len(wits)
                for j, prof in enumerate(ambient_profiles):
                    val = prof.get(pr)
                    if val is True:
                        wb1 |= 1 << (base_idx + j)
                    elif val is False:
                        wb0 |= 1 << (base_idx + j)
                wit_bits[(i, 0)] = wb0
                wit_bits[(i, 1)] = wb1

            prop_idx = {pr: i for i, pr in enumerate(props)}
            ambient_set = set(ambient)
            ambient_lits = [(a, True) for a in ambient]

            # Existing unsolved problems in this study's signature
            unsolved_in_study: list[tuple[str, tuple[tuple[int, int], ...]]] = []
            for qname, qlits in unsolved_existing_queries:
                ok = True
                mapped: list[tuple[int, int]] = []
                for pr, val in qlits:
                    if pr in ambient_set:
                        if not val:
                            ok = False
                            break
                    elif pr in prop_idx:
                        mapped.append((prop_idx[pr], 1 if val else 0))
                    else:
                        ok = False
                        break
                if ok and mapped:
                    unsolved_in_study.append((qname, tuple(sorted(mapped))))

            already_covered: set[str] = set()
            for r in open_rows:
                for _, mapped in unsolved_in_study:
                    if all((1 if r[i] == "1" else 0) == v for i, v in mapped):
                        already_covered.add(r)
                        break

            uncovered_rows = [r for r in open_rows if r not in already_covered]

            # Compute valid minimal-size MUAs for each uncovered row
            row_muas: dict[str, list[tuple[tuple[int, int], ...]]] = {}
            mua_to_rows: dict[tuple[tuple[int, int], ...], set[str]] = {}
            mua_valid_cache: dict[tuple[tuple[int, int], ...], bool] = {}

            def _is_mua_valid(m: tuple[tuple[int, int], ...]) -> bool:
                if m in mua_valid_cache:
                    return mua_valid_cache[m]
                full_q = tuple(sorted(set(ambient_lits + [(props[i], bool(v)) for i, v in m])))
                # Skip if already witnessed by a canonical space in content/spaces/
                if any(all(prof.get(p) is v for p, v in full_q) for prof in profiles.values()):
                    mua_valid_cache[m] = False
                    return False
                # Skip if already covered by any existing query (including solved ones)
                if existing.query_already_covered(full_q, refutations) is not None:
                    mua_valid_cache[m] = False
                    return False
                mua_valid_cache[m] = True
                return True

            for r in uncovered_rows:
                _, muas = _find_row_min_muas_exact(r, wit_bits, n, total_wits, cap=30)
                valid_muas = [m for m in muas if _is_mua_valid(m)]
                if not valid_muas:
                    # Fallback: if every minimal-size MUA was solved/witnessed, skip row
                    row_muas[r] = []
                    continue
                row_muas[r] = valid_muas
                for m in valid_muas:
                    mua_to_rows.setdefault(m, set()).add(r)

            coverable_rows = [r for r in uncovered_rows if row_muas[r]]
            row_cov: dict[str, list[tuple[tuple[int, int], ...]]] = {r: [] for r in coverable_rows}
            row_target: dict[str, int] = {
                r: min(cover_k, len(row_muas[r])) for r in coverable_rows
            }
            active_rows = set(coverable_rows)
            chosen_muas: list[tuple[tuple[int, int], ...]] = []
            chosen_set: set[tuple[tuple[int, int], ...]] = set()

            while active_rows:
                best_m: tuple[tuple[int, int], ...] | None = None
                best_key: tuple[int, float, int] | None = None
                for m, rs in mua_to_rows.items():
                    if m in chosen_set:
                        continue
                    helped = rs & active_rows
                    if not helped:
                        continue
                    m_set = set(m)
                    pen = (
                        sum(
                            len(m_set & set(prev)) / max(1, len(m_set))
                            for r in helped
                            for prev in row_cov[r]
                        )
                        / len(helped)
                    )
                    key = (len(helped), -pen, -len(m))
                    if best_key is None or key > best_key:
                        best_key = key
                        best_m = m
                if best_m is None:
                    break
                chosen_muas.append(best_m)
                chosen_set.add(best_m)
                for r in mua_to_rows[best_m] & active_rows:
                    row_cov[r].append(best_m)
                    if len(row_cov[r]) >= row_target[r]:
                        active_rows.discard(r)

            cond_wits = _conditional_witness_axioms_for_study(content, sid)
            study_name = content.slices[sid].name if sid in content.slices else sid
            ambient_phrase = (
                " ".join(_lower_prose_preserving_math(content.properties[a].name) for a in ambient) + " "
                if ambient
                else ""
            )

            study_emitted_muas = 0
            study_dedup_muas = 0
            for idx, m in enumerate(chosen_muas, 1):
                m_lits = [(props[i], bool(v)) for i, v in m]
                full_q = tuple(sorted(set(ambient_lits + m_lits)))
                q_fs = frozenset(full_q)

                # Collect partial-match spaces even if the MUA itself was deduped across studies
                if include_partial_matches:
                    cands_pm: list[tuple[int, int, int, str, list[str]]] = []
                    for sp_id, prof in profiles.items():
                        sp = content.spaces[sp_id]
                        if not _space_lean_type(sp):
                            continue
                        sp_mod = _space_lean_module(sp)
                        if sp_mod and sp_mod in cycle_modules:
                            continue
                        if any(prof.get(a) is not True for a in ambient):
                            continue
                        missing: list[str] = []
                        matched = 0
                        conflict = False
                        for pr, val in m_lits:
                            act = prof.get(pr)
                            if act is (not val):
                                conflict = True
                                break
                            if act is val:
                                matched += 1
                            else:
                                missing.append(pr)
                        if conflict or matched == 0 or not (1 <= len(missing) <= partial_max_missing):
                            continue
                        cands_pm.append((len(missing), -matched, len(sp_id), sp_id, missing))
                    cands_pm.sort()
                    lits_short = ", ".join(_fmt_lit(p, v) for p, v in m_lits)
                    for _, _, _, sp_id, missing in cands_pm[:partial_per_mua]:
                        for pr in missing:
                            key_sp = (sp_id, pr)
                            if key_sp in existing.existing_space_props:
                                continue
                            space_prop_reasons.setdefault(key_sp, []).append(
                                f"{sid} ({lits_short})"
                            )
                            space_prop_study.setdefault(key_sp, sid)

                # Cross-study deduplication (exact or SAT-equivalent)
                if q_fs in emitted_query_sets or any(
                    _queries_sat_equivalent(refutations, full_q, eq)
                    for _, eq in emitted_queries
                ):
                    study_dedup_muas += 1
                    continue

                emitted_query_sets.add(q_fs)
                emitted_queries.append((sid, full_q))

                cond_axioms: list[str] = []
                for ax_tuple, rmap in cond_wits:
                    if all(rmap.get(p) is v for p, v in full_q):
                        label = " ∧ ".join(ax_tuple)
                        if label not in cond_axioms:
                            cond_axioms.append(label)

                lits_phrase = ", ".join(
                    (
                        _lower_prose_preserving_math(content.properties[p].name)
                        if v
                        else f"not {_lower_prose_preserving_math(content.properties[p].name)}"
                    )
                    for p, v in m_lits
                )
                lean_prop = synthesize_existence_prop(content, full_q)
                name_bits = "And".join(
                    (_camel_case(p) if v else "Not" + _camel_case(p)) for p, v in m_lits
                )
                raw_name = f"{_camel_case(sid)}RowMUA{len(m)}x{idx:03d}{name_bits}"
                payload = f"{sid}:" + ",".join(_fmt_lit(p, v) for p, v in full_q)
                lean_name = _unique_lean_name(raw_name, used_lean_names, payload)
                rows_covered = len(mua_to_rows[m])
                tier, score = _classify_monograph_mua(sid, len(m), cond_axioms, rows_covered)

                standing = (
                    [f"{ambient_phrase.strip().capitalize()} topological space"]
                    if ambient
                    else ["Arbitrary topological space"]
                )
                axioms_note = (
                    f"Witnessed conditionally under: {', '.join(cond_axioms)}; ZFC status open."
                    if cond_axioms
                    else ""
                )
                status_note = (
                    f"Minimal unrealised assignment (size {len(m)}) covering {rows_covered} "
                    f"uncovered open row(s) of the {study_name} monograph."
                )
                decisions.append(
                    {
                        "candidate_id": _make_candidate_id("monograph-row", payload),
                        "decision": "admit",
                        "kind": "existence",
                        "study": sid,
                        "tier": tier,
                        "importance_score": score,
                        "logical_type": "Type A (ZFC)",
                        "domain": STUDY_TO_DOMAIN.get(sid, "frontier-mined"),
                        "provenance": "frontier-mined",
                        "title": f"{study_name} Open Row Frontier (size {len(m)}): {lits_phrase}",
                        "statement_prose": (
                            f"Does there exist in ZFC a {ambient_phrase}topological space that is "
                            f"{lits_phrase}?"
                        ),
                        "standing_assumptions": standing,
                        "origin_authors": ["Topology by Example Frontier"],
                        "source_id": STUDY_TO_SOURCE_ID.get(sid, "steen-seebach-2e"),
                        "locator": f"{study_name} minimal unrealised assignment (size {len(m)}, {rows_covered} open rows)",
                        "axioms_or_forcing_note": axioms_note,
                        "status_notes": status_note,
                        "lean_name": lean_name,
                        "lean_prop": lean_prop,
                        "extra_imports": _compute_needed_imports(lean_prop, lean_dir, existing_imports),
                    }
                )
                study_emitted_muas += 1

            study_summaries[sid] = {
                "open_rows": len(open_rows),
                "already_covered_unsolved": len(already_covered),
                "uncovered_rows": len(uncovered_rows),
                "coverable_rows": len(coverable_rows),
                "muas_selected": len(chosen_muas),
                "muas_emitted": study_emitted_muas,
                "muas_deduped_cross_study": study_dedup_muas,
            }

        # Emit partial-match (space, property) problems
        partial_emitted = 0
        for (sp_id, prop_id), reasons in sorted(space_prop_reasons.items()):
            if (sp_id, prop_id) in emitted_space_props:
                continue
            sp = content.spaces.get(sp_id)
            prop = content.properties.get(prop_id)
            if sp is None or prop is None:
                continue
            lean_prop = synthesize_space_property_prop(content, sp_id, prop_id)
            if not lean_prop:
                continue
            emitted_space_props.add((sp_id, prop_id))
            sid = space_prop_study[(sp_id, prop_id)]
            raw_name = f"PartialMatch{_camel_case(sp_id)}Has{_camel_case(prop_id)}"
            payload = f"partial:{sp_id}:{prop_id}"
            lean_name = _unique_lean_name(raw_name, used_lean_names, payload)
            extra_imps = _compute_needed_imports(lean_prop, lean_dir, existing_imports)
            sp_mod = _space_lean_module(sp)
            if sp_mod and sp_mod not in existing_imports and sp_mod not in extra_imps:
                extra_imps.append(sp_mod)
            reasons_preview = "; ".join(reasons[:3])
            if len(reasons) > 3:
                reasons_preview += f" (+{len(reasons) - 3} more)"
            prop_lower = _lower_prose_preserving_math(prop.name)
            decisions.append(
                {
                    "candidate_id": _make_candidate_id("partial-match", payload),
                    "decision": "admit",
                    "kind": "space_property",
                    "study": sid,
                    "tier": "C",
                    "importance_score": 57 if len(reasons) == 1 else 60,
                    "logical_type": "Type A (ZFC)",
                    "domain": STUDY_TO_DOMAIN.get(sid, "frontier-mined"),
                    "provenance": "frontier-mined",
                    "title": f"Is {sp.name} {prop_lower}?",
                    "statement_prose": (
                        f"Does the {sp.name} have the property '{prop_lower}' in ZFC? "
                        f"Resolving this undetermined cell tests whether {sp.name} witnesses "
                        f"an open monograph row."
                    ),
                    "standing_assumptions": [sp.name],
                    "origin_authors": ["Topology by Example Frontier"],
                    "source_id": STUDY_TO_SOURCE_ID.get(sid, "steen-seebach-2e"),
                    "locator": f"Partial-match space cell ({sp_id} / {prop_id})",
                    "axioms_or_forcing_note": "",
                    "status_notes": f"Partial-match space for open monograph MUA(s): {reasons_preview}.",
                    "lean_name": lean_name,
                    "lean_prop": lean_prop,
                    "extra_imports": extra_imps,
                }
            )
            partial_emitted += 1
    finally:
        refutations.close()

    return {
        "format": "topology-by-example.monograph-row-open-problems.v1",
        "generated": date.today().isoformat(),
        "cover_k": cover_k,
        "include_partial_matches": include_partial_matches,
        "total_decisions": len(decisions),
        "mua_decisions": sum(1 for d in decisions if d["kind"] == "existence"),
        "partial_match_decisions": partial_emitted,
        "by_study": study_summaries,
        "decisions": decisions,
    }


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m topology_by_example.expand_open_problems",
        description="Mine candidate open-problem batches for agent triage and admit hard survivors.",
    )
    parser.add_argument("--content-dir", type=Path, default=CONTENT_DIR)
    parser.add_argument("--catalogue", type=Path, default=DEFAULT_CATALOGUE_PATH)
    parser.add_argument("--frontier-lean", type=Path, default=DEFAULT_FRONTIER_LEAN)
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_mine = sub.add_parser("mine", help="Generate a pre-filtered candidate batch for LLM triage")
    p_mine.add_argument(
        "--source",
        action="append",
        choices=VALID_SOURCES,
        help="Mining source(s) to run (repeatable; default: all)",
    )
    p_mine.add_argument("--study", action="append", default=[], help="Specific study ID(s) for frontier/implications")
    p_mine.add_argument("--group", action="append", default=[], help="Specific property group(s) for implications")
    p_mine.add_argument("--operator", action="append", default=[], help="Specific operator(s) for transfers")
    p_mine.add_argument("--frontier-size", type=int, default=3, help="Max minimal tuple size for frontier mining")
    p_mine.add_argument("--include-wip-studies", action="store_true", help="Also mine early-WIP sparse studies")
    p_mine.add_argument("--no-search", action="store_true", help="Skip bounded ConstructionSearch refutation")
    p_mine.add_argument("--search-steps", type=int, default=300)
    p_mine.add_argument("--include-secondary-transfers", action="store_true")
    p_mine.add_argument("--cross-join", action="store_true", help="Attach literature-index leads via neighborhood cross-join")
    p_mine.add_argument("--assume", action="append", default=[], help="Axiom ID(s) to assume")
    p_mine.add_argument("--limit-per-source", type=int, default=15)
    p_mine.add_argument("--limit", type=int, default=30)
    p_mine.add_argument("--format", choices=("text", "json", "prompt"), default="text")
    p_mine.add_argument("-o", "--output", type=Path)

    p_admit = sub.add_parser("admit", help="Admit triaged 'admit' decisions into FrontierMined/Admissions.lean and catalogue.json")
    p_admit.add_argument("decisions_file", type=Path, help="Path to JSON file containing triage decisions")
    p_admit.add_argument("--dry-run", action="store_true", help="Validate and preview without writing files")
    p_admit.add_argument("--format", choices=("text", "json"), default="text")

    p_mono = sub.add_parser(
        "monograph-rows",
        help="Cover every uncovered open row across open monographs with minimal unrealised assignments and partial-match space cells",
    )
    p_mono.add_argument("--study", action="append", default=[], help="Specific monograph slice ID(s) (default: all)")
    p_mono.add_argument("--cover-k", type=int, default=2, help="Target number of minimally overlapping minimal-size MUAs per uncovered row (default: 2)")
    p_mono.add_argument("--no-partial-matches", action="store_true", help="Omit partial-match (space, property) questions")
    p_mono.add_argument("--partial-max-missing", type=int, default=1, help="Max missing properties for partial-match spaces (default: 1)")
    p_mono.add_argument("--partial-per-mua", type=int, default=2, help="Max partial-match spaces per MUA (default: 2)")
    p_mono.add_argument("--admit", action="store_true", help="Immediately admit the generated batch into FrontierMined/Admissions.lean and catalogue.json")
    p_mono.add_argument("--dry-run", action="store_true", help="When used with --admit, validate without writing files")
    p_mono.add_argument("--format", choices=("text", "json"), default="text")
    p_mono.add_argument("-o", "--output", type=Path, help="Write JSON decisions batch to FILE")

    args = parser.parse_args(argv)

    if args.cmd == "mine":
        content = load_content(args.content_dir)
        batch = mine_candidate_batch(
            content,
            sources=tuple(args.source) if args.source else VALID_SOURCES,
            studies=args.study,
            groups=args.group,
            operators=args.operator,
            frontier_size=args.frontier_size,
            mature_only=not args.include_wip_studies,
            use_search=not args.no_search,
            search_steps=args.search_steps,
            include_secondary_transfers=args.include_secondary_transfers,
            with_cross_join=args.cross_join,
            assume=args.assume,
            limit_per_source=args.limit_per_source,
            limit=args.limit,
            catalogue_path=args.catalogue,
            frontier_lean_path=args.frontier_lean,
        )
        if args.format == "json":
            out_s = json.dumps(batch, indent=2, ensure_ascii=False)
        elif args.format == "prompt":
            out_s = format_triage_prompt(batch)
        else:
            lines = [
                f"Mined candidate batch ({batch['selected_count']} selected):",
                "  totals by source: "
                + ", ".join(f"{k}={v}" for k, v in batch["totals_by_source"].items()),
            ]
            if batch["redundant_hypotheses_notice"]:
                lines.append(
                    f"  note: tools/sharpness.py also flagged {batch['redundant_hypotheses_notice']} "
                    "provably redundant hypotheses (free theorem cleanups)"
                )
            lines.append("")
            for c in batch["candidates"]:
                susp = f" [suspects: {', '.join(s['space'] for s in c['partial_profile_suspects'][:2])}]" if c["partial_profile_suspects"] else ""
                cond = f" [{c['conditional_note']}]" if c["conditional_note"] else ""
                lines.append(f"- {c['candidate_id']} ({c['source']}): {c['title']}{cond}{susp}")
            out_s = "\n".join(lines)
        if args.output:
            args.output.parent.mkdir(parents=True, exist_ok=True)
            args.output.write_text(out_s + "\n", encoding="utf-8")
        else:
            print(out_s)
        return 0

    if args.cmd == "monograph-rows":
        content = load_content(args.content_dir)
        batch = mine_monograph_rows(
            content,
            studies=args.study,
            cover_k=args.cover_k,
            include_partial_matches=not args.no_partial_matches,
            partial_max_missing=args.partial_max_missing,
            partial_per_mua=args.partial_per_mua,
            catalogue_path=args.catalogue,
            frontier_lean_path=args.frontier_lean,
        )
        if args.output:
            args.output.parent.mkdir(parents=True, exist_ok=True)
            args.output.write_text(json.dumps(batch, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        if args.admit:
            res = admit_triaged_batch(
                batch,
                catalogue_path=args.catalogue,
                frontier_lean_path=args.frontier_lean,
                dry_run=args.dry_run,
            )
            if args.format == "json":
                print(json.dumps({"mined": batch["by_study"], "admitted": res}, indent=2, ensure_ascii=False))
            else:
                prefix = "[DRY RUN] " if res["dry_run"] else ""
                print(
                    f"{prefix}Admitted {res['admitted_count']} open problem(s) "
                    f"({batch['mua_decisions']} MUAs + {batch['partial_match_decisions']} partial-match cells; "
                    f"new total: {res.get('new_total_problems', 'unchanged')})"
                )
                for sid, st in batch["by_study"].items():
                    print(
                        f"  {sid}: uncovered={st['uncovered_rows']}/{st['open_rows']}, "
                        f"muas_emitted={st['muas_emitted']} (deduped={st['muas_deduped_cross_study']})"
                    )
            return 0
        if args.format == "json":
            print(json.dumps(batch, indent=2, ensure_ascii=False))
        else:
            print(
                f"Mined {batch['total_decisions']} monograph-row open problem(s) "
                f"({batch['mua_decisions']} MUAs + {batch['partial_match_decisions']} partial-match cells):"
            )
            for sid, st in batch["by_study"].items():
                print(
                    f"  {sid}: uncovered={st['uncovered_rows']}/{st['open_rows']}, "
                    f"muas_emitted={st['muas_emitted']} (deduped={st['muas_deduped_cross_study']})"
                )
        return 0

    payload = json.loads(args.decisions_file.read_text(encoding="utf-8"))
    res = admit_triaged_batch(
        payload,
        catalogue_path=args.catalogue,
        frontier_lean_path=args.frontier_lean,
        dry_run=args.dry_run,
    )
    if args.format == "json":
        print(json.dumps(res, indent=2, ensure_ascii=False))
    else:
        prefix = "[DRY RUN] " if res["dry_run"] else ""
        print(
            f"{prefix}Admitted {res['admitted_count']} open problem(s) "
            f"(decisions: {res['decision_counts']}; new total: {res.get('new_total_problems', 'unchanged')}):"
        )
        for a in res["admitted"]:
            print(f"  - {a['id']} [Tier {a['tier']}, {a['importance_score']}] {a['lean_name']} (L{a['lean_line']}): {a['title']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
