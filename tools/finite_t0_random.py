"""Random finite T₀ spaces evaluated against the witness reducer's best table.

The 32-property finite T₀ study has a witness poset for each of its 2,260 allowed rows, and
`finite_t0_reduce.py` shrinks them. This tool tests whether spaces realising rows are denser at
mid sizes (10–200 points) than the hand constructions suggest: it draws random posets from
several generators, evaluates each (its beat core, and sometimes the raw sample and its weak
core) with the reducer's `Evaluator` against the current best table, and records what it finds
in its own files. It never writes the reducer's files.

Generators (`GENERATORS`; each takes a `random.Random` and returns a poset and its parameters):

* `graded`: random graded posets, a number of layers with random widths and a cover
  probability between consecutive layers (optionally a skip probability), optionally made
  connected by adding covers between components.
* `lm`: face posets of Linial–Meshulam random 2-complexes: a complete or random 1-skeleton on n
  vertices with each triangle (whose edges are present) added with probability p = n^−α. The face
  poset of a simplicial complex is a finite model of it (McCord).
* `surface`: a random triangulated surface (sphere, projective plane, torus, connected sums,
  randomised by stellar subdivisions and edge flips), with some triangles removed and some
  random triangles added; its face poset.
* `presentation`: random presentations with 2–3 generators and 1–3 cyclically reduced relators of
  length 3–12, made into finite spaces by `finite_poset_constructions.presentation_complex`.
* `combo`: random combinations of small pieces (crowns, spheres, the 4-, 11- and 14-point
  circles, the projective plane, small outputs of the other generators) by products, wedges,
  joins (ordinal sums), non-Hausdorff suspensions, disjoint unions, duals and the decoration
  operators of `finite_poset_constructions` (beat points, maximal points, semiregularisation).

Commands, from the repository root (`W=work/finite-poset-study`):

    uv run tools/finite_t0_random.py sample --jobs 4 [--hours H] [--mix graded=1,lm=1,...]
    uv run tools/finite_t0_random.py report [--top 10]
    uv run tools/finite_t0_random.py scan-pending          # small cancellation over the reducer's pool
    uv run tools/finite_t0_random.py verify [--max-n N]     # recheck improvements with the study's evaluator
    uv run tools/finite_t0_random.py resolve-pending [--sat S] [--minutes M]   # long budgets on our pool
    uv run tools/finite_t0_random.py smoke                  # a few samples per generator, no files

State: `$W/RAND-hits.json` (improvements over the best table, and rows realised by fully
evaluated samples), `$W/RAND-pending.json` (samples matching a row and smaller than its best,
with unknown coordinates), `$W/RAND-stats.json` (counts per generator and size band, the mix
history, the next sample index), `$W/RAND-log.jsonl`. All written atomically by the main
process; `sample` resumes from the stored index and stops cleanly on SIGINT or SIGTERM.
Nothing here is certified in Lean.
"""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict
from itertools import combinations
import json
import math
import os
from pathlib import Path
import random
import signal
import sys
import time

sys.path.insert(0, str(Path(__file__).parent))
if __name__ == "__main__":
    sys.modules.setdefault("finite_t0_random", sys.modules[__name__])

import finite_poset_constructions as fc  # noqa: E402
import finite_t0_reduce as R  # noqa: E402
from finite_poset_search import PROPERTIES, Order, bits, upper_sets  # noqa: E402

STUDY = R.STUDY
HITS = STUDY / "RAND-hits.json"
PENDING = STUDY / "RAND-pending.json"
STATS = STUDY / "RAND-stats.json"
LOG = STUDY / "RAND-log.jsonl"
BANDS = ((0, 9), (10, 25), (26, 50), (51, 100), (101, 200), (201, 10**9))


def band(n: int) -> str:
    for lo, hi in BANDS:
        if lo <= n <= hi:
            return f"{lo}-{hi}" if hi < 10**9 else f"{lo}+"
    return "?"


# ---------------------------------------------------------------- poset helpers

def close_relabel(lower: list[int]) -> Order:
    """Transitive closure of generating lower sets (bit i of row j: i < j generated), then a
    relabelling along a linear extension."""
    n = len(lower)
    pairs = [(i, j) for j in range(n) for i in bits(lower[j]) if i != j]
    return fc.relabel(R.from_covers(n, pairs))


def ordinal_sum(a: Order, b: Order) -> Order:
    """The join: every point of `a` below every point of `b` (order complex = the join)."""
    n = len(a)
    whole = (1 << n) - 1
    return tuple(a) + tuple(row << n | whole for row in b)


def dual(a: Order) -> Order:
    return fc.relabel(upper_sets(a))


def crown(k: int) -> Order:
    """The circle with k minimal and k maximal points (k ≥ 2)."""
    return tuple([1 << i for i in range(k)] +
                 [1 << (k + i) | 1 << i | 1 << ((i + 1) % k) for i in range(k)])


def sphere(d: int) -> Order:
    """The minimal finite model of Sᵈ: d + 1 non-Hausdorff suspensions of the empty space."""
    out: Order = ()
    for _ in range(d + 1):
        out = fc.suspension(out)
    return out


def beat_core(down: Order) -> Order:
    up = upper_sets(down)
    return R.restrict(down, R.beat_core_mask((1 << len(down)) - 1, down, up, linear=True))


def weak_core(down: Order) -> Order:
    up = upper_sets(down)
    beat = R.beat_core_mask((1 << len(down)) - 1, down, up, linear=True)
    return R.restrict(down, R.weak_core_mask(beat, down, up, linear=True))


def is_connected(down: Order) -> bool:
    return len(down) > 0 and len(R.components(down)) == 1


def make_connected(down: Order, rng: random.Random) -> Order:
    """Join components by adding a relation between a point of one and a point of another."""
    down = tuple(down)
    while True:
        comps = R.components(down)
        if len(comps) <= 1:
            return down
        a, b = rng.sample(comps, 2)
        x = rng.choice(list(bits(a)))
        y = rng.choice(list(bits(b)))
        lower = list(down)
        if x < y:
            lower[y] |= 1 << x
        else:
            lower[x] |= 1 << y
        down = close_relabel(lower)


