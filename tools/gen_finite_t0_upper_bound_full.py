"""Clause covers and decision-tree certificates for the 32-coordinate finite T₀ rows.

The finite-space study has 32 coordinates (`Property` in
`lean/TopologyByExample/Slices/FiniteT0/Profile.lean`). A *target* set of rows is given, either

* ``allowed``: the candidate rows of a frontier report (`tools/finite_poset_frontier.py`),
  witnessed or not; or
* ``lean``: the rows allowed by proved material only: the canonical Lean-verified content
  implications, the definitional finite-space clauses (`DEFINITIONAL`), the clauses exported by
  the Lean audit (`tools/export_finite_t0_exclusions.lean`) and the clauses of `EASY`.

The tool finds a short list of clauses whose models over the 32 coordinates are exactly the
target rows:

1. the prime implicates of the target rows of length at most ``--max-length`` that mention a
   coordinate outside the 23 projected ones (clauses over the projected coordinates are covered
   by the proved projected clauses, which the Lean export contains);
2. a weighted greedy set cover with reverse delete, run lazily: the rows to exclude are sampled
   (Hamming neighbours of the target rows, then counterexamples found by a SAT solver) until the
   chosen clauses have no model outside the target; the reverse delete is then rechecked by SAT.
   Proved clauses (`--lean-rules` export, `EASY`) cost almost nothing; clauses entailed by the
   canonical content implications cost little; the rest cost the square of their length;
3. a decision tree (`Slices.Sparse.Certificate`) covering the models of the chosen clauses,
   emitted as a Lean module whose `decide +kernel` check proves that every row satisfying the
   clauses is a target row.

Each chosen clause is classified as `lean` (subsumed by an exported Lean clause), `easy`
(subsumed by an `EASY` clause), `content` (entailed by the content implications and the
definitional clauses, not yet an exclusion rule) or `open` (none of these).

    uv run tools/gen_finite_t0_upper_bound_full.py --final --frontier F [--check]
    uv run tools/gen_finite_t0_upper_bound_full.py --target allowed \\
        --frontier work/finite-poset-study/full32-frontier-final.json \\
        --lean-rules EXPORT.json [--lean-output PATH] [--report PATH]
"""

from __future__ import annotations

import argparse
import json
import random
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "src"))

N = 32
PROJECTED = 23  # coordinates 0..21 and 31 are the projected ones

PROPERTIES = (
    "discrete", "indiscrete", "empty", "size-one", "almost-discrete", "uniquely-homogeneous",
    "rigid", "abelian-homeomorphism-group", "normal", "completely-normal", "semiregular",
    "extremally-disconnected", "dim-at-most-one", "connected", "hereditarily-connected",
    "hyperconnected", "ultraconnected", "biconnected", "has-dispersion-point",
    "fixed-point-property", "homeomorphism-fixed-point-property", "h-space", "simply-connected",
    "aspherical", "abelian-fundamental-group", "finite-fundamental-group",
    "torsion-free-fundamental-group", "acyclic", "rationally-acyclic", "torsion-free-homology",
    "trivial-first-homology", "euler-characteristic-zero",
)
INDEX = {p: i for i, p in enumerate(PROPERTIES)}
HOMOTOPY = frozenset(range(22, 31))
CHUNK = 64

Literal = tuple[int, bool]
Clause = tuple[Literal, ...]

# Definitional clauses about the auxiliary variables of the frontier theory.
DEFINITIONAL: tuple[tuple[str, ...], ...] = (
    ("finite",), ("t0",),
    ("~empty", "~?nonempty"), ("empty", "?nonempty"),
    ("~subsingleton", "empty", "size-one"),
    ("~empty", "subsingleton"), ("~empty", "~size-one"),
    ("~size-one", "subsingleton"), ("~size-one", "~empty"),
    ("~subsingleton", "~?nontrivial"), ("subsingleton", "?nontrivial"),
)

