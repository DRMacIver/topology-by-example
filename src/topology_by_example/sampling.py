"""Random-row sampling: sample models of the property theory and list what no known space settles.

The frontier (:mod:`topology_by_example.frontier`) enumerates every minimal unresolved
combination exactly, which does not scale to all properties at once. This module samples instead:
it draws random **rows** (complete true/false assignments to every property) consistent with
everything recorded, and for each row lists its **minimal unwitnessed sub-combinations** of at most
``--max-size`` literals (default 3): combinations no known space has, every proper sub-combination
of which some known space has. Each is a missing theorem or a missing example. The ones the data
suggests are impossible go to solver agents in clusters; a referee checks their results; checked
claims go into a **ledger** that feeds back into the sampling.

**The theory.** The clauses of :class:`topology_by_example.frontier.Theory` (Lean-status ZFC
implication theorems of ``content/``, side conditions as variables), plus the ledger's ZFC
theorems. **Excluded** clauses forbid the combinations of open problems (``content/problems/``,
status ``open``), the ledger's open and independent entries, and every ledger entry with
``zfc: false`` (a non-ZFC witness or theorem is neither a witness nor a theorem). Rows are drawn by
CMSGen (``pycmsgen``, one solver per row, seeded from ``--seed``) from the theory and the excluded
clauses together: so sampling avoids what is already asked or settled.

**The witnesses.** The content's spaces (their rows by :func:`content.space_row`, values of status
at least ``lean``), the ledger's ZFC spaces, and constructed spaces. A third of the witnesses solver
agents found in the first rounds were a recorded space combined with something trivial, so the
constructions are tried first. ``--closure partners`` (the default) applies every unary operator
to every known space and every binary operator to a known space and one of a few **partners**
(``--partners``, default :data:`DEFAULT_PARTNERS`: the one-point, two-point indiscrete, Sierpiński,
countable discrete spaces and the rationals), in both orders unless the operator is symmetric,
up to ``--depth`` levels (default 1), each row exactly as :func:`content.evaluate` derives it.
``--closure full`` is :func:`frontier.closure` (every pair, undominated spaces only, node cap
``--max-nodes``): on the real content one level of it takes minutes and hits the cap.
``--closure none`` uses recorded spaces only. The closure is cached on disk (``--cache-dir``,
default ``work/sampling/cache``) keyed by a fingerprint of the content's mathematical records, the
evaluator's sources and the closure options.

Properties never seen both true and false among the witnesses are dropped (the report lists
them): sampled rows are projected onto the rest.

**The report** (``sample``): per row, how many minimal pairs and triples it has; then every
distinct minimal combination with its frequency over the rows and

* ``supports``: per literal, the recorded spaces (content and ledger) that have it;
* ``gaps``: per literal, the recorded spaces having every other literal with this one unknown
  (deciding that one cell would witness the combination); ``gap_spaces`` sums them;
* ``transfer``: per literal, the constructed spaces having every other literal with this one
  unknown, grouped by the operator at the root: a recorded transfer theorem for that operator and
  property might witness the combination.

Ranking follows how strongly the data agrees with "impossible": the gap ratio
``gap_spaces / (gap_spaces + min_support)`` (ascending), then ``min_support`` (descending). A
combination with gap ratio at most ``--gap-ratio`` is a **theorem candidate**, the others are
**data gaps**. The report gives the theorem candidates; the data gaps by cell (per property and
space, how many sampled combinations deciding that cell would witness: cheap cell-filling tasks,
grouped by property); the **transfer gaps** by (operator, property), counting the combinations a
constructed space of that operator misses only through that property; and **clusters** of
theorem candidates (triples sharing two literals, pairs sharing one: greedily by the most common
shared sub-combination). ``briefs`` turns the top clusters into solver briefs and writes the
referee instructions; ``ingest`` records a checked result in the ledger; ``prune`` drops open
ledger entries settled since; ``progress`` re-evaluates saved reports against the current theory,
ledger and witnesses (witnessed, impossible, excluded, unresolved): the only like-for-like
progress measure, since new clauses change which rows are sampled.

CLI::

    uv run python -m topology_by_example.sampling sample -n 20 --seed 1 [-o DIR] [--max-size 3]
        [--closure partners|full|none] [--depth D] [--partners a,b] [--ledger FILE]
    uv run python -m topology_by_example.sampling query compact not-t2 ...
    uv run python -m topology_by_example.sampling briefs DIR [-o OUTDIR] [--top K]
    uv run python -m topology_by_example.sampling ingest RESULT.md [--skip i ...]
    uv run python -m topology_by_example.sampling prune [--content]
    uv run python -m topology_by_example.sampling progress REPORT_DIR ...

Outputs default under ``work/sampling/`` (gitignored); the ledger defaults to
``notes/sat-sampling/ledger.jsonl``.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
"""

from __future__ import annotations

import argparse
import hashlib
import heapq
import json
import pickle
import random
import re
import sys
import time
from collections import Counter, defaultdict
from collections.abc import Iterable, Sequence
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

from pysat.solvers import Solver

from . import REPO_ROOT
from . import frontier as F
from .content import (
    CONTENT_DIR,
    Content,
    axiom_closure,
    induced_implications,
    load_content,
    space_row,
)
from .sampling_briefs import REFEREE_BRIEF, SOLVER_BRIEF

Literal = tuple[str, bool]

OUT_DIR = REPO_ROOT / "work" / "sampling"
CACHE_DIR = OUT_DIR / "cache"
LEDGER = REPO_ROOT / "notes" / "sat-sampling" / "ledger.jsonl"
MIN_STATUS = "lean"
DEFAULT_PARTNERS = ("one-point-space", "two-point-indiscrete", "sierpinski-space", "discrete-naturals",
                    "rationals")
DEFAULT_GAP_RATIO = 0.05
#: combinations per stratum given in full in report.json
DEFAULT_DETAIL = 2000
#: cells listed per property in the data gaps
MAX_CELLS = 200
#: bump when the closure code of this module changes (it is part of the cache key)
CLOSURE_VERSION = 2
LEDGER_KINDS = ("theorem", "space", "open")
#: a result's verdict -> the ledger kind
VERDICT_KINDS = {"impossible": "theorem", "space": "space", "open": "open", "independent": "open"}


# ---------------------------------------------------------------------------
# Literals


def parse_literal(text: str) -> Literal:
    """``p``, ``not-p``, ``~p`` or ``-p``."""
    for prefix in ("not-", "~", "-"):
        if text.startswith(prefix):
            return text[len(prefix):], False
    return text, True