# ---------------------------------------------------------------- generators

def gen_graded(rng: random.Random, max_points: int = 200) -> tuple[Order, dict]:
    layers = rng.randint(2, 6)
    wmax = rng.randint(2, max(2, min(20, max_points // layers)))
    widths = [rng.randint(1, wmax) for _ in range(layers)]
    p = rng.choice([0.15, 0.25, 0.35, 0.5, 0.7])
    skip = rng.choice([0.0, 0.0, 0.05, 0.15])
    connect = rng.random() < 0.8
    start = [0]
    for w in widths:
        start.append(start[-1] + w)
    n = start[-1]
    lower = [1 << i for i in range(n)]
    for li in range(1, layers):
        for y in range(start[li], start[li + 1]):
            below = [x for x in range(start[li - 1], start[li]) if rng.random() < p]
            if not below and rng.random() < 0.9:
                below = [rng.randrange(start[li - 1], start[li])]
            for x in below:
                lower[y] |= 1 << x
            if skip and li >= 2:
                for x in range(0, start[li - 1]):
                    if rng.random() < skip:
                        lower[y] |= 1 << x
    down = close_relabel(lower)
    if connect:
        down = make_connected(down, rng)
    return down, {"layers": layers, "widths": widths, "p": p, "skip": skip, "connect": connect}


def gen_lm(rng: random.Random, max_points: int = 200) -> tuple[Order, dict]:
    n = rng.randint(5, 11)
    complete = rng.random() < 0.6
    q = 1.0 if complete else rng.choice([0.4, 0.6, 0.8])
    alpha = rng.choice([0.3, 0.45, 0.6, 0.75, 0.9, 1.1])
    p = n ** (-alpha)
    edges = [e for e in combinations(range(n), 2) if rng.random() < q]
    eset = set(edges)
    tris = [t for t in combinations(range(n), 3)
            if {(t[0], t[1]), (t[0], t[2]), (t[1], t[2])} <= eset and rng.random() < p]
    facets = [(v,) for v in range(n)] + edges + tris
    down = fc.face_poset(facets)
    reverse = rng.random() < 0.3
    if reverse:
        down = dual(down)
    return down, {"n": n, "q": q, "alpha": alpha, "p": round(p, 4), "triangles": len(tris),
                  "edges": len(edges), "reverse": reverse}


# Small triangulated surfaces (facets).
TETRA = [(0, 1, 2), (0, 1, 3), (0, 2, 3), (1, 2, 3)]
RP2_6 = list(fc.PROJECTIVE_PLANE)
TORUS_7 = [(0, 1, 3), (1, 3, 4), (1, 2, 4), (2, 4, 5), (0, 2, 5), (0, 3, 5), (3, 4, 6), (4, 6, 0),
           (4, 5, 0), (5, 0, 1), (5, 6, 1), (3, 6, 1)]


def _renumber(facets):
    vs = sorted({v for f in facets for v in f})
    m = {v: i for i, v in enumerate(vs)}
    return [tuple(sorted(m[v] for v in f)) for f in facets]


def connected_sum(a, b, rng: random.Random):
    a = _renumber(a)
    b = _renumber(b)
    ta = rng.choice(a)
    tb = rng.choice(b)
    na = 1 + max(v for f in a for v in f)
    perm = list(ta)
    rng.shuffle(perm)
    m = {}
    k = na
    for v in sorted({v for f in b for v in f}):
        if v in tb:
            m[v] = perm[tb.index(v)]
        else:
            m[v] = k
            k += 1
    out = [f for f in a if f != ta] + [tuple(sorted(m[v] for v in f)) for f in b if f != tb]
    return out


def stellar(facets, rng: random.Random):
    """Subdivide a random triangle at a new vertex."""
    t = rng.choice(facets)
    v = 1 + max(x for f in facets for x in f)
    out = [f for f in facets if f != t]
    for e in combinations(t, 2):
        out.append(tuple(sorted(e + (v,))))
    return out


def flip(facets, rng: random.Random):
    """A 2–2 move on a random interior edge, when the new edge is not already present."""
    edges = defaultdict(list)
    for f in facets:
        for e in combinations(f, 2):
            edges[e].append(f)
    cand = [e for e, fs in edges.items() if len(fs) == 2]
    if not cand:
        return facets
    e = rng.choice(cand)
    f1, f2 = edges[e]
    a = next(x for x in f1 if x not in e)
    b = next(x for x in f2 if x not in e)
    if tuple(sorted((a, b))) in edges or a == b:
        return facets
    out = [f for f in facets if f not in (f1, f2)]
    out += [tuple(sorted((a, b, e[0]))), tuple(sorted((a, b, e[1])))]
    return out


def gen_surface(rng: random.Random, max_points: int = 200) -> tuple[Order, dict]:
    base = {"S2": TETRA, "RP2": RP2_6, "T2": TORUS_7}
    parts = [rng.choice(list(base)) for _ in range(rng.choice([1, 1, 2, 2, 3]))]
    facets = list(base[parts[0]])
    for p in parts[1:]:
        facets = connected_sum(facets, base[p], rng)
    for _ in range(rng.randint(0, 6)):
        facets = stellar(facets, rng) if rng.random() < 0.4 else flip(facets, rng)
    facets = _renumber(facets)
    removed = rng.choice([0, 0, 1, 1, 2, 3])
    for _ in range(min(removed, len(facets) - 1)):
        facets.remove(rng.choice(facets))
    nv = 1 + max(v for f in facets for v in f)
    added = rng.choice([0, 1, 1, 2, 3, 4])
    have = set(facets)
    for _ in range(added):
        t = tuple(sorted(rng.sample(range(nv), 3)))
        if t not in have:
            facets.append(t)
            have.add(t)
    down = fc.face_poset(facets)
    reverse = rng.random() < 0.3
    if reverse:
        down = dual(down)
    return down, {"parts": parts, "triangles": len(facets), "removed": removed, "added": added,
                  "reverse": reverse}


def random_word(rng: random.Random, gens: int, length: int) -> list[int]:
    """A cyclically reduced word in the letters ±(i + 1)."""
    while True:
        w: list[int] = []
        while len(w) < length:
            x = rng.choice([i + 1 for i in range(gens)] + [-(i + 1) for i in range(gens)])
            if w and w[-1] == -x:
                continue
            w.append(x)
        if w[0] != -w[-1]:
            return w


def gen_presentation(rng: random.Random, max_points: int = 200) -> tuple[Order, dict]:
    gens = rng.choice([2, 2, 3])
    k = rng.choice([1, 2, 2, 3])
    while True:
        rels = [random_word(rng, gens, rng.randint(3, 12)) for _ in range(k)]
        if 4 * sum(map(len, rels)) + 1 + 3 * gens + k <= max_points:
            break
        k = max(1, k - 1)
    return fc.presentation_complex(gens, rels), {"gens": gens, "relators": rels}


def small_piece(rng: random.Random, limit: int = 40) -> tuple[Order, str]:
    from finite_t0_fpp_models import CIRCLE_ELEVEN_COVERS
    choice = rng.choice(["point", "S0", "crown", "circle-4", "circle-11", "circle-14", "S2", "S3",
                         "RP2", "Z3", "graded", "lm", "surface", "presentation", "crown"])
    if choice == "point":
        return (1,), choice
    if choice == "S0":
        return (1, 2), choice
    if choice == "crown":
        k = rng.randint(2, 5)
        return crown(k), f"crown-{k}"
    if choice == "circle-4":
        return fc.CIRCLE_4, choice
    if choice == "circle-11":
        return fc.relabel(R.from_covers(11, CIRCLE_ELEVEN_COVERS)), choice
    if choice == "circle-14":
        return fc.circle_model(), choice
    if choice == "S2":
        return sphere(2), choice
    if choice == "S3":
        return sphere(3), choice
    if choice == "RP2":
        return weak_core(fc.build({"op": "presentation", "name": "z2"})), choice
    if choice == "Z3":
        return weak_core(fc.build({"op": "presentation", "name": "z3"})), choice
    gen = GENERATORS[choice]
    for _ in range(20):
        down, _params = gen(rng, limit * 3)
        core = weak_core(down) if rng.random() < 0.7 else beat_core(down)
        if 0 < len(core) <= limit:
            return fc.relabel(core), choice
    return fc.CIRCLE_4, "circle-4"


def decorate(down: Order, rng: random.Random) -> tuple[Order, str]:
    kind = rng.choice(["beat", "beat", "maximal", "semiregular", "dual"])
    n = len(down)
    if kind == "beat":
        y = rng.randrange(n)
        copies = rng.randint(1, 3)
        up = upper_sets(down)
        above = [z for z in bits(up[y]) if z != y]
        below = rng.sample(above, min(len(above), rng.randint(0, 2)))
        return fc.add_beat_points(down, y, below, copies), f"beat({y},{copies},{below})"
    if kind == "maximal":
        pts = rng.sample(range(n), min(n, rng.randint(1, 3)))
        return fc.add_maximal_points(down, pts), f"maximal({pts})"
    if kind == "semiregular":
        return fc.semiregularise(down), "semiregularise"
    return dual(down), "dual"


def gen_combo(rng: random.Random, max_points: int = 200) -> tuple[Order, dict]:
    a, na = small_piece(rng)
    op = rng.choice(["product", "wedge", "wedge", "join", "suspension", "union", "union",
                     "decorate", "decorate"])
    term = [na]
    if op in ("product", "wedge", "join", "union"):
        b, nb = small_piece(rng)
        term.append(nb)
        if op == "product":
            if len(a) * len(b) > max_points:
                b, nb = fc.CIRCLE_4, "circle-4"
                term[-1] = nb
            down = fc.product_posets(a, b)
        elif op == "wedge":
            down = fc.wedge_posets(fc.relabel(a), fc.relabel(b))
        elif op == "join":
            down = ordinal_sum(a, b)
        else:
            down = fc.disjoint(a, b)
    elif op == "suspension":
        down = fc.suspension(a)
    else:
        down = a
    deco = []
    for _ in range(rng.choice([0, 0, 1, 1, 2]) + (1 if op == "decorate" else 0)):
        if len(down) >= max_points:
            break
        down, d = decorate(down, rng)
        deco.append(d)
    return fc.relabel(down), {"op": op, "pieces": term, "decorations": deco}


GENERATORS = {"graded": gen_graded, "lm": gen_lm, "surface": gen_surface,
              "presentation": gen_presentation, "combo": gen_combo}
DEFAULT_MIX = {"graded": 1.0, "lm": 1.0, "surface": 1.0, "presentation": 1.0, "combo": 1.0}


def draw(index: int, seed: int, mix: dict[str, float], min_points: int = 10,
         max_points: int = 200) -> tuple[str, Order, dict, int]:
    """Sample `index` of the run: (generator, poset, parameters, retries). Reproducible."""
    rng = random.Random(f"{seed}:{index}")
    names = sorted(k for k, v in mix.items() if v > 0)
    name = rng.choices(names, weights=[mix[k] for k in names])[0]
    for retry in range(50):
        down, params = GENERATORS[name](rng, max_points)
        if min_points <= len(down) <= max_points:
            return name, down, params, retry
    return name, down, params, 50


# ---------------------------------------------------------------- row classes and words

def row_values(row: str) -> dict[str, bool]:
    return {p: row[i] == "1" for i, p in enumerate(PROPERTIES)}


def row_classes(row: str) -> list[str]:
    v = row_values(row)
    out = []
    if not v["connected"]:
        out.append("disconnected")
    if v["fixed-point-property"] and not v["rationally-acyclic"]:
        out.append("fpp")
    if v["aspherical"] and not v["simply-connected"]:
        out.append("aspherical")
    if not v["torsion-free-fundamental-group"]:
        out.append("torsion-pi1")
    if not v["torsion-free-homology"]:
        out.append("torsion-homology")
    if v["acyclic"] and not v["simply-connected"]:
        out.append("acyclic-nontrivial-pi1")
    if not v["abelian-fundamental-group"]:
        out.append("nonabelian-pi1")
    if v["rigid"] and not v["size-one"]:
        out.append("rigid")
    return out or ["other"]


def describe_row(row: str) -> str:
    v = row_values(row)
    if v["empty"]:
        return "empty"
    parts = ["connected" if v["connected"] else "disconnected"]
    if v["simply-connected"]:
        parts.append("simply connected")
    else:
        g = []
        g.append("abelian" if v["abelian-fundamental-group"] else "nonabelian")
        g.append("finite" if v["finite-fundamental-group"] else "infinite")
        g.append("torsion-free" if v["torsion-free-fundamental-group"] else "with torsion")
        parts.append("π₁ " + ", ".join(g))
    parts.append("aspherical" if v["aspherical"] else "not aspherical")
    if v["acyclic"]:
        parts.append("acyclic")
    elif v["rationally-acyclic"]:
        parts.append("rationally acyclic")
    parts.append("H torsion-free" if v["torsion-free-homology"] else "torsion in H")
    if v["trivial-first-homology"] and not v["simply-connected"]:
        parts.append("H₁ = 0")
    parts.append("χ = 0" if v["euler-characteristic-zero"] else "χ ≠ 0")
    parts.append("FPP" if v["fixed-point-property"] else "no FPP")
    if v["h-space"]:
        parts.append("H-space")
    order = [p for p in ("rigid", "abelian-homeomorphism-group", "homeomorphism-fixed-point-property",
                         "normal", "completely-normal", "semiregular", "extremally-disconnected",
                         "dim-at-most-one", "hereditarily-connected", "hyperconnected",
                         "ultraconnected", "biconnected", "has-dispersion-point",
                         "almost-discrete", "uniquely-homogeneous") if v[p]]
    text = ", ".join(parts)
    if order:
        text += "; " + ", ".join(order)
    return text


# ---------------------------------------------------------------- the best table

def load_best() -> tuple[dict[int, tuple], dict[int, int]]:
    """(row -> key, row -> points) from the reducer's table (read-only) merged with our hits."""
    out = json.loads(R.OUT.read_text())
    keys = {}
    sizes = {}
    for rec in out["witnesses"]:
        r = R.string_row(rec["row"])
        keys[r] = R.record_key(rec)
        sizes[r] = rec["n"]
    for path in (HITS, STUDY / "RAND-resolved.json"):
        try:
            hits = json.loads(path.read_text())
        except Exception:
            hits = {}
        for rstr, entries in hits.get("improvements", {}).items():
            r = R.string_row(rstr)
            for e in entries:
                k = (e["n"], e["relations"], tuple(tuple(p) for p in e["encoding"]))
                if k < keys.get(r, R.NO_WITNESS):
                    keys[r] = k
                    sizes[r] = e["n"]
    return keys, sizes


def load_index() -> R.CoreIndex:
    try:
        return R.CoreIndex.from_json(json.loads((STUDY / "RED-index.json").read_text()))
    except Exception:
        return R.CoreIndex()


# ---------------------------------------------------------------- evaluation

class SampleTimeout(Exception):
    pass


def _cpu_alarm(signum, frame):
    raise SampleTimeout()


def sampling_settings() -> R.Settings:
    return R.Settings(sat_short=2.0, sat_long=10.0, aut_short=5.0, aut_long=20.0, group_seconds=3.0,
                      propagation_nodes=2000, propagation_max_points=150)


class Sampler:
    """One worker's state: an Evaluator against the best table, refreshed periodically."""

    def __init__(self, allowed: list[int], refresh: float = 300.0, cpu_budget: float = 60.0,
                 full_fraction: float = 0.03) -> None:
        self.allowed = allowed
        self.refresh = refresh
        self.cpu_budget = cpu_budget
        self.full_fraction = full_fraction
        self.loaded = 0.0
        self.reload()
        signal.signal(signal.SIGVTALRM, _cpu_alarm)

    def reload(self) -> None:
        self.best_key, self.best_n = load_best()
        self.reducer_n = load_best_reducer_only()[1]
        self.index = load_index()
        self.reset()
        self.loaded = time.time()

    def reset(self) -> None:
        self.stats: dict = getattr(self, "stats", {})
        self.ev = R.Evaluator(self.allowed, self.best_key, self.index, sampling_settings(), self.stats)

    def evaluate(self, down: Order, full: bool = False,
                 sample_origin: dict | None = None) -> tuple[R.Space | None, R.Evaluator]:
        ev = self.ev if not full else R.Evaluator(self.allowed, {}, self.index, sampling_settings(), {})
        signal.setitimer(signal.ITIMER_VIRTUAL, self.cpu_budget * (3 if full else 1))
        try:
            sp = ev.evaluate(down, origin="random", sample_origin=sample_origin)
        except (SampleTimeout, R.Timeout):
            if not full:
                self.reset()
            return None, ev
        finally:
            signal.setitimer(signal.ITIMER_VIRTUAL, 0)
        if len(self.ev.cache) > 20000:
            self.reset()
        return sp, ev

    def candidates(self, down: Order, rng: random.Random) -> list[tuple[str, Order]]:
        out = []
        core = beat_core(down)
        out.append(("beat-core", core))
        wc = weak_core(down)
        if len(wc) < len(core) and len(wc) > 0:
            out.append(("weak-core", wc))
        if len(core) < len(down) and rng.random() < 0.5:
            out.append(("raw", down))
        return out

    def run_sample(self, index: int, seed: int, mix: dict, min_points: int, max_points: int) -> dict:
        if time.time() - self.loaded > self.refresh:
            self.reload()
        t0 = time.time()
        name, down, params, retries = draw(index, seed, mix, min_points, max_points)
        rng = random.Random(f"{seed}:{index}:eval")
        res = {"index": index, "generator": name, "n": len(down), "band": band(len(down)),
               "params": params, "retries": retries, "cands": [], "hits": [], "pending": [],
               "full": None}
        if not (min_points <= len(down) <= max_points):
            res["status"] = "size-rejected"
            return res
        origin = {"generator": name, "index": index, "seed": seed, "params": params,
                  "mix": mix, "min_points": min_points, "max_points": max_points}
        for kind, cand in self.candidates(down, rng):
            if len(cand) == 0:
                continue
            candidate_origin = {**origin, "candidate": kind}
            sp, ev = self.evaluate(cand, sample_origin=candidate_origin)
            status = sp.status if sp is not None else "timeout"
            res["cands"].append({"kind": kind, "n": len(cand), "status": status})
            if sp is None:
                continue
            if status == "realises":
                r = sp.row()
                old = self.best_n.get(r)
                if self.best_key.get(r, R.NO_WITNESS) > sp.key:
                    rec = R.record_of(sp, {"pass": "random", "generator": name, "index": index,
                                           "seed": seed, "candidate": kind, "params": params,
                                           "sample_n": len(down), "time": time.time()})
                    rec["old_n"] = old
                    rec["reducer_n"] = self.reducer_n.get(r)
                    res["hits"].append(rec)
                    self.best_key[r] = sp.key
                    self.best_n[r] = sp.n
            elif status == "pending":
                rows = ev.alive(sp)
                unknown = sp.unknown(PROPERTIES)
                res["pending"].append({
                    "rows": [R.row_string(r) for r in rows], "n": sp.n,
                    "relations": R.relations(sp.down), "digest": sp.digest,
                    "covers": [[lo, hi] for hi, lo in sp.canon.encoding],
                    "established": {c: list(v) for c, v in sp.est.items()},
                    "unknown": unknown,
                    "checks": {c: list(sp.checks.get(c, [])) for c in unknown},
                    "origin": candidate_origin})
        if rng.random() < self.full_fraction:
            core = beat_core(down)
            sp, _ = self.evaluate(core, full=True, sample_origin={**origin, "candidate": "beat-core"})
            if sp is not None:
                info = {"n": sp.n, "status": sp.status}
                if sp.status == "realises":
                    r = sp.row()
                    info.update(row=R.row_string(r), best_n=self.best_n.get(r))
                else:
                    info["unknown"] = sp.unknown(PROPERTIES)
                res["full"] = info
        res["seconds"] = round(time.time() - t0, 2)
        res["status"] = "done"
        return res


# ---------------------------------------------------------------- the driver

def write_json(path: Path, data) -> None:
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(data))
    os.replace(tmp, path)


def load_json(path: Path, default):
    try:
        return json.loads(path.read_text())
    except Exception:
        return default


def parse_mix(text: str | None) -> dict[str, float]:
    if not text:
        return dict(DEFAULT_MIX)
    mix = {k: 0.0 for k in GENERATORS}
    for part in text.split(","):
        k, v = part.split("=")
        if k not in GENERATORS:
            raise SystemExit(f"unknown generator {k}")
        mix[k] = float(v)
    return mix


def _worker(wid: int, counter, lock, tasks_done, results, seed: int, mix: dict, min_points: int,
            max_points: int, chunk: int, cpu_budget: float, full_fraction: float, refresh: float) -> None:
    signal.signal(signal.SIGINT, signal.SIG_IGN)
    signal.signal(signal.SIGTERM, signal.SIG_DFL)
    sampler = Sampler(R.load_allowed(), refresh=refresh, cpu_budget=cpu_budget,
                      full_fraction=full_fraction)
    while True:
        with lock:
            start = counter.value
            counter.value += chunk
        for i in range(start, start + chunk):
            try:
                res = sampler.run_sample(i, seed, mix, min_points, max_points)
            except Exception as e:  # report, keep sampling
                import traceback
                res = {"index": i, "status": "error", "error": repr(e),
                       "traceback": traceback.format_exc()[-2000:]}
                sampler.reset()
            res["check_stats"] = sampler.stats.pop("checks", {})
            sampler.stats.clear()
            results.put(res)


def empty_stats() -> dict:
    return {"next_index": 0, "seed": 1, "mix_history": [], "samples": 0,
            "by_generator": {}, "by_class": {}, "checks": {}, "full": {}, "errors": 0,
            "started": time.time(), "cpu_seconds": 0.0}


def merge_result(res: dict, hits: dict, pending: dict, stats: dict, log) -> None:
    stats["samples"] += 1
    if res["status"] == "error":
        stats["errors"] += 1
        log({"event": "error", **{k: res[k] for k in ("index", "error", "traceback")}})
        return
    g = stats["by_generator"].setdefault(res["generator"], {})
    b = g.setdefault(res["band"], {"drawn": 0, "size_rejected": 0, "candidates": 0,
                                   "status": {}, "improvements": 0, "rows_improved": [],
                                   "pending": 0, "seconds": 0.0})
    b["drawn"] += 1
    if res["status"] == "size-rejected":
        b["size_rejected"] += 1
        return
    b["seconds"] = round(b["seconds"] + res.get("seconds", 0.0), 2)
    for c in res["cands"]:
        b["candidates"] += 1
        b["status"][c["status"]] = b["status"].get(c["status"], 0) + 1
    for check, (fired, ok) in res.get("check_stats", {}).items():
        s = stats["checks"].setdefault(check, [0, 0])
        s[0] += fired
        s[1] += ok
    imp = hits.setdefault("improvements", {})
    for rec in res["hits"]:
        row = rec["row"]
        entries = imp.setdefault(row, [])
        if any(e["digest"] == rec["digest"] for e in entries):
            continue
        entries.append(rec)
        entries.sort(key=lambda e: (e["n"], e["relations"], e["encoding"]))
        del entries[3:]
        b["improvements"] += 1
        if row not in b["rows_improved"]:
            b["rows_improved"].append(row)
        for cls in row_classes(row):
            c = stats["by_class"].setdefault(cls, {"improvements": 0, "full_realised": 0})
            c["improvements"] += 1
        log({"event": "improvement", "row": row, "n": rec["n"], "old_n": rec["old_n"],
             "reducer_n": rec.get("reducer_n"), "generator": res["generator"], "index": res["index"],
             "candidate": rec["provenance"]["candidate"]})
    for e in res["pending"]:
        if e["digest"] in R.DEFERRED_DIGESTS:
            continue
        b["pending"] += 1
        for row in e["rows"]:
            cur = pending.setdefault("rows", {}).setdefault(row, [])
            if any(x["digest"] == e["digest"] for x in cur):
                continue
            cur.append({k: v for k, v in e.items() if k != "rows"})
            cur.sort(key=lambda x: (x["n"], x["relations"], x["digest"]))
            del cur[5:]
    full = res.get("full")
    if full is not None and full["status"] != "deferred":
        f = stats["full"].setdefault(res["generator"], {"evaluated": 0, "realised": 0,
                                                         "pending": 0, "ratios": []})
        f["evaluated"] += 1
        if full["status"] == "realises":
            f["realised"] += 1
            if full.get("best_n"):
                f["ratios"].append([full["n"], full["best_n"]])
                del f["ratios"][:-500]
            for cls in row_classes(full["row"]):
                c = stats["by_class"].setdefault(cls, {"improvements": 0, "full_realised": 0})
                c["full_realised"] += 1
            fr = hits.setdefault("full_realised", {})
            cur = fr.get(full["row"])
            if cur is None or full["n"] < cur["n"]:
                fr[full["row"]] = {"n": full["n"], "best_n": full.get("best_n"),
                                   "generator": res["generator"], "index": res["index"]}
        else:
            f["pending"] += 1


def sample(args) -> None:
    import multiprocessing as mp

    stats = load_json(STATS, empty_stats())
    hits = load_json(HITS, {"note": "random samples (finite_t0_random.py): improvements over the "
                                    "reducer's best table, up to three per row, in the record format of "
                                    "reduced-witnesses.json; full_realised: rows realised by fully "
                                    "evaluated samples", "improvements": {}, "full_realised": {}})
    pending = R.active_pending(load_json(PENDING, {"rows": {}}))
    mix = parse_mix(args.mix) if args.mix else (stats["mix_history"][-1]["mix"] if stats["mix_history"]
                                                 else dict(DEFAULT_MIX))
    if not stats["mix_history"] or stats["mix_history"][-1]["mix"] != mix:
        stats["mix_history"].append({"from_index": stats["next_index"], "time": time.time(), "mix": mix,
                                     "note": args.note or ""})
    seed = stats.get("seed", 1)
    log_file = LOG.open("a")

    def log(event: dict) -> None:
        event.setdefault("time", time.time())
        log_file.write(json.dumps(event) + "\n")
        log_file.flush()

    ctx = mp.get_context("fork")
    counter = ctx.Value("q", stats["next_index"])
    lock = ctx.Lock()
    results = ctx.Queue()
    procs = [ctx.Process(target=_worker, args=(w, counter, lock, None, results, seed, mix, args.min_points,
                                               args.max_points, args.chunk, args.cpu_budget,
                                               args.full_fraction, args.refresh), daemon=True)
             for w in range(args.jobs)]
    done_indices: set[int] = set()

    def save() -> None:
        # Resume after the highest index whose chunk was handed out; at most the chunks in
        # flight are skipped.
        stats["next_index"] = counter.value
        write_json(HITS, hits)
        write_json(PENDING, pending)
        write_json(STATS, stats)

    def stop(signum, frame):
        raise KeyboardInterrupt

    signal.signal(signal.SIGTERM, stop)
    signal.signal(signal.SIGINT, stop)
    log({"event": "start", "jobs": args.jobs, "mix": mix, "next_index": stats["next_index"]})
    for p in procs:
        p.start()
    deadline = time.time() + args.hours * 3600 if args.hours else float("inf")
    last_save = time.time()
    try:
        while time.time() < deadline:
            try:
                res = results.get(timeout=10)
            except Exception:
                res = None
            if res is not None:
                merge_result(res, hits, pending, stats, log)
                done_indices.add(res["index"])
            if time.time() - last_save > 60:
                save()
                last_save = time.time()
            if args.max_samples and stats["samples"] >= args.max_samples:
                break
    except KeyboardInterrupt:
        print("interrupted; saving", file=sys.stderr)
    finally:
        for p in procs:
            p.terminate()
        while True:
            try:
                merge_result(results.get(timeout=0.5), hits, pending, stats, log)
            except Exception:
                break
        save()
        log({"event": "stop", "samples": stats["samples"], "next_index": stats["next_index"]})
        log_file.close()


# ---------------------------------------------------------------- reports

def report(args) -> None:
    stats = load_json(STATS, empty_stats())
    hits = load_json(HITS, {"improvements": {}})
    pending = R.active_pending(load_json(PENDING, {"rows": {}}))
    _keys, best_n = load_best_reducer_only()
    lines = [f"samples: {stats['samples']} (errors {stats['errors']}), next index {stats['next_index']}"]
    lines.append("mix history: " + "; ".join(f"from {m['from_index']}: {m['mix']} {m.get('note', '')}"
                                             for m in stats["mix_history"]))
    lines.append("by generator and size band (drawn, candidates, statuses, improvements, rows, pending, s):")
    for g, bands in sorted(stats["by_generator"].items()):
        tot = Counter()
        for bn, b in sorted(bands.items()):
            lines.append(f"  {g:13s} {bn:8s} drawn {b['drawn']:6d} rej {b['size_rejected']:4d} cands "
                         f"{b['candidates']:6d} {b['status']} imp {b['improvements']} rows "
                         f"{len(b['rows_improved'])} pend {b['pending']} {b['seconds']:.0f}s")
            tot["drawn"] += b["drawn"]
            tot["imp"] += b["improvements"]
            tot["s"] += b["seconds"]
        lines.append(f"  {g:13s} total    drawn {tot['drawn']} improvements {tot['imp']} "
                     f"({tot['s'] / max(1, tot['drawn']):.2f} s/sample)")
    imp = hits.get("improvements", {})
    first_old: dict[str, int] = {}
    if LOG.exists():
        for line in LOG.read_text().splitlines():
            ev = json.loads(line)
            if ev.get("event") == "improvement":
                o = ev.get("reducer_n") or ev.get("old_n")
                if o is not None and ev["row"] not in first_old:
                    first_old[ev["row"]] = o
    for r in imp:
        for e in imp[r]:
            e["old_n"] = first_old.get(r, e.get("reducer_n") or e["old_n"])
    lines.append(f"rows improved over the reducer's table: {len(imp)}")
    still = [r for r in imp if imp[r][0]["n"] < (best_n.get(R.string_row(r)) or 10**9)]
    lines.append(f"  still smaller than the reducer's current best: {len(still)}")
    fewer = [r for r in imp if imp[r][0]["n"] < (imp[r][0]["old_n"] or 10**9)]
    lines.append(f"  with fewer points than the reducer's best when found: {len(fewer)}; "
                 f"points saved {sum(imp[r][0]['old_n'] - imp[r][0]['n'] for r in fewer)}")
    bands_old = Counter(band(imp[r][0]["old_n"] or 0) for r in imp)
    bands_new = Counter(band(imp[r][0]["n"]) for r in imp)
    lines.append(f"  old size bands {dict(bands_old)}; new size bands {dict(bands_new)}")
    cls = Counter(c for r in imp for c in row_classes(r))
    lines.append(f"  by row class: {dict(cls)}")
    gens = Counter(imp[r][0]["provenance"]["generator"] for r in imp)
    lines.append(f"  by generator (best entry): {dict(gens)}")
    lines.append(f"top {args.top} improvements (absolute drop; old -> new against the reducer's "
                 "best when found; current reducer best):")
    ranked = sorted(imp, key=lambda r: -((imp[r][0]["old_n"] or 0) - imp[r][0]["n"]))
    for r in ranked[:args.top]:
        e = imp[r][0]
        lines.append(f"  {e['old_n']} -> {e['n']} (reducer now {best_n.get(R.string_row(r))}) "
                     f"[{e['provenance']['generator']}/{e['provenance']['candidate']}] {r}\n"
                     f"      {describe_row(r)}")
    full = stats.get("full", {})
    for g, f in sorted(full.items()):
        ratios = [n / b for n, b in f["ratios"] if b]
        ratios.sort()
        med = ratios[len(ratios) // 2] if ratios else None
        lines.append(f"full evaluation {g}: {f['evaluated']} evaluated, {f['realised']} realised a row, "
                     f"{f['pending']} undecided; sample/best size ratio median "
                     f"{med if med is None else round(med, 2)}, at most 1: "
                     f"{sum(1 for x in ratios if x <= 1)}/{len(ratios)}")
    lines.append(f"rows realised by fully evaluated samples: {len(hits.get('full_realised', {}))}")
    lines.append("by class: " + json.dumps(stats.get("by_class", {})))
    groups: dict[str, list] = defaultdict(list)
    for row, entries in pending.get("rows", {}).items():
        for e in entries:
            groups[",".join(sorted(e["unknown"]))].append((e["n"], row, e))
    lines.append(f"pending: {len(pending.get('rows', {}))} rows")
    for key, items in sorted(groups.items(), key=lambda kv: -len(kv[1])):
        items.sort(key=lambda t: t[0])
        n, row, e = items[0]
        lines.append(f"  unknown {{{key}}}: {len(items)} entries, {len({r for _, r, _ in items})} rows; "
                     f"smallest {n} points ({e['origin']['generator']}) for {row} "
                     f"(reducer best {best_n.get(R.string_row(row))})")
    checks = stats.get("checks", {})
    lines.append("checks (fired, settled): " + ", ".join(f"{k} {v[0]}/{v[1]}"
                                                       for k, v in sorted(checks.items())))
    print("\n".join(lines))


def load_best_reducer_only() -> tuple[dict, dict]:
    out = json.loads(R.OUT.read_text())
    return ({R.string_row(rec["row"]): R.record_key(rec) for rec in out["witnesses"]},
            {R.string_row(rec["row"]): rec["n"] for rec in out["witnesses"]})


def scan_pending(args) -> None:
    """Run the small-cancellation step over the reducer's pending pool (read-only)."""
    data = R.active_pending(json.loads(R.PENDING.read_text()))
    ev = R.Evaluator(R.load_allowed(), {}, R.CoreIndex(), sampling_settings(), {})
    seen = set()
    total = fired = settled = 0
    settled_coords: Counter = Counter()
    conditions: Counter = Counter()
    for row, entries in data.get("rows", {}).items():
        for e in entries:
            if e["digest"] in seen:
                continue
            seen.add(e["digest"])
            total += 1
            down = fc.relabel(R.from_covers(e["n"], e["covers"]))
            up = upper_sets(down)
            comps = R.components(down, up)
            newly = set()
            for comp in comps:
                pr = ev.profile(R.restrict(down, comp) if len(comps) > 1 else down)
                ev.profile_homology(pr)
                try:
                    with R.time_limit(30):
                        ev.profile_pi1(pr)
                except R.Timeout:
                    pass
                before = set(pr.facts)
                ev.profile_small_cancellation(pr)
                if pr.pres is not None:
                    conditions[R.small_cancellation(pr.pres[0].gens, pr.pres[0].rels)] += 1
                newly |= set(pr.facts) - before
            if any(c in newly for c in e["unknown"]):
                settled += 1
                settled_coords.update(c for c in e["unknown"] if c in newly)
            if newly:
                fired += 1
    print(json.dumps({"pending_candidates": total, "small_cancellation_added_facts": fired,
                      "settled_an_unknown_coordinate": settled,
                      "coordinates_settled": dict(settled_coords),
                      "conditions_of_presentations": {str(k): v for k, v in conditions.items()}},
                     indent=1))


RESOLVED = STUDY / "RAND-resolved.json"


def resolve_pending(args) -> None:
    """Re-evaluate the sampling pending pool with long budgets (SAT, groups, automorphisms)
    against the current best table; results go to RAND-resolved.json (own file)."""
    pending = R.active_pending(load_json(PENDING, {"rows": {}}))
    resolved = load_json(RESOLVED, {"done": [], "improvements": {}, "still_pending": {}})
    done = set(resolved["done"])
    best_key, best_n = load_best()
    settings = R.Settings(sat_short=5.0, sat_long=args.sat, aut_short=10.0, aut_long=120.0,
                          group_seconds=args.group, propagation_nodes=20000,
                          propagation_max_points=300)
    ev = R.Evaluator(R.load_allowed(), best_key, load_index(), settings, {})
    entries = {}
    for row, es in pending.get("rows", {}).items():
        for e in es:
            entries.setdefault(e["digest"], e)
    order = sorted(entries.values(), key=lambda e: e["n"])
    stop = time.time() + args.minutes * 60
    for e in order:
        if e["digest"] in done or time.time() > stop:
            continue
        down = fc.relabel(R.from_covers(e["n"], e["covers"]))
        t0 = time.time()
        try:
            sp = ev.evaluate(down, origin="resolve", sample_origin=R.origin_of_item(e))
            status = sp.status
        except R.Timeout:
            status, sp = "timeout", None
        print(e["n"], e["unknown"], "->", status, f"{time.time() - t0:.0f}s", flush=True)
        if sp is not None and status == "realises":
            r = sp.row()
            if best_key.get(r, R.NO_WITNESS) > sp.key:
                rec = R.record_of(sp, {"pass": "random-resolved", **e["origin"]})
                rec["old_n"] = best_n.get(r)
                resolved["improvements"].setdefault(R.row_string(r), []).append(rec)
                best_key[r] = sp.key
        elif sp is not None and status == "pending":
            resolved["still_pending"][e["digest"]] = {
                "n": sp.n, "covers": e["covers"], "origin": e["origin"],
                "unknown": sp.unknown(PROPERTIES),
                "rows": [R.row_string(r) for r in ev.alive(sp)],
                "checks": {c: list(sp.checks.get(c, [])) for c in sp.unknown(PROPERTIES)}}
        resolved["done"].append(e["digest"])
        write_json(RESOLVED, resolved)


def verify(args) -> None:
    """Re-evaluate every improvement with the study's own evaluator (`finite_poset_search.evaluate`
    with a SAT search for a fixed-point-free map) and report disagreements."""
    from finite_poset_constructions import sat_fixed_point_free_map
    from finite_poset_search import evaluate
    hits = load_json(HITS, {"improvements": {}})
    checked = bad = undecided = 0
    for row, entries in sorted(hits["improvements"].items(), key=lambda kv: kv[1][0]["n"]):
        for e in entries[:1]:
            if e["n"] > args.max_n:
                continue
            t0 = time.time()
            down = R.down_of_encoding(e["n"], e["encoding"])
            try:
                v = evaluate(down, has_fixed_point_free_map=lambda o, u: sat_fixed_point_free_map(
                    o, u, seconds=args.sat))
            except TimeoutError:
                v = evaluate(down, has_fixed_point_free_map=lambda o, u: (_ for _ in ()).throw(TimeoutError()))
            checked += 1
            print(f"{row} {e['n']} points: evaluated in {time.time() - t0:.0f}s; undecided "
                  f"{[c for c in PROPERTIES if v[c] is None]}", flush=True)
            for c in PROPERTIES:
                if v[c] is None:
                    undecided += 1
                elif v[c] != e["values"][c]:
                    bad += 1
                    print("MISMATCH", row, e["n"], c, "evaluate:", v[c], "random:", e["values"][c],
                          e["evidence"][c], flush=True)
    print(f"checked {checked} improvements; {bad} mismatches; {undecided} coordinates undecided by evaluate")


def smoke(args) -> None:
    sampler = Sampler(R.load_allowed(), cpu_budget=args.cpu_budget, full_fraction=0.0)
    for g in GENERATORS:
        mix = {k: (1.0 if k == g else 0.0) for k in GENERATORS}
        for i in range(args.count):
            t0 = time.time()
            res = sampler.run_sample(i, 12345, mix, 10, 200)
            print(g, i, res["n"], [(c["kind"], c["n"], c["status"]) for c in res["cands"]],
                  len(res["hits"]), len(res["pending"]), f"{time.time() - t0:.1f}s", flush=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    p = sub.add_parser("sample")
    p.add_argument("--jobs", type=int, default=4)
    p.add_argument("--hours", type=float, default=0.0, help="stop after this long (0: until stopped)")
    p.add_argument("--max-samples", type=int, default=0)
    p.add_argument("--mix", default=None, help="e.g. graded=1,lm=2,surface=1,presentation=1,combo=1")
    p.add_argument("--note", default=None, help="why the mix changed (stored in the mix history)")
    p.add_argument("--min-points", type=int, default=10)
    p.add_argument("--max-points", type=int, default=200)
    p.add_argument("--chunk", type=int, default=5)
    p.add_argument("--cpu-budget", type=float, default=60.0, help="CPU seconds per candidate")
    p.add_argument("--full-fraction", type=float, default=0.03)
    p.add_argument("--refresh", type=float, default=300.0, help="seconds between best-table reloads")
    r = sub.add_parser("report")
    r.add_argument("--top", type=int, default=10)
    sub.add_parser("scan-pending")
    v = sub.add_parser("verify")
    v.add_argument("--max-n", type=int, default=200)
    v.add_argument("--sat", type=float, default=60.0)
    rp = sub.add_parser("resolve-pending")
    rp.add_argument("--sat", type=float, default=300.0)
    rp.add_argument("--group", type=float, default=30.0)
    rp.add_argument("--minutes", type=float, default=60.0)
    s = sub.add_parser("smoke")
    s.add_argument("--count", type=int, default=3)
    s.add_argument("--cpu-budget", type=float, default=30.0)
    args = parser.parse_args()
    {"sample": sample, "report": report, "scan-pending": scan_pending, "smoke": smoke,
     "resolve-pending": resolve_pending, "verify": verify}[args.command](args)


if __name__ == "__main__":
    main()