# Clauses proved in `Wip/FiniteT0FullUpperBoundEasy.lean` as `ExclusionRule True`s, as signed
# names (a disjunction), with the Lean name of the rule list holding them.
EASY: tuple[tuple[str, tuple[str, ...]], ...] = (
    # Content theorems on general spaces.
    ("contentRules", ("~simply-connected", "connected")),
    ("contentRules", ("~simply-connected", "abelian-fundamental-group")),
    ("contentRules", ("~simply-connected", "finite-fundamental-group")),
    ("contentRules", ("~simply-connected", "torsion-free-fundamental-group")),
    ("contentRules", ("~simply-connected", "trivial-first-homology")),
    ("contentRules", ("~acyclic", "connected")),
    ("contentRules", ("~acyclic", "rationally-acyclic")),
    ("contentRules", ("~acyclic", "torsion-free-homology")),
    ("contentRules", ("~acyclic", "trivial-first-homology")),
    ("contentRules", ("~rationally-acyclic", "connected")),
    ("contentRules", ("~rationally-acyclic", "~euler-characteristic-zero")),
    ("contentRules", ("~rationally-acyclic", "~torsion-free-homology", "acyclic")),
    ("contentRules", ("~connected", "~h-space", "abelian-fundamental-group")),
    ("contentRules", ("~connected", "empty", "~finite-fundamental-group",
                      "~torsion-free-fundamental-group", "simply-connected")),
    # Empty-space conventions.
    ("emptyRules", ("~empty", "~simply-connected")),
    ("emptyRules", ("~empty", "~acyclic")),
    ("emptyRules", ("~empty", "~rationally-acyclic")),
    ("emptyRules", ("~empty", "torsion-free-homology")),
    ("emptyRules", ("~empty", "trivial-first-homology")),
    # A finite torsion-free group is trivial.
    ("groupRules", ("~finite-fundamental-group", "~torsion-free-fundamental-group",
                    "abelian-fundamental-group")),
    ("groupRules", ("~finite-fundamental-group", "~torsion-free-fundamental-group",
                    "trivial-first-homology")),
    # Normal and extremally disconnected spaces have contractible path components.
    *(("componentRules", (f"~{p}", q))
      for p in ("normal", "extremally-disconnected")
      for q in ("aspherical", "abelian-fundamental-group", "finite-fundamental-group",
                "torsion-free-fundamental-group", "torsion-free-homology",
                "trivial-first-homology")),
    # A connected aspherical space with abelian infinite pi1 is a rational torus.
    ("torusRules", ("~connected", "~aspherical", "~abelian-fundamental-group",
                    "finite-fundamental-group", "euler-characteristic-zero")),
    # A nonempty aspherical space with trivial pi1 has acyclic components.
    ("torusRules", ("empty", "~aspherical", "~finite-fundamental-group",
                    "~torsion-free-fundamental-group", "~euler-characteristic-zero")),
)


def parse_literal(text: str) -> Literal:
    name = text.removeprefix("~")
    return INDEX[name], name == text


def show(clause: Clause) -> str:
    return " ∨ ".join(("" if b else "¬") + PROPERTIES[i] for i, b in clause)


def word_of(signature: str) -> int:
    """The frontier's signature strings list coordinate `i` at position `i`."""
    return sum(1 << i for i, ch in enumerate(signature) if ch == "1")


def satisfies(word: int, clause: Clause) -> bool:
    return any(((word >> i) & 1 == 1) == b for i, b in clause)


def subsumes(small: Clause, big: Clause) -> bool:
    return set(small) <= set(big)


# ---------------------------------------------------------------------------
# Inputs


def load_frontier(path: Path) -> tuple[list[int], list[int]]:
    """The allowed and the witnessed rows of a frontier report."""
    doc = json.loads(path.read_text())
    if tuple(doc["properties"]) != PROPERTIES:
        raise ValueError("unexpected property order in the frontier report")
    profiles = doc["candidate_profiles"]
    if not doc["candidate_enumeration_complete"]:
        raise ValueError("the frontier enumeration is incomplete")
    allowed = sorted(word_of(s) for rows in profiles.values() for s in rows)
    witnessed = sorted(word_of(s) for s in profiles["witnessed"])
    return allowed, witnessed


def load_lean_clauses(path: Path) -> list[tuple[str, Clause]]:
    """The unconditional clauses of the Lean audit export."""
    doc = json.loads(path.read_text())
    if doc["format"] != "finite-t0-lean-clauses-v1":
        raise ValueError("unrecognized Lean exclusion export")
    out = []
    for group in doc["groups"]:
        if group["inputs"]:
            continue
        for rule in group["rules"]:
            out.append((rule["reason"], tuple(sorted(parse_literal(t) for t in rule["clause"]))))
    return out


def load_rule_groups(path: Path) -> tuple[list[Clause], list[Clause]]:
    """The unconditional and the conditional clauses of a Lean rule export."""
    doc = json.loads(path.read_text())
    if doc["format"] != "finite-t0-lean-clauses-v1":
        raise ValueError("unrecognized Lean exclusion export")
    plain: list[Clause] = []
    conditional: list[Clause] = []
    for group in doc["groups"]:
        for rule in group["rules"]:
            clause = tuple(sorted(parse_literal(t) for t in rule["clause"]))
            (conditional if group["inputs"] else plain).append(clause)
    return plain, conditional


def export_rules(out: Path) -> None:
    """Run Lean to export `ruleExport` of `Wip/FiniteT0FullUpperBoundRules.lean` to `out`."""
    import subprocess
    import tempfile

    script = ("import TopologyByExample.Wip.FiniteT0FullUpperBoundRules\n"
              "def main : IO Unit :=\n"
              "  IO.println TopologyByExample.FinitePoset.ruleExport.compress\n")
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "Export.lean"
        path.write_text(script, encoding="utf-8")
        result = subprocess.run(["lake", "env", "lean", "--run", str(path)], cwd=ROOT / "lean",
                                check=True, capture_output=True, text=True)
    out.write_text(result.stdout, encoding="utf-8")


