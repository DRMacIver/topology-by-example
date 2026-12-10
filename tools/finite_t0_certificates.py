"""Search-tree certificates for the map properties of finite T₀ spaces.

A finite T₀ space is a finite poset (open sets are upper sets); continuous self-maps are the
order-preserving maps and homeomorphisms are the order automorphisms. This tool produces the
certificates replayed by the Lean checker in
`lean/TopologyByExample/Slices/FiniteT0/MapSearch.lean`, using exactly the same propagation, and
reports their sizes.

A poset on points 0..n-1 is given by `downs`: bit i of `downs[j]` is set iff i <= j. A search
state is a list of domains, one bit mask per point; a map f is *in* a state when bit f(x) of
the domain of x is set for every x.

One propagation sweep (in Lean each step is a few products of block matrices,
`MapSearch.matMul`, over the whole state at once):

1. up step: for all comparable `x <= y`, `D[y] &= upClosure(D[x])`, with the closures of the
   current state;
2. down step, on the result: for all `x <= y`, `D[x] &= downClosure(D[y])`;
3. in strict mode (order automorphisms), on the result: for each point y, remove from `D[y]`
   the single points of the domains of the other points whose domain is a single point, and
   the points comparable with the single point `v` of the domain of each point `x`
   incomparable with `y`.

Propagation repeats sweeps until nothing changes, or `FUEL` sweeps; at a leaf the Lean checker
stops as soon as the leaf's condition holds. The fixpoints are those of propagation along the
covering pairs, so the certificates do not depend on these choices. The certificate is a list
of tokens read in preorder: `0` (propagation has emptied a domain), `1 j` (every domain is
the single point of the listed map number j, given as its list of images), `2 x v` (split:
first the state with the domain of x cut down to {v}, then the state with v removed from it).

Uses:

* `fpp`: no fixed-point-free monotone map. A monotone f with x <= f(x) or f(x) <= x has a
  fixed point (iterate), so the initial domain of x is the set of points incomparable with x.
  When the property fails, the search finds an explicit fixed-point-free monotone map.
* `aut`: strict mode from the points with as many points below and above (automorphisms
  preserve these counts); the accepted maps are the order automorphisms, and the tree proves
  there are no others.
* `hfpp`: strict mode from the incomparable points of the same counts (an automorphism moves
  no point up or down without fixing it).

`--lean` prints the problem, the tokens and a checking `example`; `--theorems` prints a poset
code (`lean/TopologyByExample/Slices/FiniteT0/Code.lean`), relabelled along a linear extension if
needed, with the theorems of `Slices/FiniteT0/MapSearchCode.lean` about it.

`measure` writes the measurements for the study's hard posets to
`work/finite-poset-study/lean-maps-measurements.md`.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass, field
import json
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).parent))
from finite_poset_search import beat_core, bits, covers, upper_sets  # noqa: E402

sys.set_int_max_str_digits(0)  # the encoded states of large posets are long numerals

Order = tuple[int, ...]
FUEL = 64
ROOT = Path(__file__).parents[1]
STUDY = ROOT / "work" / "finite-poset-study"


# ---------------------------------------------------------------- propagation (mirrors Lean)

@dataclass
class Stats:
    """Work counters. `ops` approximates kernel work: operations on numerals in the Lean
    checker, where a state is one number made of `n` blocks of `n` bits."""

    nodes: int = 0
    fails: int = 0
    accepts: int = 0
    depth: int = 0
    sweeps: int = 0
    ops: int = 0


def encode(blocks, n: int) -> int:
    """The number whose block `i` (bits `i * n` to `i * n + n - 1`) is `blocks[i]`."""
    return sum(m << (i * n) for i, m in enumerate(blocks))


@dataclass
class Poset:
    downs: Order
    ups: Order = field(init=False)
    edges: list[tuple[int, int]] = field(init=False)
    full: int = field(init=False)

    def __post_init__(self) -> None:
        self.ups = upper_sets(self.downs)
        self.edges = [(i, j) for i, j in covers(self.downs)]
        self.full = (1 << len(self.downs)) - 1

    @property
    def n(self) -> int:
        return len(self.downs)


def or_blocks(masks: Order, s: int) -> int:
    """The union of `masks[v]` over the bits `v` of `s`."""
    out = 0
    while s:
        v = s.bit_length() - 1
        out |= masks[v]
        s ^= 1 << v
    return out


def single(s: int) -> int | None:
    """The point v if `s` is exactly the bit of v."""
    if s and not s & (s - 1):
        return s.bit_length() - 1
    return None


def narrow(p: Poset, d: list[int], closures: Order, pairs: Order) -> list[int]:
    """`D[y] &= closures[D[x]]` for all `x` in `pairs[y]` (Lean: `upStep`, `downStep`)."""
    close = [or_blocks(closures, s) for s in d]
    return [d[y] & ~or_blocks([p.full ^ c for c in close], pairs[y]) for y in range(p.n)]


def strict_step(p: Poset, d: list[int]) -> list[int]:
    """Lean: `strictStep`."""
    singles = [x for x in range(p.n) if single(d[x]) is not None]
    new = []
    for y in range(p.n):
        incomparable = p.full ^ (p.downs[y] | p.ups[y])
        rem = 0
        for x in singles:
            if x != y:
                rem |= d[x]
            if incomparable >> x & 1:
                rem |= p.ups[single(d[x])] | p.downs[single(d[x])]
        new.append(d[y] & ~rem)
    return new


def sweep(p: Poset, domains: list[int], strict: bool, stats: Stats) -> list[int]:
    stats.ops += (7 if strict else 4) * ((p.n + 3) // 4) * 4 * 6 + (8 * p.n if strict else 0)
    d = narrow(p, narrow(p, domains, p.ups, p.downs), p.downs, p.ups)
    return strict_step(p, d) if strict else d


def propagate(p: Poset, domains: list[int], strict: bool, stats: Stats,
              stop=lambda d: False) -> list[int]:
    """Lean: `Problem.propagate`; `stop` is the leaf condition."""
    for _ in range(FUEL):
        if stop(domains):
            return domains
        stats.sweeps += 1
        new = sweep(p, domains, strict, stats)
        stats.ops += 1
        if new == domains:
            return new
        domains = new
    return domains


class Counterexample(Exception):
    def __init__(self, image: Order) -> None:
        super().__init__(image)
        self.image = image


class Budget(Exception):
    pass


def search(p: Poset, domains: list[int], *, strict: bool, accept: bool,
           max_nodes: int = 10**6) -> tuple[list[int], list[Order], Stats]:
    """Build a certificate. With `accept`, surviving maps are collected and accepted;
    otherwise a surviving map raises `Counterexample`."""
    stats = Stats()
    tokens: list[int] = []
    accepted: list[Order] = []
    index: dict[Order, int] = {}

    def go(d: list[int], depth: int) -> None:
        stats.nodes += 1
        stats.depth = max(stats.depth, depth)
        if stats.nodes > max_nodes:
            raise Budget
        d = propagate(p, d, strict, stats)
        stats.ops += 2 * p.n
        if 0 in d:
            stats.fails += 1
            tokens.append(0)
            return
        pending = [x for x in range(p.n) if d[x] & (d[x] - 1)]
        if not pending:
            image = tuple(m.bit_length() - 1 for m in d)
            if not accept:
                raise Counterexample(image)
            stats.accepts += 1
            stats.ops += 2
            j = index.setdefault(image, len(accepted))
            if j == len(accepted):
                accepted.append(image)
            tokens.extend((1, j))
            return
        x = min(pending, key=lambda i: d[i].bit_count())
        v = (d[x] & -d[x]).bit_length() - 1
        tokens.extend((2, x, v))
        stats.ops += 8
        left = d.copy()
        left[x] = 1 << v
        go(left, depth + 1)
        right = d.copy()
        right[x] ^= 1 << v
        go(right, depth + 1)

    sys.setrecursionlimit(max(10000, sys.getrecursionlimit()))
    go(list(domains), 0)
    return tokens, accepted, stats


def incomparable_domains(p: Poset) -> list[int]:
    """Lean: `Problem.incomparableState`."""
    return [p.full ^ (p.downs[x] | p.ups[x]) for x in range(p.n)]


def degree_domains(p: Poset) -> list[int]:
    """The points with as many points below and above (Lean: `Problem.degreeState`)."""
    sig = [(p.downs[x].bit_count(), p.ups[x].bit_count()) for x in range(p.n)]
    return [sum(1 << v for v in range(p.n) if sig[v] == sig[x]) for x in range(p.n)]


def hfpp_domains(p: Poset) -> list[int]:
    """Lean: `Problem.hfppState`."""
    return [a & b for a, b in zip(degree_domains(p), incomparable_domains(p), strict=True)]


def fpp_certificate(p: Poset, **kw) -> tuple[list[int], Stats]:
    tokens, _, stats = search(p, incomparable_domains(p), strict=False, accept=False, **kw)
    return tokens, stats


def hfpp_certificate(p: Poset, **kw) -> tuple[list[int], Stats]:
    tokens, _, stats = search(p, hfpp_domains(p), strict=True, accept=False, **kw)
    return tokens, stats


def aut_certificate(p: Poset, *, full_domains: bool = False,
                    **kw) -> tuple[list[int], list[Order], Stats]:
    start = [p.full] * p.n if full_domains else degree_domains(p)
    return search(p, start, strict=True, accept=True, **kw)


def fixed_point_free_map(p: Poset) -> Order | None:
    try:
        fpp_certificate(p)
    except Counterexample as found:
        return found.image
    return None


# ---------------------------------------------------------------- independent replay

def replay(p: Poset, domains: list[int], tokens: list[int], accepted: list[Order],
           strict: bool) -> bool:
    """Replay a certificate as the Lean checker does (a test of the emitter)."""
    pos = 0
    scratch = Stats()

    def go(d: list[int]) -> bool:
        nonlocal pos
        if pos >= len(tokens):
            return False
        t = tokens[pos]
        pos += 1
        if t == 0:
            return 0 in propagate(p, d, strict, scratch, stop=lambda e: 0 in e)
        if t == 1:
            j = tokens[pos]
            pos += 1
            if j >= len(accepted):
                return False
            target = [1 << accepted[j][i] for i in range(p.n)]
            return propagate(p, d, strict, scratch, stop=lambda e: e == target) == target
        if t == 2:
            x, v = tokens[pos], tokens[pos + 1]
            pos += 2
            if x >= p.n:
                return False
            d = propagate(p, d, strict, scratch)
            left, right = d.copy(), d.copy()
            left[x] &= 1 << v
            right[x] &= ~(1 << v)
            return go(left) and go(right)
        return False

    return go(list(domains)) and pos == len(tokens)


def is_monotone(p: Poset, image: Order) -> bool:
    return all(p.downs[image[j]] >> image[i] & 1
               for j in range(p.n) for i in bits(p.downs[j]))


def is_automorphism(p: Poset, image: Order) -> bool:
    return (sorted(image) == list(range(p.n))
            and all((p.downs[j] >> i & 1) == (p.downs[image[j]] >> image[i] & 1)
                    for i in range(p.n) for j in range(p.n)))


# ---------------------------------------------------------------- posets

def from_covers(n: int, pairs) -> Order:
    lower = [1 << i for i in range(n)]
    for i, j in pairs:
        lower[j] |= 1 << i
    changed = True
    while changed:
        changed = False
        for j in range(n):
            new = lower[j]
            for i in bits(lower[j] ^ (1 << j)):
                new |= lower[i]
            if new != lower[j]:
                lower[j] = new
                changed = True
    return tuple(lower)


def restrict(order: Order, points: int) -> Order:
    kept = list(bits(points))
    return tuple(sum(1 << a for a, x in enumerate(kept) if order[y] >> x & 1) for y in kept)


def core(order: Order) -> Order:
    return restrict(order, beat_core((1 << len(order)) - 1, order, upper_sets(order)))


def witness(file: str, name: str) -> Order:
    data = json.loads((STUDY / file).read_text())
    for w in data["witnesses"]:
        if w["name"] == name:
            return from_covers(w["n"], w["covers"])
    raise KeyError(name)


def construction(name: str) -> Order:
    import finite_poset_constructions as fc
    return fc.build(name) if name in fc.RECIPES else fc._named(name)


# ---------------------------------------------------------------- Lean output

def lean_problem(p: Poset, *, strict: bool, accepted: list[Order] = (), name: str = "P") -> str:
    """A `MapSearch.Problem` definition."""
    edges = ", ".join(f"({x}, {y})" for x, y in p.edges)
    acc = ", ".join("[" + ", ".join(map(str, g)) + "]" for g in accepted)
    return (f"/-- The search problem `{name}`. -/\ndef {name} : Problem where\n"
            f"  n := {p.n}\n"
            f"  downs := {encode(p.downs, p.n)}\n"
            f"  ups := {encode(p.ups, p.n)}\n"
            f"  edges := [{edges}]\n"
            f"  strict := {'true' if strict else 'false'}\n"
            f"  accepted := [{acc}]\n"
            f"  fuel := {FUEL}\n")


def lean_tokens(tokens: list[int]) -> str:
    return "[" + ", ".join(map(str, tokens)) + "]"


def wrap_lean(src: str, width: int = 100) -> str:
    """Break long lines of generated Lean after commas, indenting continuations by four
    spaces more than the line (numerals are never split)."""
    out = []
    for line in src.split("\n"):
        indent = " " * (len(line) - len(line.lstrip()) + 4)
        while len(line) > width:
            cut = line.rfind(", ", 0, width - 1)
            if cut <= len(indent):
                break
            out.append(line[:cut + 1])
            line = indent + line[cut + 2:]
        out.append(line)
    return "\n".join(out)


def lean_certificate(p: Poset, kind: str, name: str = "P") -> str:
    """Lean source for a certificate: a problem, its tokens and the checking `example`."""
    if kind == "fpp":
        tokens, _ = fpp_certificate(p)
        return (lean_problem(p, strict=False, name=name) + f"\n/-- The certificate of `{name}`. -/\ndef {name}Tokens : List ℕ := "
                f"{lean_tokens(tokens)}\n\nexample : {name}.run {name}.incomparableState "
                f"{name}Tokens = true := by decide +kernel\n")
    if kind == "hfpp":
        tokens, _ = hfpp_certificate(p)
        return (lean_problem(p, strict=True, name=name) + f"\n/-- The certificate of `{name}`. -/\ndef {name}Tokens : List ℕ := "
                f"{lean_tokens(tokens)}\n\nexample : {name}.run {name}.hfppState "
                f"{name}Tokens = true := by decide +kernel\n")
    if kind == "aut":
        tokens, accepted, _ = aut_certificate(p)
        return (lean_problem(p, strict=True, accepted=accepted, name=name)
                + f"\n/-- The certificate of `{name}`. -/\ndef {name}Tokens : List ℕ := {lean_tokens(tokens)}\n\n"
                f"example : {name}.run {name}.degreeState {name}Tokens = true := by decide +kernel\n")
    raise ValueError(kind)


def linear_extension(order: Order) -> Order:
    """Relabel the points along a linear extension (by the number of points below), as poset
    codes require; an order already so labelled is returned unchanged."""
    n = len(order)
    if all(order[j] < 1 << (j + 1) for j in range(n)):
        return tuple(order)
    perm = sorted(range(n), key=lambda x: (order[x].bit_count(), x))
    new = {old: i for i, old in enumerate(perm)}
    return tuple(sum(1 << new[i] for i in range(n) if order[old] >> i & 1) for old in perm)


def lean_code(p: Poset, name: str) -> str:
    """A poset code for `p`, whose labels must be a linear extension."""
    assert all(p.downs[j] < 1 << (j + 1) for j in range(p.n)), "relabel with linear_extension"
    rows = ", ".join(map(str, p.downs))
    return (f"/-- The poset code of `{name}`. -/\n"
            f"def {name}Code : Code := ⟨[{rows}], by decide +kernel⟩\n")


def lean_theorems(order: Order, kind: str, name: str = "P") -> str:
    """Lean source proving a map property of the poset, or its negation, for its code.

    `fpp`: the fixed-point property; `hfpp`: the fixed-point property for automorphisms;
    `aut`: rigidity and commutation of the automorphisms (and the fixed-point property for
    automorphisms, from the listed automorphisms)."""
    p = Poset(linear_extension(order))
    head = lean_code(p, name)
    match_line = f"theorem {name}_matches : {name}.Matches {name}Code = true := by decide +kernel\n"
    space = f"{name}Code.Space"
    if kind == "fpp":
        try:
            tokens, _ = fpp_certificate(p)
        except Counterexample as found:
            g = lean_tokens(list(found.image))
            return (head + "\n" + lean_problem(p, strict=False, name=name) + "\n" + match_line
                    + f"\ntheorem {name}_not_fpp : ¬OrderFixedPointProperty {space} :=\n"
                    f"  Code.not_orderFixedPointProperty_of_isFreeMap {name}_matches (g := {g})\n"
                    f"    (by decide +kernel)\n")
        return (head + "\n" + lean_problem(p, strict=False, name=name) + "\n" + match_line
                + f"\n/-- The certificate of `{name}`. -/\ndef {name}Tokens : List ℕ := {lean_tokens(tokens)}\n"
                f"\ntheorem {name}_fpp : OrderFixedPointProperty {space} :=\n"
                f"  Code.orderFixedPointProperty_of_run {name}_matches (tokens := {name}Tokens)\n"
                f"    (by decide +kernel) rfl rfl\n")
    if kind == "hfpp":
        try:
            tokens, _ = hfpp_certificate(p)
        except Counterexample as found:
            g = lean_tokens(list(found.image))
            return (head + "\n" + lean_problem(p, strict=True, name=name) + "\n" + match_line
                    + f"\ntheorem {name}_not_hfpp : ¬OrderAutomorphismFixedPointProperty {space} "
                    f":=\n  Code.not_orderAutomorphismFixedPointProperty_of_isAutMap {name}_matches"
                    f"\n    (g := {g}) (by decide +kernel) (by decide +kernel)\n")
        return (head + "\n" + lean_problem(p, strict=True, name=name) + "\n" + match_line
                + f"\n/-- The certificate of `{name}`. -/\ndef {name}Tokens : List ℕ := {lean_tokens(tokens)}\n"
                f"\ntheorem {name}_hfpp : OrderAutomorphismFixedPointProperty {space} :=\n"
                f"  Code.orderAutomorphismFixedPointProperty_of_run {name}_matches "
                f"(tokens := {name}Tokens)\n    (by decide +kernel) rfl rfl\n")
    if kind != "aut":
        raise ValueError(kind)
    tokens, accepted, _ = aut_certificate(p)
    out = (head + "\n" + lean_problem(p, strict=True, accepted=accepted, name=name) + "\n"
           + match_line + f"\ntheorem {name}_run : {name}.run {name}.degreeState "
           f"{name}Tokens = true := by\n  decide +kernel\n")
    out = out.replace(match_line, match_line + f"\n/-- The certificate of `{name}`. -/\ndef {name}Tokens : List ℕ := "
                      f"{lean_tokens(tokens)}\n")
    ident = tuple(range(p.n))
    moving = [g for g in accepted if g != ident]
    if not moving:
        out += (f"\ntheorem {name}_rigid : OrderRigid {space} :=\n"
                f"  Code.orderRigid_of_run {name}_matches {name}_run rfl (by decide +kernel)\n")
    else:
        out += (f"\ntheorem {name}_not_rigid : ¬OrderRigid {space} :=\n"
                f"  Code.not_orderRigid_of_isAutMap {name}_matches (g := {lean_tokens(list(moving[0]))})"
                f"\n    (by decide +kernel) (by decide +kernel)\n")
    pair = next(((g, k) for g in accepted for k in accepted
                 if any(g[k[i]] != k[g[i]] for i in range(p.n))), None)
    if pair is None:
        out += (f"\ntheorem {name}_commute : OrderAutomorphismsCommute {space} :=\n"
                f"  Code.orderAutomorphismsCommute_of_run {name}_matches {name}_run rfl "
                f"(by decide +kernel)\n")
    else:
        out += (f"\ntheorem {name}_not_commute : ¬OrderAutomorphismsCommute {space} :=\n"
                f"  Code.not_orderAutomorphismsCommute_of_isAutMap {name}_matches\n"
                f"    (g := {lean_tokens(list(pair[0]))}) (k := {lean_tokens(list(pair[1]))})\n"
                f"    (by decide +kernel) (by decide +kernel) (by decide +kernel)\n")
    free = next((g for g in accepted if all(g[i] != i for i in range(p.n))), None)
    if free is None:
        out += (f"\ntheorem {name}_hfpp : OrderAutomorphismFixedPointProperty {space} :=\n"
                f"  Code.orderAutomorphismFixedPointProperty_of_run_accepted {name}_matches "
                f"{name}_run rfl\n    (by decide +kernel)\n")
    else:
        out += (f"\ntheorem {name}_not_hfpp : ¬OrderAutomorphismFixedPointProperty {space} :=\n"
                f"  Code.not_orderAutomorphismFixedPointProperty_of_isAutMap {name}_matches\n"
                f"    (g := {lean_tokens(list(free))}) (by decide +kernel) (by decide +kernel)\n")
    return out


# ---------------------------------------------------------------- measurements

def measure_one(label: str, order: Order, kind: str, max_nodes: int) -> dict:
    p = Poset(order)
    start = time.perf_counter()
    row: dict = {"poset": label, "n": p.n, "kind": kind, "edges": len(p.edges)}
    try:
        if kind == "fpp":
            tokens, stats = fpp_certificate(p, max_nodes=max_nodes)
            row["result"] = "FPP"
        elif kind == "hfpp":
            tokens, stats = hfpp_certificate(p, max_nodes=max_nodes)
            row["result"] = "homeo-FPP"
        elif kind == "aut-full":
            tokens, accepted, stats = aut_certificate(p, max_nodes=max_nodes, full_domains=True)
            row["result"] = f"|Aut| = {len(accepted)}"
        else:
            tokens, accepted, stats = aut_certificate(p, max_nodes=max_nodes)
            row["result"] = f"|Aut| = {len(accepted)}"
        row.update(nodes=stats.nodes, fails=stats.fails, accepts=stats.accepts,
                   depth=stats.depth, sweeps=stats.sweeps, ops=stats.ops,
                   tokens=len(tokens))
    except Counterexample as found:
        row["result"] = f"counterexample {list(found.image)}"
    except Budget:
        row["result"] = f"over {max_nodes} nodes"
    row["seconds"] = round(time.perf_counter() - start, 2)
    return row


def measurement_targets() -> list[tuple[str, Order, str]]:
    import finite_poset_constructions as fc
    circle = construction("circle-model")
    targets = [
        ("circle model", circle, "fpp"),
        ("S(S(circle model)) (gap 1)", witness("gap1-witness.json",
                                                "double-suspension-circle-model-gap1"), "fpp"),
        ("projective-plane face poset", construction("projective-plane-faces-plus-beat-point"),
         "fpp-core"),
        ("z3-trial-dimension-one", fc.stored_base("z3-trial-dimension-one"), "fpp-core"),
        ("decorated suspension", construction("decorated-suspension"), "fpp-core"),
        ("decorated suspension + beat point", construction("decorated-suspension-plus-beat-point"),
         "fpp-core"),
        ("rigid projective plane (reverse faces)",
         fc.build({"op": "reverse-face-poset", "complex": "rigid-projective-plane"}), "fpp-core"),
        ("second rigid projective plane (reverse faces)",
         fc.build({"op": "reverse-face-poset", "complex": "rigid-projective-plane-2"}), "fpp-core"),
    ]
    out = []
    for label, order, kind in targets:
        if kind == "fpp-core":
            c = core(order)
            out.append((f"core of {label} ({len(order)} pts)", c, "fpp"))
        else:
            out.append((label, order, kind))
    out.append(("circle model", circle, "aut"))
    out.append(("circle model", circle, "hfpp"))
    out.append(("decorated-circle-model gap2 (rigid)",
                witness("decoration-witnesses.json", "decorated-circle-model-figure-2-gap2"), "aut"))
    for name in ("rigid-projective-plane-decorated-doubled", "rigid-projective-plane-doubled",
                 "rigid-projective-planes-distinct", "decorated-suspension-decorated-doubled"):
        order = witness("gap13-16-witnesses.json", name)
        out.append((name, order, "aut"))
    big = construction("tripled-suspension-and-tripled-bicycle")
    out.append(("tripled-suspension-and-tripled-bicycle", big, "aut"))
    out.append(("tripled-suspension-and-tripled-bicycle", big, "hfpp"))
    return out


def measure(max_nodes: int, output: Path | None) -> list[dict]:
    rows = []
    for label, order, kind in measurement_targets():
        row = measure_one(label, order, kind, max_nodes)
        print(json.dumps(row), file=sys.stderr)
        rows.append(row)
    if output:
        keys = ("poset", "n", "edges", "kind", "result", "nodes", "fails", "accepts", "depth",
                "sweeps", "ops", "tokens", "seconds")
        lines = ["| " + " | ".join(keys) + " |", "|" + "---|" * len(keys)]
        for r in rows:
            lines.append("| " + " | ".join(str(r.get(k, "")) for k in keys) + " |")
        output.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return rows


# ---------------------------------------------------------------- command line

def load(spec: str) -> Order:
    """A construction name of `finite_poset_constructions.py`, `stored:<base>`,
    `reverse-faces:<complex>`, `faces:<complex>`, `recipe:<JSON recipe term>`, `file.json:name` (a witness under
    work/finite-poset-study), or `core:` followed by a spec (its beat-point core)."""
    import finite_poset_constructions as fc
    if spec.startswith("core:"):
        return core(load(spec[5:]))
    if spec.startswith("stored:"):
        return fc.stored_base(spec[7:])
    if spec.startswith("reverse-faces:"):
        return fc.build({"op": "reverse-face-poset", "complex": spec[14:]})
    if spec.startswith("faces:"):
        return fc.build({"op": "face-poset", "complex": spec[6:]})
    if spec.startswith("recipe:"):
        return fc.build(json.loads(spec[7:]))
    if ":" in spec:
        file, name = spec.split(":", 1)
        return witness(file, name)
    return construction(spec)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = parser.add_subparsers(dest="command", required=True)
    m = sub.add_parser("measure", help="measure the study's hard posets")
    m.add_argument("--max-nodes", type=int, default=200000)
    m.add_argument("--output", "-o", type=Path, help="write a markdown table here")
    for name in ("fpp", "hfpp", "aut"):
        c = sub.add_parser(name, help=f"emit a {name} certificate")
        c.add_argument("poset", help="construction name, file.json:witness, or core:<spec>")
        c.add_argument("--lean", action="store_true", help="emit Lean source instead of JSON")
        c.add_argument("--name", default="P", help="name of the Lean problem")
        c.add_argument("--theorems", action="store_true",
                       help="emit a poset code and the Lean theorems about it")
    args = parser.parse_args()
    if args.command == "measure":
        measure(args.max_nodes, args.output)
        return
    if args.theorems:
        print(wrap_lean(lean_theorems(load(args.poset), args.command, args.name)), end="")
        return
    p = Poset(load(args.poset))
    try:
        if args.lean:
            print(wrap_lean(lean_certificate(p, args.command, args.name)), end="")
            return
        out: dict = {"n": p.n, "downs": list(p.downs), "edges": [list(e) for e in p.edges],
                     "fuel": FUEL}
        if args.command == "aut":
            tokens, accepted, stats = aut_certificate(p)
            out["accepted"] = [list(a) for a in accepted]
        elif args.command == "fpp":
            tokens, stats = fpp_certificate(p)
        else:
            tokens, stats = hfpp_certificate(p)
        out["tokens"] = tokens
        out["stats"] = stats.__dict__
        print(json.dumps(out))
    except Counterexample as found:
        print(json.dumps({"n": p.n, "counterexample": list(found.image)}))


if __name__ == "__main__":
    main()