def lit_text(lits: Iterable[Literal]) -> str:
    return ", ".join(("" if v else "not ") + p for p, v in lits)


def lit_args(lits: Iterable[Literal]) -> str:
    return " ".join(("" if v else "not-") + p for p, v in lits)


# ---------------------------------------------------------------------------
# The ledger


def load_ledger(path: Path | str | None) -> list[dict]:
    """The ledger's entries (JSON lines); a missing file is an empty ledger. ``zfc`` defaults to
    true (entries of the first rounds converted non-ZFC claims to ``open`` when recorded)."""
    if path is None:
        return []
    path = Path(path)
    if not path.exists():
        return []
    out = []
    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
        if not line.strip():
            continue
        e = json.loads(line)
        if e.get("kind") not in LEDGER_KINDS or not isinstance(e.get("literals"), dict):
            raise ValueError(f"{path}:{n}: a ledger entry needs kind in {LEDGER_KINDS} and literals")
        e.setdefault("zfc", True)
        out.append(e)
    return out


def write_ledger(path: Path, entries: Sequence[dict]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("".join(json.dumps(e, sort_keys=True, ensure_ascii=False) + "\n" for e in entries),
                    encoding="utf-8")


def ledger_effect(e: dict) -> str:
    """What an entry does: ``theorem`` (a clause of the theory), ``witness`` (an extra known space)
    or ``excluded`` (an excluded clause: open, independent, or anything needing more than ZFC)."""
    if not e.get("zfc", True) or e["kind"] == "open":
        return "excluded"
    return "theorem" if e["kind"] == "theorem" else "witness"


# ---------------------------------------------------------------------------
# Witnesses and the closure


@dataclass
class Witnesses:
    """Known spaces over the content's properties: recorded (content spaces) and constructed. Each
    has its definite values as a bitset in the layout of :class:`frontier._Bits` restricted to
    properties (bit 2i: property i true, 2i+1: false)."""

    properties: list[str]
    recorded: list[tuple[str, int]]  # (space id, bits)
    constructed: list[tuple[str, str, int, int]]  # (expression, root operator, depth, bits)
    stats: dict = field(default_factory=dict)


def _prop_mask(n: int) -> int:
    return (1 << (2 * n)) - 1


def _level0(c: Content, axioms: tuple[str, ...], bits: F._Bits,
            min_status: str = MIN_STATUS) -> tuple[list[F.Node], list[str]]:
    from .recipe_validation import ConditionalRecipe, validate_recipe

    nodes, contradictions = [], []
    for sid in c.spaces:
        try:
            validate_recipe(c, sid, axioms)
        except ConditionalRecipe:
            continue
        row = space_row(c, sid, axioms)
        if row.contradictions:
            contradictions.append(sid)
            continue
        nodes.append(F.Node(sid, row, 0, 1, bits.of(c, sid, row, min_status)))
    return nodes, contradictions


def partner_closure(c: Content, depth: int = 1, partners: Sequence[str] = DEFAULT_PARTNERS,
                    max_nodes: int = 200000, level0: list[F.Node] | None = None,
                    min_status: str = MIN_STATUS) -> tuple[list[F.Node], dict]:
    """Every unary operator applied to every known space, every binary operator to a known space
    and a partner (both orders unless symmetric), level by level up to ``depth``; a constructed
    space is kept when its information state is new. Rows are those :func:`content.evaluate` gives
    (through :func:`frontier._apply`, with :class:`frontier._CandidateEvaluator` first)."""
    axioms = tuple(sorted(axiom_closure(c, ())))
    bits = F._Bits(c)
    ev = F._CandidateEvaluator(c, axioms, min_status, bits)
    if level0 is None:
        level0, _ = _level0(c, axioms, bits, min_status)
    by_id = {n.expr: n for n in level0}
    partner_nodes = [by_id[p] for p in partners if p in by_id]
    ops = sorted((o for o in c.operators.values() if not o.stub and o.arity in (1, 2)), key=lambda o: o.id)
    sym = {o.id: o.arity == 2 and F.symmetric_operator(c, o.id, axioms) for o in ops}
    seen = {n.bits for n in level0}
    out: list[F.Node] = []
    evaluations = 0
    capped = False
    front = level0
    levels = 0
    for d in range(1, depth + 1):
        new: list[F.Node] = []
        for n in front:
            cands: list[tuple[str, tuple[F.Node, ...]]] = []
            for o in ops:
                if o.arity == 1:
                    cands.append((o.id, (n,)))
                else:
                    for p in partner_nodes:
                        cands.append((o.id, (n, p)))
                        if not sym[o.id]:
                            cands.append((o.id, (p, n)))
            for op, args in cands:
                evaluations += 1
                e = (op, tuple(a.expr for a in args))
                size = 1 + sum(a.size for a in args)
                b = ev.apply(op, args)
                if b is None:
                    row = F._apply(c, op, args, axioms)
                    if row.contradictions:
                        continue
                    b = bits.of(c, row.subject, row, min_status)
                    node = F.Node(e, row, d, size, b, _bits_prop=bits.prop)
                else:
                    node = F.Node(e, None, d, size, b, _bits_prop=bits.prop,
                                  _row_loader=lambda _op=op, _args=args: F._apply(c, _op, _args, axioms))
                if b in seen:
                    continue
                seen.add(b)
                new.append(node)
                if len(out) + len(new) >= max_nodes:
                    capped = True
                    break
            if capped:
                break
        out += new
        levels = d
        front = new
        if capped or not new:
            break
    return out, {"levels": levels, "evaluations": evaluations, "capped": capped,
                 "partners": [p.expr for p in partner_nodes],
                 "missing_partners": [p for p in partners if p not in by_id]}


def fingerprint(c: Content, options: dict) -> str:
    """The cache key: the content's mathematical records, the sources of the evaluator, the closure
    options and :data:`CLOSURE_VERSION`."""
    from .sparse_studies import input_digest

    h = hashlib.sha256()
    h.update(input_digest(c).encode())
    h.update(str(Path(c.root).resolve()).encode())
    here = Path(__file__).parent
    for name in ("content.py", "frontier.py", "recipe_validation.py"):
        p = here / name
        if p.exists():
            h.update(p.read_bytes())
    h.update(json.dumps(dict(options, version=CLOSURE_VERSION), sort_keys=True).encode())
    return h.hexdigest()


def build_witnesses(c: Content, closure: str = "partners", depth: int = 1,
                    partners: Sequence[str] = DEFAULT_PARTNERS, max_nodes: int = 200000, jobs: int = 1,
                    cache_dir: Path | str | None = CACHE_DIR, log=None, min_status: str = MIN_STATUS) -> Witnesses:
    """The content's spaces and constructed spaces (see the module docstring), from the cache when
    the fingerprint matches."""
    if closure not in ("partners", "full", "none"):
        raise ValueError("closure must be partners, full or none")
    options = {"closure": closure, "depth": depth if closure != "none" else 0,
               "partners": list(partners) if closure == "partners" else [], "max_nodes": max_nodes,
               "status": min_status}
    key = fingerprint(c, options)
    path = Path(cache_dir) / f"witnesses-{key[:20]}.pickle" if cache_dir is not None else None
    if path is not None and path.exists():
        with path.open("rb") as f:
            # a plain dict: a pickled class would be bound to __main__ when run with -m
            w = Witnesses(**pickle.load(f))
        w.stats = dict(w.stats, cached=True)
        return w
    t0 = time.perf_counter()
    axioms = tuple(sorted(axiom_closure(c, ())))
    bits = F._Bits(c)
    mask = _prop_mask(len(bits.prop))
    level0, contradictions = _level0(c, axioms, bits, min_status)
    t_rows = time.perf_counter() - t0
    stats: dict[str, Any] = {"closure": closure, "depth": options["depth"], "recorded_seconds": round(t_rows, 1),
                             "contradictions": contradictions}
    constructed: list[tuple[str, str, int, int]] = []
    if closure == "partners" and depth > 0:
        nodes, st = partner_closure(c, depth, partners, max_nodes, level0, min_status)
        stats.update(st)
        constructed = [(n.text, n.expr[0], n.depth, n.bits & mask) for n in nodes]
    elif closure == "full" and depth > 0:
        cl = F.closure(c, min_status, (), depth, max_nodes, jobs)
        stats.update(levels=cl.levels, fixpoint=cl.fixpoint, capped=cl.capped, evaluations=cl.evaluations)
        constructed = [(n.text, n.expr[0], n.depth, n.bits & mask) for n in cl.witnesses if n.depth > 0]
    stats["seconds"] = round(time.perf_counter() - t0, 1)
    w = Witnesses(list(c.properties), [(n.expr, n.bits & mask) for n in level0], constructed, stats)
    if log:
        log(f"witnesses: {len(w.recorded)} recorded, {len(constructed)} constructed in {stats['seconds']} s")
    if path is not None:
        path.parent.mkdir(parents=True, exist_ok=True)
        tmp = path.with_suffix(".tmp")
        with tmp.open("wb") as f:
            pickle.dump(vars(w), f)
        tmp.replace(path)
    w.stats = dict(w.stats, cached=False)
    return w


# ---------------------------------------------------------------------------
# The setup: theory, excluded clauses, witness bitsets


def _popcount(x: int) -> int:
    return x.bit_count()


def _bits_iter(x: int):
    while x:
        low = x & -x
        yield low.bit_length() - 1
        x ^= low


def _transpose(rows: Sequence[int], width: int) -> list[int]:
    """Per bit position, the bitset of rows having it."""
    cols = [bytearray((len(rows) + 7) // 8) for _ in range(width)]
    for k, b in enumerate(rows):
        byte, bit = k >> 3, 1 << (k & 7)
        for j in _bits_iter(b):
            cols[j][byte] |= bit
    return [int.from_bytes(col, "little") for col in cols]


class Setup:
    """Everything a sampling run needs: the clauses (theory and excluded), the solvers for
    consistency, and the witnesses as bitsets."""

    def __init__(self, c: Content, ledger: Sequence[dict] = (), witnesses: Witnesses | None = None,
                 min_status: str = MIN_STATUS, **wopts):
        self.c = c
        self.ledger = list(ledger)
        self.min_status = min_status
        self.w = witnesses if witnesses is not None else build_witnesses(c, min_status=min_status, **wopts)
        self.pidx = {p: i for i, p in enumerate(c.properties)}
        n = len(c.properties)
        self.var: dict[str, int] = {}
        for p in c.properties:
            self._v(p)
        self.skipped: list[str] = []  # ledger entries naming unknown properties
        # the theory, as frontier.Theory builds it
        self.theory: list[list[int]] = []
        axioms = axiom_closure(c, ())
        for t in list(c.theorems.values()) + induced_implications(c, axioms):
            if t.kind != "implication" or not F._good(t.status, min_status) or not set(t.axioms) <= axioms:
                continue
            lits = [self.lit(p, v) for p, v in t.implication_clause()]
            lits += [-self._v("?" + cid) for _role, cid in t.conditions]
            self.theory.append(lits)
        for cond in c.conditions.values():
            for p, v in cond.implied_by:
                if p in c.properties:
                    self.theory.append([-self.lit(p, v), self._v("?" + cond.id)])
        self.n_content = len(self.theory)
        self.excluded: list[list[int]] = []
        self.n_open_problems = 0
        for pr in c.open_problems.values():
            if pr.status == "open":
                for comb in pr.combinations:
                    if all(p in self.pidx for p, _ in comb):
                        self.excluded.append([-self.lit(p, v) for p, v in comb])
                        self.n_open_problems += 1
        self.excluded_combos: list[tuple[str, dict]] = []
        ledger_rec: list[tuple[str, int]] = []
        counts = Counter()
        for e in self.ledger:
            lits = e["literals"]
            bad = [p for p in lits if p not in self.pidx]
            if bad:
                self.skipped.append(f"{e.get('id')}: unknown properties {', '.join(bad)}")
                continue
            eff = ledger_effect(e)
            counts[eff] += 1
            if eff == "theorem":
                self.theory.append([-self.lit(p, v) for p, v in lits.items()])
            elif eff == "excluded":
                self.excluded.append([-self.lit(p, v) for p, v in lits.items()])
                self.excluded_combos.append((e.get("id", "?"), lits))
            else:
                b = 0
                for p, v in lits.items():
                    b |= 1 << (2 * self.pidx[p] + (0 if v else 1))
                ledger_rec.append(("ledger:" + e["id"], b))
        self.ledger_counts = dict(counts)
        self.sat_theory = Solver(name="g4", bootstrap_with=self.theory)
        self.sat_all = Solver(name="g4", bootstrap_with=self.theory + self.excluded)
        # recorded witnesses (content spaces and ledger spaces) and constructed ones
        self.rec_names = [s for s, _ in self.w.recorded] + [s for s, _ in ledger_rec]
        rec_bits = [b for _, b in self.w.recorded] + [b for _, b in ledger_rec]
        self.con = self.w.constructed
        con_bits = [b for *_x, b in self.con]
        seen = 0
        for b in rec_bits + con_bits:
            seen |= b
        self.props = [p for i, p in enumerate(c.properties) if seen >> (2 * i) & 1 and seen >> (2 * i + 1) & 1]
        self.dropped = [p for p in c.properties if p not in self.props]
        self.R = _transpose(rec_bits, 2 * n)
        self.R_all = (1 << len(rec_bits)) - 1
        self.C = _transpose(con_bits, 2 * n)
        self.C_all = (1 << len(con_bits)) - 1
        self.con_ops: dict[str, int] = defaultdict(int)
        for k, (_e, op, _d, _b) in enumerate(self.con):
            self.con_ops[op] |= 1 << k
        # the enumeration uses the maximal distinct rows over the kept properties
        pmask = 0
        for p in self.props:
            i = self.pidx[p]
            pmask |= 3 << (2 * i)
        keys = sorted({b & pmask for b in rec_bits + con_bits}, key=_popcount, reverse=True)
        maximal: list[int] = []
        has = [0] * (2 * n)
        alive = 0
        for k in keys:
            cand = alive
            for j in _bits_iter(k):
                cand &= has[j]
                if not cand:
                    break
            if cand:  # contained in a kept row (every row contains the empty one)
                continue
            slot = len(maximal)
            maximal.append(k)
            alive |= 1 << slot
            for j in _bits_iter(k):
                has[j] |= 1 << slot
        self.M = has
        self.M_all = alive
        self.n_maximal = len(maximal)

    # -- variables

    def _v(self, name: str) -> int:
        if name not in self.var:
            self.var[name] = len(self.var) + 1
        return self.var[name]

    def lit(self, p: str, v: bool) -> int:
        x = self._v(p)
        return x if v else -x

    def bit(self, p: str, v: bool) -> int:
        return 2 * self.pidx[p] + (0 if v else 1)

    # -- sampling

    def sample(self, seed: int) -> dict[str, bool]:
        """A model of the theory and the excluded clauses (CMSGen), projected onto the kept
        properties."""
        try:
            import pycmsgen
        except ImportError as exc:  # pragma: no cover - a declared dependency
            raise SystemExit("sampling needs pycmsgen (uv sync --extra sampling)") from exc
        s = pycmsgen.Solver(seed=seed)
        for cl in self.theory + self.excluded:
            s.add_clause(cl)
        ok, model = s.solve()
        if not ok:
            raise ValueError("the theory with the excluded clauses is unsatisfiable")
        # a variable in no clause is free: CMSGen's model does not cover it, so draw it uniformly
        free = random.Random(seed)
        return {p: bool(model[x]) if (x := self.var[p]) < len(model) else free.random() < 0.5
                for p in self.props}

    # -- witnessing

    def witnessed(self, lits: Iterable[Literal]) -> bool:
        m = self.M_all
        for p, v in lits:
            if p not in self.pidx:
                return False
            m &= self.M[self.bit(p, v)]
            if not m:
                return False
        return bool(m)

    def minimal_unwitnessed(self, row: dict[str, bool], max_size: int = 3) -> tuple[bool, list[tuple[Literal, ...]]]:
        """Whether the whole row is witnessed, and its minimal unwitnessed sub-combinations of at
        most ``max_size`` literals (every proper sub-combination witnessed)."""
        lits = [(p, row[p]) for p in self.props if p in row]
        W = [self.M[self.bit(p, v)] for p, v in lits]
        full = self.M_all
        for w in W:
            full &= w
        out: list[tuple[int, ...]] = []
        n = len(lits)

        def dfs(start: int, chosen: list[int], rows: int) -> None:
            for i in range(start, n):
                rs = rows & W[i]
                if rs:
                    if len(chosen) + 1 < max_size:
                        chosen.append(i)
                        dfs(i + 1, chosen, rs)
                        chosen.pop()
                    continue
                cand = chosen + [i]
                ok = True
                for drop in chosen:
                    m = self.M_all
                    for j in cand:
                        if j != drop:
                            m &= W[j]
                    if not m:
                        ok = False
                        break
                if ok:
                    out.append(tuple(cand))

        if max_size >= 1:
            dfs(0, [], self.M_all)
        return bool(full), [tuple(lits[i] for i in t) for t in out]

    # -- classification

    def classify(self, lits: Sequence[Literal]) -> str:
        """``witnessed`` (a known space has it), ``impossible`` (the theory refutes it),
        ``excluded`` (only the excluded clauses rule it out) or ``unresolved``."""
        if self.witnessed(lits):
            return "witnessed"
        if any(p not in self.pidx for p, _ in lits):
            return "unresolved"
        a = [self.lit(p, v) for p, v in lits]
        if not self.sat_theory.solve(assumptions=a):
            return "impossible"
        if not self.sat_all.solve(assumptions=a):
            return "excluded"
        return "unresolved"

    # -- description of a combination

    def _spaces(self, m: int, limit: int | None = None) -> list[str]:
        out = []
        for k in _bits_iter(m):
            out.append(self.rec_names[k])
            if limit is not None and len(out) >= limit:
                break
        return out

    def describe(self, comb: Sequence[Literal], all_gap_spaces: bool = False) -> dict:
        bits = [self.bit(p, v) for p, v in comb]
        sup = [_popcount(self.R[b]) for b in bits]
        gaps, transfer = [], []
        for i, (p, v) in enumerate(comb):
            m, mc = self.R_all, self.C_all
            for j, b in enumerate(bits):
                if j != i:
                    m &= self.R[b]
                    mc &= self.C[b]
            t, f = self.bit(p, True), self.bit(p, False)
            m &= ~(self.R[t] | self.R[f]) & self.R_all
            mc &= ~(self.C[t] | self.C[f]) & self.C_all
            if m:
                gaps.append({"unknown": p, "value": v, "count": _popcount(m),
                             "spaces": self._spaces(m, None if all_gap_spaces else 8)})
            if mc:
                for op, om in sorted(self.con_ops.items()):
                    x = mc & om
                    if x:
                        k = (x & -x).bit_length() - 1
                        transfer.append({"operator": op, "unknown": p, "value": v, "count": _popcount(x),
                                         "example": self.con[k][0]})
        gs = sum(g["count"] for g in gaps)
        ms = min(sup) if sup else 0
        ratio = gs / (gs + ms) if gs else 0.0
        return {"literals": [[p, v] for p, v in comb], "text": lit_text(comb), "size": len(comb),
                "supports": sup, "min_support": ms, "gap_spaces": gs, "gap_ratio": round(ratio, 3),
                "gaps": gaps, "transfer": transfer}


def score(d: dict, freq: int) -> tuple:
    return (round(d["gap_ratio"], 2), -d["min_support"], d["size"], -freq, d["text"])


# ---------------------------------------------------------------------------
# Clusters


def clusters(combos: Sequence[Sequence[Literal]]) -> list[dict]:
    """Group combinations (in rank order) into families sharing all but one literal: repeatedly
    take the (k-1)-sub-combination shared by the most unassigned combinations (ties: the one
    whose best member ranks first), and make a cluster of every unassigned combination containing
    it; combinations sharing nothing are clusters of their own. Clusters come out in the rank of
    their best member."""
    keyed = [frozenset(map(tuple, c)) for c in combos]
    index: dict[frozenset, list[int]] = defaultdict(list)
    for i, c in enumerate(keyed):
        if len(c) >= 2:
            for lit in c:
                index[c - {lit}].append(i)
    assigned = [False] * len(keyed)
    heap = [(-len(v), v[0], k) for k, v in index.items() if len(v) >= 2]
    heap.sort(key=lambda x: (x[0], x[1]))
    heap = [(a, b, n, k) for n, (a, b, k) in enumerate(heap)]
    heapq.heapify(heap)
    out: list[tuple[int, frozenset | None, list[int]]] = []
    while heap:
        neg, first, n, k = heapq.heappop(heap)
        live = [i for i in index[k] if not assigned[i]]
        if len(live) < 2:
            continue
        if len(live) != -neg or live[0] != first:
            heapq.heappush(heap, (-len(live), live[0], n, k))
            continue
        for i in live:
            assigned[i] = True
        out.append((live[0], k, live))
    for i, a in enumerate(assigned):
        if not a:
            out.append((i, None, [i]))
    out.sort(key=lambda x: x[0])
    res = []
    for n, (_best, shared, members) in enumerate(out, start=1):
        shared_l = sorted(shared, key=lambda l: (l[0], not l[1])) if shared else []
        res.append({
            "id": f"C{n:03d}",
            "shared": [list(l) for l in shared_l],
            "members": members,
            "thirds": [[list(l) for l in sorted(keyed[i] - (shared or frozenset()))] for i in members],
        })
    return res


# ---------------------------------------------------------------------------
# A sampling run


def run_sample(S: Setup, n: int, seed: int, max_size: int = 3, gap_ratio: float = DEFAULT_GAP_RATIO,
               detail: int = DEFAULT_DETAIL, log=None) -> dict:
    """Sample ``n`` rows and analyse their minimal unwitnessed combinations (the report's
    contents: see the module docstring). Combinations beyond the first ``detail`` of each stratum
    keep their counts but not their gap and transfer lists (they count in the aggregates)."""
    t0 = time.perf_counter()
    rng = random.Random(seed)
    freq: Counter = Counter()
    rows = []
    for i in range(n):
        row = S.sample(rng.randrange(1 << 30))
        wit, mins = S.minimal_unwitnessed(row, max_size)
        freq.update(mins)
        sizes = Counter(len(m) for m in mins)
        rows.append({"true": sorted(p for p, v in row.items() if v), "witnessed": wit,
                     "by_size": {str(k): sizes[k] for k in sorted(sizes)}})
        if log:
            log(f"row {i}: true={sum(row.values())}/{len(row)} witnessed={wit} "
                + " ".join(f"size{k}={sizes[k]}" for k in sorted(sizes)))
    t_rows = time.perf_counter() - t0
    desc = {m: S.describe(m, all_gap_spaces=True) for m in freq}
    ranked = sorted(freq, key=lambda m: score(desc[m], freq[m]))
    # data gaps by cell (one count per combination a decided cell would witness), and transfer
    # gaps by (operator, property), over every combination
    cells: dict[str, Counter] = defaultdict(Counter)
    per_prop: Counter = Counter()
    tg: dict[tuple[str, str], dict] = {}
    for m in ranked:
        d = desc[m]
        for g in d["gaps"]:
            per_prop[g["unknown"]] += 1
            for sid in g["spaces"]:
                cells[g["unknown"]][(sid, g["value"])] += 1
        for t in d["transfer"]:
            k = (t["operator"], t["unknown"])
            x = tg.setdefault(k, {"operator": k[0], "property": k[1], "combinations": 0, "nodes": 0,
                                  "examples": []})
            x["combinations"] += 1
            x["nodes"] += t["count"]
            if len(x["examples"]) < 3 and t["example"] not in x["examples"]:
                x["examples"].append(t["example"])
    data_gaps = sorted(
        ({"property": p, "combinations": per_prop[p], "spaces": len(cnt),
          "cells": [{"space": s, "value": v, "combinations": k} for (s, v), k in cnt.most_common(MAX_CELLS)]}
         for p, cnt in cells.items()),
        key=lambda x: (-x["combinations"], x["property"]))
    transfer_gaps = sorted(tg.values(), key=lambda x: (-x["combinations"], x["operator"], x["property"]))
    # the combinations: full detail for the first `detail` of each stratum, counts for the rest
    combos = []
    shown: Counter = Counter()
    for m in ranked:
        d = dict(desc[m], rows=freq[m])
        d["stratum"] = st = "theorem" if d["gap_ratio"] <= gap_ratio else "data-gap"
        d["transfer_spaces"] = sum(t["count"] for t in d["transfer"])
        if shown[st] < detail:
            shown[st] += 1
            for g in d["gaps"]:
                g["spaces"] = g["spaces"][:8]
            d["transfer"] = sorted(d["transfer"], key=lambda t: (-t["count"], t["operator"]))[:8]
        else:
            del d["gaps"], d["transfer"], d["text"], d["supports"]
        combos.append(d)
    theorem_idx = [i for i, d in enumerate(combos) if d["stratum"] == "theorem"]
    cl = clusters([[tuple(l) for l in combos[i]["literals"]] for i in theorem_idx])
    for x in cl:
        x["members"] = [theorem_idx[i] for i in x["members"]]
    S_w = S.w.stats
    return {
        "n": n, "seed": seed, "max_size": max_size, "gap_ratio": gap_ratio,
        "properties": S.props, "dropped": S.dropped,
        "clauses": {"content": S.n_content, "ledger_theorems": S.ledger_counts.get("theorem", 0),
                    "open_problems": S.n_open_problems,
                    "ledger_excluded": S.ledger_counts.get("excluded", 0)},
        "witnesses": {"recorded": len(S.w.recorded), "ledger": S.ledger_counts.get("witness", 0),
                      "constructed": len(S.con), "maximal_rows": S.n_maximal,
                      "closure": {k: v for k, v in S_w.items() if k != "contradictions"}},
        "ledger_skipped": S.skipped,
        "seconds": {"rows": round(t_rows, 1), "total": round(time.perf_counter() - t0, 1)},
        "rows": rows,
        "combinations": combos,
        "data_gaps": data_gaps,
        "transfer_gaps": transfer_gaps,
        "clusters": cl,
    }


def report_md(r: dict, top: int = 100) -> str:
    out = []
    w = r["witnesses"]
    cl = w["closure"]
    out.append(f"# Sampled rows: {r['n']} (seed {r['seed']}, max size {r['max_size']})\n")
    out.append(f"{len(r['properties'])} properties ({len(r['dropped'])} dropped: never seen both ways"
               + (f": {', '.join(r['dropped'])}" if r["dropped"] else "") + ").\n")
    out.append(f"Witnesses: {w['recorded']} recorded spaces, {w['ledger']} ledger spaces, {w['constructed']} "
               f"constructed (closure {cl.get('closure')}, depth {cl.get('depth')}"
               + (f", partners {', '.join(cl.get('partners', []))}" if cl.get("partners") else "")
               + f"); {w['maximal_rows']} maximal rows.\n")
    c = r["clauses"]
    out.append(f"Clauses: {c['content']} content, {c['ledger_theorems']} ledger theorems; excluded: "
               f"{c['open_problems']} open-problem, {c['ledger_excluded']} ledger.\n")
    if r["ledger_skipped"]:
        out.append(f"Ledger entries skipped (unknown properties): {len(r['ledger_skipped'])}.\n")
    sizes = sorted({k for row in r["rows"] for k in row["by_size"]})
    out.append("| row | true | witnessed | " + " | ".join(f"size {k}" for k in sizes) + " |")
    out.append("|---|---|---|" + "---|" * len(sizes))
    for i, row in enumerate(r["rows"]):
        out.append(f"| {i} | {len(row['true'])} | {row['witnessed']} | "
                   + " | ".join(str(row["by_size"].get(k, 0)) for k in sizes) + " |")
    combos = r["combinations"]
    nth = sum(d["stratum"] == "theorem" for d in combos)
    by = Counter(d["size"] for d in combos)
    out.append(f"\nDistinct minimal unwitnessed combinations: {len(combos)} ("
               + ", ".join(f"{by[k]} of size {k}" for k in sorted(by))
               + f"); theorem candidates (gap ratio at most {r['gap_ratio']}): {nth}; data gaps: {len(combos) - nth}.\n")
    out.append("## Theorem candidates\n")
    out.append("| # | combination | rows | supports | gap spaces | transfer gaps |")
    out.append("|---|---|---|---|---|---|")
    k = 0
    for i, d in enumerate(combos):
        if d["stratum"] != "theorem":
            continue
        text = d.get("text") or lit_text(map(tuple, d["literals"]))
        out.append(f"| {i} | {text} | {d['rows']} | {d.get('supports', d['min_support'])} | {d['gap_spaces']} | "
                   f"{d['transfer_spaces']} |")
        k += 1
        if k >= top:
            break
    out.append("\n## Clusters of theorem candidates\n")
    out.append("| cluster | shared | members | thirds |")
    out.append("|---|---|---|---|")
    for x in r["clusters"][:top]:
        thirds = "; ".join(lit_text(map(tuple, t)) for t in x["thirds"][:8])
        if len(x["thirds"]) > 8:
            thirds += f"; ... ({len(x['thirds'])})"
        out.append(f"| {x['id']} | {lit_text(map(tuple, x['shared'])) or '-'} | {len(x['members'])} | {thirds} |")
    out.append("\n## Data gaps by cell\n")
    out.append("Per property: how many sampled combinations deciding one of its cells would witness, on how "
               "many recorded spaces; then the cells, each with the value needed and the combinations it "
               "would witness.\n")
    out.append("| property | combinations | spaces | cells |")
    out.append("|---|---|---|---|")
    for g in r["data_gaps"][:top]:
        cells = ", ".join(f"{x['space']} ({'' if x['value'] else 'not '}{x['combinations']})"
                          for x in g["cells"][:8])
        if g["spaces"] > 8:
            cells += f", ... ({g['spaces']})"
        out.append(f"| {g['property']} | {g['combinations']} | {g['spaces']} | {cells} |")
    out.append("\n## Transfer gaps\n")
    out.append("Per (operator, property): the sampled combinations that a constructed space with that root "
               "operator misses only through that property (unknown): candidates for a missing transfer theorem.\n")
    out.append("| operator | property | combinations | constructed spaces | examples |")
    out.append("|---|---|---|---|---|")
    for t in r["transfer_gaps"][:top]:
        out.append(f"| {t['operator']} | {t['property']} | {t['combinations']} | {t['nodes']} | "
                   f"{'; '.join(t['examples'])} |")
    return "\n".join(out) + "\n"


def write_report(r: dict, out: Path) -> None:
    out.mkdir(parents=True, exist_ok=True)
    with (out / "report.json").open("w", encoding="utf-8") as f:
        json.dump(r, f, indent=None, ensure_ascii=False, separators=(",", ":"))
    (out / "report.md").write_text(report_md(r), encoding="utf-8")


# ---------------------------------------------------------------------------
# Query


def query_text(S: Setup, comb: Sequence[Literal], limit: int = 15) -> str:
    for p, _ in comb:
        if p not in S.pidx:
            raise ValueError(f"unknown property {p}")
    out = []
    a = [S.lit(p, v) for p, v in comb]
    out.append(f"combination: {lit_text(comb)}")
    out.append(f"consistent with the recorded theorems and the ledger's theorems: {bool(S.sat_theory.solve(assumptions=a))}")
    out.append(f"consistent with the excluded clauses too (open problems, open and non-ZFC ledger entries): "
               f"{bool(S.sat_all.solve(assumptions=a))}")
    hits = [e for e, lits in S.excluded_combos if set(lits.items()) <= set(comb)]
    if hits:
        out.append(f"contains the excluded ledger combinations of: {', '.join(hits)}")
    bits = [S.bit(p, v) for p, v in comb]
    m, mc = S.R_all, S.C_all
    for b in bits:
        m &= S.R[b]
        mc &= S.C[b]
    out.append(f"recorded spaces with all literals ({_popcount(m)}): {', '.join(S._spaces(m, limit))}")
    out.append(f"constructed spaces with all literals ({_popcount(mc)}): "
               f"{', '.join(S.con[k][0] for k in list(_bits_iter(mc))[:limit])}")
    for i, (p, v) in enumerate(comb):
        m, mc = S.R_all, S.C_all
        for j, b in enumerate(bits):
            if j != i:
                m &= S.R[b]
                mc &= S.C[b]
        opp = m & S.R[S.bit(p, not v)]
        unk = m & ~(S.R[S.bit(p, True)] | S.R[S.bit(p, False)]) & S.R_all
        cunk = mc & ~(S.C[S.bit(p, True)] | S.C[S.bit(p, False)]) & S.C_all
        out.append(f"\n{'' if v else 'not '}{p}: {_popcount(S.R[S.bit(p, v)])} recorded spaces have it")
        out.append(f"  the other literals hold in {_popcount(m)} recorded spaces; of those, "
                   f"{_popcount(opp)} have the opposite value, {_popcount(unk)} unknown")
        out.append(f"  opposite: {', '.join(S._spaces(opp, limit))}")
        out.append(f"  unknown: {', '.join(S._spaces(unk, limit))}")
        if cunk:
            ops = Counter(S.con[k][1] for k in _bits_iter(cunk))
            out.append(f"  constructed, other literals and this one unknown ({_popcount(cunk)}): "
                       + ", ".join(f"{op} {k}" for op, k in ops.most_common()))
            out.append(f"    e.g. {', '.join(S.con[k][0] for k in list(_bits_iter(cunk))[:5])}")
    return "\n".join(out)


# ---------------------------------------------------------------------------
# Briefs


def briefs(report_dir: Path, outdir: Path, top: int = 10, results_dir: Path | None = None,
           ledger: Path = LEDGER) -> list[Path]:
    r = json.loads((report_dir / "report.json").read_text(encoding="utf-8"))
    results_dir = results_dir or outdir / "results"
    outdir.mkdir(parents=True, exist_ok=True)
    written = []
    combos = r["combinations"]
    ledger_md = ledger.with_suffix(".md").with_name("LEDGER.md")

    def rel(p: Path) -> str:
        try:
            return str(p.resolve().relative_to(REPO_ROOT))
        except ValueError:
            return str(p)

    for x in r["clusters"][:top]:
        shared = [tuple(l) for l in x["shared"]]
        members = []
        for i in x["members"]:
            d = combos[i]
            text = d.get("text") or lit_text(map(tuple, d["literals"]))
            members.append(f"- {text} (least-supported literal: {d['min_support']} recorded spaces; "
                           f"recorded spaces one unknown value away: "
                           f"{d['gap_spaces']}; seen in {d['rows']} sampled rows)")
        shared_text = (f"Every combination below contains: **{lit_text(shared)}**; they differ in the remaining "
                       f"literal." if shared else "A single combination:")
        first = [tuple(l) for l in combos[x["members"][0]]["literals"]]
        text = SOLVER_BRIEF.format(
            cluster_id=x["id"], shared_text=shared_text, members="\n".join(members),
            query_example=f"uv run python -m topology_by_example.sampling query {lit_args(first)}",
            ledger=rel(ledger), ledger_md=rel(ledger_md), result=rel(results_dir / f"{x['id']}.md"))
        path = outdir / f"{x['id']}.md"
        path.write_text(text, encoding="utf-8")
        written.append(path)
    check = outdir / "CHECK.md"
    check.write_text(REFEREE_BRIEF.format(ledger=rel(ledger)), encoding="utf-8")
    written.append(check)
    return written


# ---------------------------------------------------------------------------
# Ingest and prune


def last_json(path: Path) -> Any:
    blocks = re.findall(r"```json\s*(.*?)```", path.read_text(encoding="utf-8"), flags=re.DOTALL)
    if not blocks:
        raise ValueError(f"{path}: no fenced json block")
    return json.loads(blocks[-1])


def ingest(result: Path, ledger: Path = LEDGER, skip: Iterable[int] = (),
           properties: Iterable[str] | None = None) -> tuple[list[dict], list[str]]:
    """Add the checked claims of ``result`` (with its referee report ``<result>.check.md``) to the
    ledger: confirmed or repaired claims only, each with ``zfc`` from the referee (false if the
    claim needs more than ZFC, or is independent). Returns the entries added and messages."""
    claims = last_json(result)
    checks = {c["index"]: c for c in last_json(result.with_suffix(".check.md"))}
    skip = set(skip)
    known = set(properties) if properties is not None else None
    have = {e["id"] for e in load_ledger(ledger)}
    added, msgs = [], []
    for i, c in enumerate(claims):
        chk = {"verdict": "skipped by hand"} if i in skip else checks.get(i, {"verdict": "unchecked"})
        if chk["verdict"] not in ("confirmed", "repaired"):
            msgs.append(f"skip {i} ({chk['verdict']}): {c.get('statement', '')[:80]}")
            continue
        verdict = c["verdict"]
        if verdict not in VERDICT_KINDS:
            msgs.append(f"skip {i}: unknown verdict {verdict!r}")
            continue
        lits = c["literals"]
        if known is not None and (bad := [p for p in lits if p not in known]):
            msgs.append(f"skip {i}: unknown properties {', '.join(bad)}")
            continue
        eid = f"{result.stem}#{i}"
        if eid in have:
            msgs.append(f"skip {i}: {eid} already in the ledger")
            continue
        e = {"kind": VERDICT_KINDS[verdict], "id": eid, "literals": lits, "statement": c.get("statement", ""),
             "verdict": verdict, "check": chk["verdict"], "check_note": chk.get("note", ""),
             "source": result.name, "zfc": bool(chk.get("zfc", True)) and verdict != "independent"}
        added.append(e)
    if added:
        ledger.parent.mkdir(parents=True, exist_ok=True)
        with ledger.open("a", encoding="utf-8") as f:
            for e in added:
                f.write(json.dumps(e, sort_keys=True, ensure_ascii=False) + "\n")
    return added, msgs


def prune(ledger: Path = LEDGER, setup: Setup | None = None) -> tuple[list[dict], list[str]]:
    """Drop the ledger's open entries (not independent ones) that a ZFC ledger space or theorem
    settles since; with ``setup``, also those the current content witnesses or refutes. Returns the
    kept entries and messages; rewrites the ledger."""
    L = load_ledger(ledger)
    spaces = [e for e in L if ledger_effect(e) == "witness"]
    thms = [e for e in L if ledger_effect(e) == "theorem"]
    keep, msgs = [], []
    for e in L:
        if e["kind"] == "open" and e.get("verdict") != "independent":
            it = e["literals"].items()
            by = next((s["id"] for s in spaces if it <= s["literals"].items()), None)
            by = by or next((t["id"] for t in thms if t["literals"].items() <= it), None)
            if by is None and setup is not None:
                cls = setup.classify(list(e["literals"].items()))
                if cls in ("witnessed", "impossible"):
                    by = f"the content ({cls})"
            if by:
                msgs.append(f"settled: {e['id']} by {by} - {e.get('statement', '')[:70]}")
                continue
        keep.append(e)
    write_ledger(ledger, keep)
    msgs.append(f"{len(L)} -> {len(keep)}")
    return keep, msgs


# ---------------------------------------------------------------------------
# Progress


def progress(S: Setup, report: dict) -> dict:
    """Classify every combination of a saved report against the current setup, by stratum and size."""
    out: dict[str, Counter] = defaultdict(Counter)
    for d in report["combinations"]:
        cls = S.classify([tuple(l) for l in d["literals"]])
        out[f"{d.get('stratum', 'all')} size {d['size']}"][cls] += 1
    return {k: dict(v) for k, v in sorted(out.items())}


# ---------------------------------------------------------------------------
# CLI


def _known_properties(root: Path) -> set[str]:
    return {p.stem for p in (root / "properties").glob("*.md")}


def _setup(a, log) -> Setup:
    c = load_content(a.content)
    partners = tuple(x for x in a.partners.split(",") if x) if a.partners is not None else DEFAULT_PARTNERS
    w = build_witnesses(c, a.closure, a.depth, partners, a.max_nodes, a.jobs, a.cache_dir, log=log,
                        min_status=a.status)
    return Setup(c, load_ledger(a.ledger), w, min_status=a.status)


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="python -m topology_by_example.sampling",
                                 description="Random-row sampling of the property theory.")
    sub = ap.add_subparsers(dest="cmd", required=True)

    def common(sp, setup=True):
        sp.add_argument("--ledger", type=Path, default=LEDGER)
        if setup:
            sp.add_argument("--content", type=Path, default=CONTENT_DIR)
            sp.add_argument("--closure", choices=("partners", "full", "none"), default="partners")
            sp.add_argument("--depth", type=int, default=1)
            sp.add_argument("--partners", default=None, help="comma-separated space ids")
            sp.add_argument("--max-nodes", type=int, default=200000)
            sp.add_argument("--jobs", type=int, default=1, help="worker processes (--closure full only)")
            sp.add_argument("--cache-dir", type=Path, default=CACHE_DIR)
            sp.add_argument("--status", choices=("lean", "proved", "claimed"), default=MIN_STATUS,
                            help="the weakest status a theorem or value may have to count")

    sp = sub.add_parser("sample", help="sample rows and write report.json and report.md")
    sp.add_argument("-n", type=int, default=20)
    sp.add_argument("--seed", type=int, default=1)
    sp.add_argument("--max-size", type=int, default=3)
    sp.add_argument("--gap-ratio", type=float, default=DEFAULT_GAP_RATIO)
    sp.add_argument("--detail", type=int, default=DEFAULT_DETAIL,
                    help="combinations per stratum given with their gap and transfer lists in report.json")
    sp.add_argument("-o", type=Path, default=None, help="output directory (default work/sampling/seed-S)")
    common(sp)
    q = sub.add_parser("query", help="a combination: consistency, witnesses, nearest spaces")
    q.add_argument("lits", nargs="+", help="p, not-p or ~p")
    common(q)
    b = sub.add_parser("briefs", help="solver briefs for the top clusters of a report, and CHECK.md")
    b.add_argument("report_dir", type=Path)
    b.add_argument("-o", type=Path, default=None, help="default: REPORT_DIR/briefs")
    b.add_argument("--top", type=int, default=10)
    b.add_argument("--results-dir", type=Path, default=None, help="where solvers write (default OUTDIR/results)")
    common(b, setup=False)
    ig = sub.add_parser("ingest", help="add a checked result (RESULT.md and RESULT.check.md) to the ledger")
    ig.add_argument("result", type=Path)
    ig.add_argument("--skip", type=int, nargs="*", default=[])
    ig.add_argument("--content", type=Path, default=CONTENT_DIR)
    common(ig, setup=False)
    pr = sub.add_parser("prune", help="drop open ledger entries settled since")
    pr.add_argument("--with-content", action="store_true",
                    help="also drop those the content (with the closure) witnesses or refutes")
    common(pr)
    pg = sub.add_parser("progress", help="re-evaluate saved reports against the current theory and ledger")
    pg.add_argument("reports", type=Path, nargs="+")
    pg.add_argument("--format", choices=("text", "json"), default="text")
    common(pg)
    a = ap.parse_args(argv)

    def log(msg: str) -> None:
        print(msg, file=sys.stderr)

    if a.cmd == "sample":
        S = _setup(a, log)
        r = run_sample(S, a.n, a.seed, a.max_size, a.gap_ratio, a.detail, log=log)
        out = a.o or OUT_DIR / f"seed-{a.seed}"
        write_report(r, out)
        print(f"wrote {out}: {len(r['combinations'])} combinations, "
              f"{sum(d['stratum'] == 'theorem' for d in r['combinations'])} theorem candidates, "
              f"{len(r['clusters'])} clusters ({r['seconds']['total']} s after setup)")
    elif a.cmd == "query":
        S = _setup(a, log)
        try:
            print(query_text(S, [parse_literal(x) for x in a.lits]))
        except ValueError as e:
            raise SystemExit(str(e)) from e
    elif a.cmd == "briefs":
        out = a.o or a.report_dir / "briefs"
        for p in briefs(a.report_dir, out, a.top, a.results_dir, a.ledger):
            print("wrote", p)
    elif a.cmd == "ingest":
        added, msgs = ingest(a.result, a.ledger, a.skip, _known_properties(a.content))
        for m in msgs:
            print(m)
        print("added", len(added))
    elif a.cmd == "prune":
        S = _setup(a, log) if a.with_content else None
        _keep, msgs = prune(a.ledger, S)
        for m in msgs:
            print(m)
    elif a.cmd == "progress":
        S = _setup(a, log)
        res = {}
        for d in a.reports:
            path = d / "report.json" if d.is_dir() else d
            res[str(d)] = progress(S, json.loads(path.read_text(encoding="utf-8")))
        if a.format == "json":
            print(json.dumps(res, indent=1))
        else:
            for name, groups in res.items():
                print(name)
                for g, cnt in groups.items():
                    tot = sum(cnt.values())
                    print(f"  {g}: {tot} -> " + ", ".join(f"{k} {cnt.get(k, 0)}" for k in
                                                          ("witnessed", "impossible", "excluded", "unresolved")))
    return 0


if __name__ == "__main__":
    sys.exit(main())