def easy_clauses() -> list[tuple[str, Clause]]:
    return [(name, tuple(sorted(parse_literal(t) for t in cl))) for name, cl in EASY]


class ContentTheory:
    """The canonical content implications with the definitional clauses, in a SAT solver."""

    def __init__(self, extra: list[Clause] = ()) -> None:
        from topology_by_example.content import load_content
        from topology_by_example.frontier import Theory

        self.theory = Theory(load_content())
        for clause in DEFINITIONAL:
            self.theory.solver.add_clause(
                [self.theory._lit(t.removeprefix("~"), not t.startswith("~")) for t in clause])
        for clause in extra:
            self.add(clause)
        self.vars = [self.theory._v(p) for p in PROPERTIES]

    def add(self, clause: Clause) -> None:
        self.theory.solver.add_clause([self.vars_lit(i, b) for i, b in clause])

    def vars_lit(self, i: int, b: bool) -> int:
        return self.theory._lit(PROPERTIES[i], b)

    def entails(self, clause: Clause) -> bool:
        return not self.theory.solver.solve(assumptions=[self.vars_lit(i, not b) for i, b in clause])

    def models(self, limit: int = 1_000_000) -> list[int]:
        solver = self.theory.solver
        found = []
        while len(found) < limit and solver.solve():
            model = set(solver.get_model())
            word = sum(1 << i for i, v in enumerate(self.vars) if v in model)
            found.append(word)
            solver.add_clause([-v if word >> i & 1 else v for i, v in enumerate(self.vars)])
        if len(found) >= limit:
            raise ValueError(f"more than {limit} models")
        return sorted(found)

    def close(self) -> None:
        self.theory.close()


# ---------------------------------------------------------------------------
# Prime implicates


def prime_implicates(words: list[int], max_length: int,
                     require: frozenset[int] | None = HOMOTOPY) -> list[Clause]:
    """Clauses of length at most `max_length` satisfied by every word, minimal under inclusion,
    mentioning a coordinate of `require` (all clauses if `require` is None).

    A depth-first search over literals in increasing coordinate order; `alive` holds the words
    falsifying the partial clause, and a literal that does not shrink it is never added (the
    clause would not be prime)."""
    full = (1 << len(words)) - 1
    false_of: dict[Literal, int] = {}
    for i in range(N):
        m = sum(1 << j for j, w in enumerate(words) if w >> i & 1)
        false_of[(i, True)] = full ^ m
        false_of[(i, False)] = m
    found: list[Clause] = []

    def prime(clause: Clause) -> bool:
        for skip in range(len(clause)):
            alive = full
            for k, lit in enumerate(clause):
                if k != skip:
                    alive &= false_of[lit]
            if not alive:
                return False
        return True

    def search(start: int, clause: list[Literal], alive: int) -> None:
        for i in range(start, N):
            for b in (False, True):
                nxt = alive & false_of[(i, b)]
                if nxt == alive:
                    continue
                clause.append((i, b))
                if not nxt:
                    c = tuple(clause)
                    if (require is None or any(j in require for j, _ in c)) and prime(c):
                        found.append(c)
                elif len(clause) < max_length:
                    search(i + 1, clause, nxt)
                clause.pop()

    search(0, [], full)
    return found


# ---------------------------------------------------------------------------
# Lazy weighted cover


def outside_models(clauses: list[Clause], target: set[int], limit: int) -> list[int]:
    """Up to `limit` rows satisfying every clause that are not target rows."""
    from pysat.solvers import Solver

    with Solver(name="g4") as solver:
        for clause in clauses:
            solver.add_clause([i + 1 if b else -(i + 1) for i, b in clause])
        for w in target:
            solver.add_clause([-(i + 1) if w >> i & 1 else i + 1 for i in range(N)])
        found = []
        while len(found) < limit and solver.solve():
            model = solver.get_model()
            word = sum(1 << i for i in range(N) if model[i] > 0)
            found.append(word)
            solver.add_clause([-(i + 1) if word >> i & 1 else i + 1 for i in range(N)])
        return found


