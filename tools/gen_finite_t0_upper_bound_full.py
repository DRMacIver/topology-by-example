"""Finite T₀ upper bound full data and checks."""

from __future__ import annotations

import argparse
import heapq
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
    for i, m in enumerate(column_masks(words)):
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


def column_masks(rows: list[int]) -> list[int]:
    """For each coordinate, the set of the rows where it holds: bit j for ``rows[j]``. (Each is
    read from its binary digits, in time linear in the rows; adding the bits up one at a time
    is quadratic.)"""
    return [int("".join("1" if w >> i & 1 else "0" for w in reversed(rows)) or "0", 2)
            for i in range(N)]


def lazy_cover(target: list[int], candidates: list[Clause], cost, *, seed: int = 0,
               batch: int = 4000, log=print) -> list[Clause]:
    """A weighted greedy cover with reverse delete whose models are exactly `target`."""
    tset = set(target)
    rng = random.Random(seed)
    sample = {w ^ (1 << i) for w in target for i in range(N)} - tset
    sample |= {rng.getrandbits(N) for _ in range(20_000)} - tset
    chosen: list[Clause] = []
    rounds = 0
    # The sampled rows, each with its bit in the masks below. The cover depends only on how many
    # rows a clause excludes, not on their order, so the rows of a later round take the next bits
    # and the masks are extended, not rebuilt.
    rows = sorted(sample)
    costs = [cost(c) for c in candidates]
    try:
        from topology_by_example._query import lazy_cover_round as _native_cover_round
    except ImportError:
        _native_cover_round = None
    cand_tuples = [[(i, bool(p)) for i, p in c] for c in candidates] if _native_cover_round is not None else None
    masks = None if _native_cover_round is not None else column_masks(rows)
    while True:
        rounds += 1
        if _native_cover_round is not None:
            picked = _native_cover_round(rows, cand_tuples, costs, N)
        else:
            full = (1 << len(rows)) - 1
            false_of = {}
            for i, m in enumerate(masks):
                false_of[(i, True)] = full ^ m
                false_of[(i, False)] = m

            def excl(clause: Clause, full: int = full, false_of: dict = false_of) -> int:
                m = full
                for lit in clause:
                    m &= false_of[lit]
                return m

            ex = [excl(c) for c in candidates]
            rem = full
            picked = []
            heap = [(-(m.bit_count() / costs[j]), j) for j, m in enumerate(ex) if m]
            heap = [entry for entry in heap if entry[0] < 0]
            heapq.heapify(heap)
            while rem:
                while heap:
                    stale, best = heap[0]
                    gain = (ex[best] & rem).bit_count()
                    if not gain:
                        heapq.heappop(heap)
                    elif -(gain / costs[best]) == stale:
                        break
                    else:
                        heapq.heapreplace(heap, (-(gain / costs[best]), best))
                else:
                    raise ValueError("a sampled row is excluded by no candidate clause; "
                                     "raise --max-length")
                heapq.heappop(heap)
                picked.append(best)
                rem &= ~ex[best]
            for j in sorted(picked, key=lambda j: -costs[j]):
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
        new = sorted(set(extra) - sample)
        sample.update(new)
        if _native_cover_round is None:
            for i, m in enumerate(column_masks(new)):
                masks[i] |= m << len(rows)
        rows += new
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


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--target", choices=("allowed", "lean"))
    parser.add_argument("--frontier", type=Path, help="frontier report (for --target allowed)")
    parser.add_argument("--lean-rules", type=Path, help="JSON export of the compiled rules")
    parser.add_argument("--max-length", type=int, default=5)
    parser.add_argument("--without-easy", action="store_true",
                        help="leave out the clauses of EASY (proved material: the Lean export only)")
    parser.add_argument("--no-content", action="store_true",
                        help="do not consult the content implications (faster)")
    parser.add_argument("--report", type=Path, help="write a JSON report here")
    args = parser.parse_args()
    if args.target is None or args.lean_rules is None:
        parser.error("--target and --lean-rules are required")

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
    result.pop("_chosen")
    result.pop("_tree")
    if witnessed:
        result["witnessed_rows"] = len(witnessed)
    print(f"cover: {result['cover_size']} clauses {result['kinds']}, "
          f"certificate {result['certificate_nodes']} nodes, {result['seconds']}s")
    for item in result["cover"]:
        if item["kind"] in ("content", "open"):
            print(f"  [{item['kind']}] {item['text']}  (alone excludes {item['rows_cut']} rows)")
    if args.report:
        args.report.write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n")
    if content is not None:
        content.close()


if __name__ == "__main__":
    main()