def lazy_cover(target: list[int], candidates: list[Clause], cost, *, seed: int = 0,
               batch: int = 4000, log=print) -> list[Clause]:
    """A weighted greedy cover with reverse delete whose models are exactly `target`."""
    tset = set(target)
    rng = random.Random(seed)
    sample = {w ^ (1 << i) for w in target for i in range(N)} - tset
    sample |= {rng.getrandbits(N) for _ in range(20_000)} - tset
    chosen: list[Clause] = []
    rounds = 0
    while True:
        rounds += 1
        rows = sorted(sample)
        full = (1 << len(rows)) - 1
        false_of = {}
        for i in range(N):
            m = sum(1 << j for j, w in enumerate(rows) if w >> i & 1)
            false_of[(i, True)] = full ^ m
            false_of[(i, False)] = m

        def excl(clause: Clause, full: int = full, false_of: dict = false_of) -> int:
            m = full
            for lit in clause:
                m &= false_of[lit]
            return m

        ex = [excl(c) for c in candidates]
        rem = full
        picked: list[int] = []
        while rem:
            best, score = -1, 0.0
            for j, m in enumerate(ex):
                gain = (m & rem).bit_count()
                if gain and gain / cost(candidates[j]) > score:
                    best, score = j, gain / cost(candidates[j])
            if best < 0:
                raise ValueError("a sampled row is excluded by no candidate clause; "
                                 "raise --max-length")
            picked.append(best)
            rem &= ~ex[best]
        for j in sorted(picked, key=lambda j: -cost(candidates[j])):
            others = [k for k in picked if k != j]
            m = 0
            for k in others:
                m |= ex[k]
            if m == full:
                picked = others
        chosen = [candidates[j] for j in picked]
        extra = outside_models(chosen, tset, batch)
        log(f"  round {rounds}: sample {len(rows)}, cover {len(chosen)}, "
            f"new counterexamples {len(extra)}")
        if not extra:
            break
        sample |= set(extra)
    # Reverse delete against every row, by SAT.
    for clause in sorted(chosen, key=lambda c: -cost(c)):
        others = [c for c in chosen if c != clause]
        if not outside_models(others, tset, 1):
            chosen = others
    return chosen


def models_of(clauses: list[Clause], limit: int = 2_000_000) -> list[int]:
    """All rows satisfying the clauses (by SAT enumeration)."""
    return sorted(outside_models(clauses, set(), limit))


# ---------------------------------------------------------------------------
# Decision tree


class Node:
    __slots__ = ("kind", "value", "no", "yes")

    def __init__(self, kind, value, no=None, yes=None):
        self.kind, self.value, self.no, self.yes = kind, value, no, yes


def certificate(clauses: list[Clause], words: list[int]) -> Node:
    """Split on coordinates until a clause is falsified or a word is fixed."""
    index = {w: j for j, w in enumerate(words)}
    full_mask = (1 << N) - 1
    sys.setrecursionlimit(10_000)

    def build(pos: int, neg: int, live: list[int]) -> Node:
        # `live`: the clauses not yet satisfied by the partial assignment.
        rest = []
        best_unit = None
        score = [0.0] * N
        for k in live:
            clause = clauses[k]
            if any((pos if b else neg) >> i & 1 for i, b in clause):
                continue
            free = [(i, b) for i, b in clause if not (pos | neg) >> i & 1]
            if not free:
                return Node("reject", k)
            rest.append(k)
            if len(free) == 1 and best_unit is None:
                best_unit = free[0][0]
            for i, _ in free:
                score[i] += 2.0 ** -len(free)
        if pos | neg == full_mask:
            return Node("accept", index[pos])
        if best_unit is None:
            free_coords = [i for i in range(N) if not (pos | neg) >> i & 1]
            best_unit = max(free_coords, key=lambda i: (score[i], -i))
        bit = 1 << best_unit
        return Node("split", best_unit, build(pos, neg | bit, rest), build(pos | bit, neg, rest))

    return build(0, 0, list(range(len(clauses))))


def count(node: Node) -> int:
    stack, total = [node], 0
    while stack:
        n = stack.pop()
        total += 1
        if n.kind == "split":
            stack += [n.no, n.yes]
    return total


def check_tree(node: Node, clauses: list[Clause], words: list[int]) -> bool:
    """Python mirror of `Certificate.checkMask` with the identity projection."""
    stack = [(node, 0, 0)]
    while stack:
        n, pos, neg = stack.pop()
        if n.kind == "reject":
            if not all((neg if b else pos) >> i & 1 for i, b in clauses[n.value]):
                return False
        elif n.kind == "accept":
            w = words[n.value]
            if not all((pos if w >> i & 1 else neg) >> i & 1 for i in range(N)):
                return False
        else:
            bit = 1 << n.value
            stack += [(n.no, pos, neg | bit), (n.yes, pos | bit, neg)]
    return True


def term_tokens(node: Node):
    stack = [node]
    while stack:
        n = stack.pop()
        if isinstance(n, str):
            yield n
        elif n.kind == "reject":
            yield f"(.reject {n.value})"
        elif n.kind == "accept":
            yield f"(.accept {n.value})"
        elif n.kind == "ref":
            yield n.value
        else:
            yield f"(.split {n.value}"
            stack += [")", n.yes, n.no]


def split_tree(node: Node, limit: int = 400) -> list[Node]:
    """Cut the tree into pieces of at most about `limit` nodes. Returns the pieces in an order
    where each refers only to earlier ones (by a `ref` node naming `fullCertificate<k>`); the
    last piece is the root."""
    pieces: list[Node] = []

    def visit(n: Node) -> tuple[Node, int]:
        if n.kind != "split":
            return n, 1
        no, a = visit(n.no)
        yes, b = visit(n.yes)
        out, size = Node("split", n.value, no, yes), a + b + 1
        if size > limit:
            pieces.append(out)
            return Node("ref", f"fullCertificate{len(pieces) - 1}"), 1
        return out, size

    root, _ = visit(node)
    if root.kind == "ref":
        return pieces
    return pieces + [root]


def tree_lines(tree: Node) -> list[str]:
    lines, line = [], "  "
    for tok in term_tokens(tree):
        piece = tok if tok == ")" or line.endswith("(") or line == "  " else " " + tok
        if len(line) + len(piece) > 100:
            lines.append(line.rstrip())
            line = "    " + piece.lstrip()
        else:
            line += piece
    lines.append(line)
    return lines


# ---------------------------------------------------------------------------
# Lean output


def wrap(items: list[str], indent: str, width: int = 100) -> list[str]:
    lines, line = [], indent
    for k, item in enumerate(items):
        piece = item + ("," if k < len(items) - 1 else "]")
        if len(line) + len(piece) + 1 > width:
            lines.append(line.rstrip())
            line = indent
        line += piece + " "
    lines.append(line.rstrip())
    return lines


def render(module: str, title: str, clauses: list[Clause], words: list[int], tree: Node,
           command: str) -> str:
    k, m = len(clauses), len(words)
    clause_items = ["[" + ", ".join(f"({i}, {'true' if b else 'false'})" for i, b in c) + "]"
                    for c in clauses]
    out = [
        "/-",
        "Copyright (c) 2026 David R. MacIver. All rights reserved.",
        "Released under Apache 2.0 license as described in the file LICENSE.",
        "Authors: David R. MacIver",
        "-/",
        "module",
        "",
        "public import Mathlib.Data.List.GetD",
        "public import TopologyByExample.Slices.Sparse",
        "",
        "/-!",
        f"# {title}",
        "",
        f"The {k} clauses of `fullClauses` over the 32 finite T₀ coordinates are satisfied by exactly",
        f"{m} rows, those of `allowedWords` (bit `i` is coordinate `i`). A decision tree on the",
        "coordinates (`fullCertificate`), checked by `decide +kernel`, shows that every row",
        "satisfying the clauses is one of them (`exists_eq_allowedRows`).",
        "",
        f"GENERATED by `{command}`,",
        "where `F` is the frontier report of the allowed rows. Do not edit by hand: change the",
        "generator and regenerate.",
        "",
        "The generator was written by Claude (Anthropic's AI model) working under the direction of",
        "David R. MacIver, who reviews it and is responsible for it.",
        "-/",
        "",
        "@[expose] public section",
        "",
        f"namespace TopologyByExample.FinitePoset.{module}",
        "",
        "open Slices.Sparse",
        "",
        "/-- The clauses of the cover, over the 32 coordinates. -/",
        "def fullClauses : List (List (Literal 32)) :=",
    ]
    lines = wrap(clause_items, "  ")
    lines[0] = "  [" + lines[0][2:]
    out += lines
    # Words in chunks of CHUNK, so that the kernel finds word `j` in about
    # `m / CHUNK + CHUNK` list steps rather than `j`.
    chunks = [words[a:a + CHUNK] for a in range(0, len(words), CHUNK)]
    for c, chunk in enumerate(chunks):
        out += ["", f"/-- Words {CHUNK * c} to {CHUNK * c + len(chunk) - 1} of the allowed rows. -/",
                f"def allowedWords{c} : List ℕ :="]
        lines = wrap([str(w) for w in chunk], "  ")
        lines[0] = "  [" + lines[0][2:]
        out += lines
    out += ["", f"/-- The words of the rows allowed by the clauses, in chunks of {CHUNK}: bit `i` of",
            "a word is coordinate `i`. -/", "def allowedWords : List (List ℕ) :="]
    lines = wrap([f"allowedWords{c}" for c in range(len(chunks))], "  ")
    lines[0] = "  [" + lines[0][2:]
    out += lines
    out += [
        "",
        "/-- The allowed rows. -/",
        f"def allowedRows (j : Fin {m}) : Slices.Row 32 := fun i ↦",
        f"  ((allowedWords.getD (j / {CHUNK}) []).getD (j % {CHUNK}) 0).testBit i",
        "",
        "/-- The clauses, indexed. -/",
        f"def clauseAt (j : Fin {k}) : List (Literal 32) := fullClauses.getD j []",
        "",
    ]
    pieces = split_tree(tree)
    for c, piece in enumerate(pieces[:-1]):
        out += [f"/-- Part {c} of the decision tree `fullCertificate`. -/",
                f"def fullCertificate{c} : Certificate 32 {m} {k} :="]
        out += tree_lines(piece)
        out.append("")
    out += ["/-- The decision tree covering the models of the clauses. -/",
            f"def fullCertificate : Certificate 32 {m} {k} :="]
    out += tree_lines(pieces[-1])
    out += [
        "",
        "theorem fullCertificate_check :",
        "    fullCertificate.checkMask id allowedRows clauseAt 0 0 = true := by",
        "  decide +kernel",
        "",
        f"theorem fullClauses_length : fullClauses.length = {k} := by decide +kernel",
        "",
        "/-- Every row satisfying the clauses of `fullClauses` is one of the allowed rows. -/",
        "theorem exists_eq_allowedRows (r : Slices.Row 32)",
        "    (hr : ∀ cl ∈ fullClauses, Satisfies cl r) : ∃ j, r = allowedRows j := by",
        "  refine Certificate.coversMask id allowedRows clauseAt fullCertificate",
        "    fullCertificate_check r fun j ↦ hr _ ?_",
        "  have hj : j.val < fullClauses.length := by rw [fullClauses_length]; exact j.isLt",
        "  rw [clauseAt, List.getD_eq_getElem _ _ hj]",
        "  exact List.getElem_mem hj",
        "",
        f"end TopologyByExample.FinitePoset.{module}",
        "",
    ]
    return "\n".join(out)


# ---------------------------------------------------------------------------


def cost_function(proved: list[Clause], content: ContentTheory | None):
    proved_sets = [set(c) for c in proved]
    cache: dict[Clause, float] = {}

    def cost(clause: Clause) -> float:
        if clause not in cache:
            s = set(clause)
            if any(p <= s for p in proved_sets):
                cache[clause] = 0.001 * len(clause)
            elif content is not None and content.entails(clause):
                cache[clause] = 0.2 * len(clause)
            else:
                cache[clause] = float(len(clause)) ** 2
        return cache[clause]

    return cost


def classify(clause: Clause, lean: list[Clause], easy: list[Clause],
             content: ContentTheory | None) -> str:
    if any(subsumes(c, clause) for c in lean):
        return "lean"
    if any(subsumes(c, clause) for c in easy):
        return "easy"
    if content is not None and content.entails(clause):
        return "content"
    return "open"


def run(target: list[int], lean: list[Clause], easy: list[Clause], max_length: int,
        content: ContentTheory | None, log=print) -> dict:
    t0 = time.time()
    tset = set(target)
    fixed = [c for c in lean + easy if all(satisfies(w, c) for w in target)]
    if len(fixed) != len(lean + easy):
        log(f"  warning: {len(lean + easy) - len(fixed)} proved clauses exclude target rows")
    implicates = prime_implicates(target, max_length)
    log(f"  {len(implicates)} prime implicates of length <= {max_length} "
        f"({time.time() - t0:.1f}s)")
    candidates = list(dict.fromkeys(fixed + implicates))
    cost = cost_function(lean + easy, content)
    chosen = lazy_cover(target, candidates, cost, log=log)
    chosen.sort(key=lambda c: (len(c), c))
    assert not outside_models(chosen, tset, 1)
    assert all(satisfies(w, c) for w in target for c in chosen)
    tree = certificate(chosen, target)
    assert check_tree(tree, chosen, target)
    kinds = [classify(c, lean, easy, content) for c in chosen]
    cuts = [cut(c, [d for d in chosen if d != c]) if kind in ("content", "open") else None
            for c, kind in zip(chosen, kinds)]
    return {
        "target_rows": len(target),
        "prime_implicates": len(implicates),
        "cover": [{"clause": [("" if b else "~") + PROPERTIES[i] for i, b in c],
                   "text": show(c), "kind": kind,
                   **({"rows_cut": n} if n is not None else {})}
                  for c, kind, n in zip(chosen, kinds, cuts)],
        "cover_size": len(chosen),
        "kinds": {k: kinds.count(k) for k in ("lean", "easy", "content", "open")},
        "certificate_nodes": count(tree),
        "seconds": round(time.time() - t0, 1),
        "_chosen": chosen,
        "_tree": tree,
    }


def cut(clause: Clause, others: list[Clause], limit: int = 1_000_000) -> int:
    """The rows satisfying `others` and violating `clause`: those it alone excludes."""
    units = [((i, not b),) for i, b in clause]
    return len(outside_models(others + units, set(), limit))


WIP = ROOT / "lean" / "TopologyByExample" / "Wip"
FINAL_COMMAND = "uv run tools/gen_finite_t0_upper_bound_full.py --final --frontier F"


def render_final(main_rows: int, relaxed_rows: int) -> str:
    out = [
        "/-",
        "Copyright (c) 2026 David R. MacIver. All rights reserved.",
        "Released under Apache 2.0 license as described in the file LICENSE.",
        "Authors: David R. MacIver",
        "-/",
        "module",
        "",
        "public import TopologyByExample.Wip.FiniteT0FullUpperBound",
        "public import TopologyByExample.Wip.FiniteT0FullUpperBoundRelaxed",
        "public import TopologyByExample.Wip.FiniteT0FullUpperBoundRules",
        "",
        "/-!",
        "# Upper bounds for the 32-coordinate finite T₀ rows",
        "",
        "Every clause of the cover `FullUpperBound.fullClauses` contains the clause of a proved rule",
        "(`provedClauses`) or of the Hurewicz rule (`hurewiczClause`), checked by evaluation. Every",
        "realised row satisfies those clauses, so, given `FiniteHurewiczAcyclic`, every realised row",
        f"is one of the {main_rows} allowed rows (`ncard_realisedRows_le_of_hurewicz`). Without it,",
        "the clauses of the cover that need only the proved rules",
        f"(`FullUpperBoundRelaxed.fullClauses`) bound the realised rows by {relaxed_rows}",
        "(`ncard_realisedRows_le`).",
        "",
        "## Main results",
        "",
        "* `TopologyByExample.FinitePoset.FullUpperBound.ncard_realisedRows_le_of_hurewicz`",
        "* `TopologyByExample.FinitePoset.FullUpperBound.ncard_realisedRows_le`",
        "",
        f"GENERATED by `{FINAL_COMMAND}`,",
        "where `F` is the frontier report of the allowed rows. Do not edit by hand: change the",
        "generator and regenerate.",
        "",
        "The generator was written by Claude (Anthropic's AI model) working under the direction of",
        "David R. MacIver, who reviews it and is responsible for it.",
        "-/",
        "",
        "@[expose] public section",
        "",
        "namespace TopologyByExample.FinitePoset.FullUpperBound",
        "",
        "open Slices.Sparse",
        "",
        "theorem fullClauses_covered :",
        "    fullClauses.all (coveredBy (hurewiczClause :: provedClauses)) = true := by",
        "  decide +kernel",
        "",
        "theorem relaxedClauses_covered :",
        "    FullUpperBoundRelaxed.fullClauses.all (coveredBy provedClauses) = true := by",
        "  decide +kernel",
        "",
        "/-- Given the Hurewicz input, every realised row satisfies every clause of the cover. -/",
        "theorem satisfies_fullClauses (h : FiniteHurewiczAcyclic.{0}) {r : Slices.Row 32}",
        "    (hr : r ∈ realisedRows) : ∀ cl ∈ fullClauses, Satisfies cl r := by",
        "  have hs : ∀ c ∈ hurewiczClause :: provedClauses, ∀ r ∈ realisedRows, Satisfies c r := by",
        "    intro c hc",
        "    rcases List.mem_cons.mp hc with rfl | hc",
        "    · exact hurewiczClause_sound h",
        "    · exact provedClauses_sound c hc",
        "  exact fun cl hcl ↦ coveredBy_sound hs (List.all_eq_true.mp fullClauses_covered cl hcl) r hr",
        "",
        "/-- **Upper bound, given Hurewicz.** If every acyclic simply connected finite T₀ space is",
        f"aspherical, at most {main_rows} rows of the 32 values are realised by finite T₀ spaces. -/",
        "theorem ncard_realisedRows_le_of_hurewicz (h : FiniteHurewiczAcyclic.{0}) :",
        f"    realisedRows.ncard ≤ {main_rows} :=",
        "  Slices.Sparse.ncard_le_of_cover _ allowedRows fun r hr ↦",
        "    exists_eq_allowedRows r (satisfies_fullClauses h hr)",
        "",
        f"/-- **Unconditional upper bound.** At most {relaxed_rows} rows of the 32 values are",
        "realised by finite T₀ spaces. -/",
        f"theorem ncard_realisedRows_le : realisedRows.ncard ≤ {relaxed_rows} :=",
        "  Slices.Sparse.ncard_le_of_cover _ FullUpperBoundRelaxed.allowedRows fun r hr ↦",
        "    FullUpperBoundRelaxed.exists_eq_allowedRows r fun cl hcl ↦",
        "      coveredBy_sound provedClauses_sound",
        "        (List.all_eq_true.mp relaxedClauses_covered cl hcl) r hr",
        "",
        "assert_standard_axioms ncard_realisedRows_le_of_hurewicz",
        "assert_standard_axioms ncard_realisedRows_le",
        "",
        "end TopologyByExample.FinitePoset.FullUpperBound",
        "",
    ]
    return "\n".join(out)


def final(frontier: Path, export: Path | None, max_length: int, check: bool) -> None:
    """Cover the allowed rows by clauses of proved and Hurewicz rules; write the three modules."""
    if export is None:
        import tempfile

        with tempfile.TemporaryDirectory() as tmp:
            export = Path(tmp) / "rules.json"
            export_rules(export)
            plain, conditional = load_rule_groups(export)
    else:
        plain, conditional = load_rule_groups(export)
    target, _ = load_frontier(frontier)
    implicates = prime_implicates(target, max_length)
    valid = [c for c in plain + conditional if all(satisfies(w, c) for w in target)]
    if len(valid) != len(plain + conditional):
        sys.exit("a Lean rule excludes an allowed row")
    candidates = list(dict.fromkeys(valid + implicates))
    plain_sets = [set(c) for c in plain]
    all_sets = [set(c) for c in plain + conditional]

    def covered(clause: Clause, sets) -> bool:
        return any(p <= set(clause) for p in sets)

    def cost(clause: Clause) -> float:
        if covered(clause, plain_sets):
            return 0.001 * len(clause)
        if covered(clause, all_sets):
            return 0.01 * len(clause)
        return float(len(clause)) ** 2

    chosen = sorted(lazy_cover(target, candidates, cost, log=print), key=lambda c: (len(c), c))
    missing = [c for c in chosen if not covered(c, all_sets)]
    if missing:
        sys.exit("clauses not covered by a Lean rule: " + "; ".join(map(show, missing)))
    relaxed = [c for c in chosen if covered(c, plain_sets)]
    relaxed_rows = models_of(relaxed)
    print(f"cover {len(chosen)} clauses, {len(target)} rows; without Hurewicz "
          f"{len(relaxed)} clauses, {len(relaxed_rows)} rows")
    outputs = {}
    for module, clauses, rows, title in (
            ("FullUpperBound", chosen, target,
             "Clause cover of the allowed 32-coordinate finite T₀ rows"),
            ("FullUpperBoundRelaxed", relaxed, relaxed_rows,
             "Clause cover of the 32-coordinate rows allowed by the unconditional rules")):
        tree = certificate(clauses, rows)
        assert check_tree(tree, clauses, rows)
        outputs[WIP / f"FiniteT0{module}.lean"] = render(module, title, clauses, rows, tree,
                                                        FINAL_COMMAND)
    outputs[WIP / "FiniteT0FullUpperBoundFinal.lean"] = render_final(len(target), len(relaxed_rows))
    for path, text in outputs.items():
        if check:
            if not path.exists() or path.read_text(encoding="utf-8") != text:
                sys.exit(f"{path.relative_to(ROOT)} is out of date")
        else:
            path.write_text(text, encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--final", action="store_true",
                        help="write FiniteT0FullUpperBound{,Relaxed,Final}.lean from --frontier, "
                        "using the rules of Wip/FiniteT0FullUpperBoundRules.lean")
    parser.add_argument("--check", action="store_true",
                        help="with --final: fail if the modules are out of date")
    parser.add_argument("--target", choices=("allowed", "lean"))
    parser.add_argument("--frontier", type=Path, help="frontier report (for --target allowed)")
    parser.add_argument("--lean-rules", type=Path,
                        help="a Lean rule export (with --final: default, run Lean to export "
                        "`ruleExport`)")
    parser.add_argument("--max-length", type=int, default=5)
    parser.add_argument("--without-easy", action="store_true",
                        help="leave out the clauses of EASY (proved material: the Lean export only)")
    parser.add_argument("--no-content", action="store_true",
                        help="do not consult the content implications (faster)")
    parser.add_argument("--lean-output", type=Path, help="write the Lean certificate module here")
    parser.add_argument("--module", default="FullUpperBound",
                        help="namespace suffix of the Lean module")
    parser.add_argument("--report", type=Path, help="write a JSON report here")
    args = parser.parse_args()
    if args.final:
        if args.frontier is None:
            parser.error("--final needs --frontier")
        final(args.frontier, args.lean_rules, args.max_length, args.check)
        return
    if args.target is None or args.lean_rules is None:
        parser.error("--target and --lean-rules are required without --final")

    lean = [c for _, c in load_lean_clauses(args.lean_rules)]
    easy = [] if args.without_easy else [c for _, c in easy_clauses()]
    content = None if args.no_content else ContentTheory()
    if args.target == "allowed":
        if args.frontier is None:
            parser.error("--target allowed needs --frontier")
        target, witnessed = load_frontier(args.frontier)
    else:
        theory = ContentTheory(lean + easy)
        target = theory.models()
        theory.close()
        witnessed = []
    print(f"target: {len(target)} rows")
    result = run(target, lean, easy, args.max_length, content)
    chosen, tree = result.pop("_chosen"), result.pop("_tree")
    if witnessed:
        result["witnessed_rows"] = len(witnessed)
    print(f"cover: {result['cover_size']} clauses {result['kinds']}, "
          f"certificate {result['certificate_nodes']} nodes, {result['seconds']}s")
    for item in result["cover"]:
        if item["kind"] in ("content", "open"):
            print(f"  [{item['kind']}] {item['text']}  (alone excludes {item['rows_cut']} rows)")
    if args.lean_output:
        command = ("uv run tools/gen_finite_t0_upper_bound_full.py --target "
                   f"{args.target} --frontier F")
        title = ("Clause cover of the allowed 32-coordinate finite T₀ rows"
                 if args.target == "allowed" else
                 "Clause cover of the 32-coordinate rows allowed by proved rules")
        args.lean_output.write_text(render(args.module, title, chosen, target, tree, command),
                                    encoding="utf-8")
    if args.report:
        args.report.write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n")
    if content is not None:
        content.close()


if __name__ == "__main__":
    main()
