"""Decorate finite T₀ witnesses by beat points to reach unwitnessed profiles.

Adding or deleting a beat point is a strong deformation retraction, so it keeps
every coordinate of `CORE_INVARIANT` (the homotopy coordinates, the components,
the H-space property and, since a finite T₀ space has the fixed-point property
exactly when its core has, the fixed-point property). The other coordinates,
`DECORATION_PROPERTIES`, are order-theoretic or depend on the automorphism
group; `decoration_values` computes them without homology. By Stong, every
finite T₀ space with a given core is obtained from that core by adding beat
points one at a time, so beat insertions and deletions from a witness reach
every space homotopy equivalent to it; the dual order and other weak
equivalences give further starting points.

For each unwitnessed row of a frontier report whose core-invariant projection
(its "key") is realized by a known witness, the search starts from witnesses
with that key (and their cores, and their duals when the dual keeps the key) and
applies decorations, recording every decoration-coordinate vector it meets:

* macros (`rigidify`): attach gadgets at points of nontrivial classes of the
  colour refinement until the refinement is discrete, optionally keeping a
  chosen automorphism by decorating whole orbits (equivariant), with gadgets
  pendant maximal points over non-maximal points (which keep semiregularity),
  chains above or chains below;
* `semiregularise`, inner twins (a point just above p and below all of p's
  strict upper set), new minimal points, and deletion of beat points;
* a randomized local search over single and orbit-wise beat insertions and
  deletions, guided by the Hamming distance to the nearest remaining target.

Every hit is recorded as a recipe (`beat-extension` of the base recipe, see
`finite_poset_constructions.beat_steps`) and re-verified by building it from the
recipe and evaluating all 32 coordinates with `full_row`, which also
cross-checks the coordinates derived by the transfer rules. Nothing here is
certified in Lean.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
from collections.abc import Callable, Iterable, Sequence
from dataclasses import dataclass, field
import json
from pathlib import Path
import random
import sys
import time

sys.path.insert(0, str(Path(__file__).parent))

from finite_poset_constructions import (  # noqa: E402
    NAMES, beat_steps, build, full_row, is_beat_point, restrict, sat_fixed_point_free_map,
)
from finite_poset_search import (  # noqa: E402
    CORE_INVARIANT, DECORATION_PROPERTIES, PROPERTIES, Order, automorphisms, bits, covers,
    decoration_values, refinement, upper_sets,
)

Vector = tuple[bool, ...]


class _Timeout(Exception):
    pass


def deadline_budget(seconds: float) -> Callable[[], None]:
    deadline = time.monotonic() + seconds

    def check() -> None:
        if time.monotonic() > deadline:
            raise _Timeout

    return check


# ---------------------------------------------------------------- decorated states

@dataclass
class State:
    """A base recipe with beat steps applied; labels as in `beat_steps`."""

    base: str
    term: object
    lower: list[int]
    alive: int
    steps: list[dict] = field(default_factory=list)

    @classmethod
    def of(cls, base: str, term: object) -> State:
        order = build(term)
        return cls(base, term, list(order), (1 << len(order)) - 1)

    @property
    def size(self) -> int:
        return self.alive.bit_count()

    def order(self) -> tuple[Order, list[int]]:
        """The live subposet and the state label of each of its points."""
        return restrict(self.lower, self.alive), list(bits(self.alive))

    def recipe(self) -> object:
        if not self.steps:
            return self.term
        return {"op": "beat-extension", "of": self.term, "steps": self.steps}

    def apply(self, steps: Sequence[dict]) -> State | None:
        """The state after `steps`, or None if one of them is not a beat step."""
        try:
            lower, alive = _continue(self.lower, self.alive, steps)
        except ValueError:
            return None
        return State(self.base, self.term, lower, alive, self.steps + list(steps))

    def up_row(self, p: int) -> int:
        return sum(1 << y for y in bits(self.alive) if self.lower[y] >> p & 1)

    def beat_points(self) -> list[int]:
        return [x for x in bits(self.alive) if is_beat_point(self.lower, self.alive, x)]

    def core_steps(self) -> list[dict]:
        """Deletions of beat points down to the core."""
        lower, alive, out = self.lower, self.alive, []
        while True:
            x = next((x for x in bits(alive) if is_beat_point(lower, alive, x)), None)
            if x is None:
                return out
            alive ^= 1 << x
            out.append({"remove": x})


def _continue(lower: list[int], alive: int, steps: Sequence[dict]) -> tuple[list[int], int]:
    """`beat_steps` started from labelled rows with dead labels."""
    if not steps:
        return lower, alive
    # beat_steps starts with every label alive, so dead labels are deleted first
    # by a pseudo-step; it reuses the same checks for the real steps.
    out = list(lower)
    for step in steps:
        out, alive = _one_step(out, alive, step)
    return out, alive


def _one_step(lower: list[int], alive: int, step: dict) -> tuple[list[int], int]:
    if "remove" in step:
        x = step["remove"]
        if not alive >> x & 1 or not is_beat_point(lower, alive, x):
            raise ValueError("not a beat point")
        return lower, alive ^ (1 << x)
    # Replay one insertion with beat_steps on the live part, keeping labels.
    rows, live = beat_steps(_masked(lower, alive), [step])
    # beat_steps saw every label as alive; dead labels have empty rows apart from themselves.
    return rows, alive | (live & ~((1 << len(lower)) - 1))


def _masked(lower: list[int], alive: int) -> tuple[int, ...]:
    """Rows with dead labels made isolated, so that beat_steps treats them as inert."""
    return tuple((row & alive) | (1 << i) if alive >> i & 1 else 1 << i for i, row in enumerate(lower))


# ---------------------------------------------------------------- moves

def insert_above(p: int, under: Iterable[int] = ()) -> dict:
    return {"above": p, "under": sorted(under)}


def insert_below(p: int, over: Iterable[int] = ()) -> dict:
    return {"below": p, "over": sorted(over)}


def chain_above(state: State, p: int, length: int) -> list[dict]:
    steps, n = [], len(state.lower)
    for k in range(length):
        steps.append(insert_above(p if k == 0 else n + k - 1))
    return steps


def chain_below(state: State, p: int, length: int) -> list[dict]:
    steps, n = [], len(state.lower)
    for k in range(length):
        steps.append(insert_below(p if k == 0 else n + k - 1))
    return steps


def map_step(step: dict, sigma: dict[int, int]) -> dict:
    """The image of an insertion step under a permutation of the old labels."""
    if "above" in step:
        return insert_above(sigma[step["above"]], (sigma[s] for s in step["under"]))
    return insert_below(sigma[step["below"]], (sigma[s] for s in step["over"]))


def orbit_steps(step: dict, sigma: dict[int, int]) -> list[dict]:
    """The insertion at every point of the orbit of its anchor under the powers of sigma.

    The insertions only relate the new points to old points, so the result does
    not depend on the order and sigma extends to an automorphism of it.
    """
    out, seen, current = [], set(), step
    while True:
        key = json.dumps(current, sort_keys=True)
        if key in seen:
            return out
        seen.add(key)
        out.append(current)
        current = map_step(current, sigma)


def strict_up(state: State, p: int) -> list[int]:
    return [y for y in bits(state.alive) if y != p and state.lower[y] >> p & 1]


def strict_down(state: State, p: int) -> list[int]:
    return [y for y in bits(state.lower[p] & state.alive) if y != p]


def upper_covers(state: State, p: int) -> list[int]:
    above = strict_up(state, p)
    return [y for y in above if not any(z != y and state.lower[y] >> z & 1 for z in above)]


def lower_covers(state: State, p: int) -> list[int]:
    below = strict_down(state, p)
    return [y for y in below if not any(z != y and state.lower[z] >> y & 1 for z in below)]


def random_step(state: State, rng: random.Random) -> dict:
    points = list(bits(state.alive))
    p = rng.choice(points)
    kind = rng.random()
    if kind < 0.5:
        above = upper_covers(state, p)
        choice = rng.random()
        under = ([] if choice < 0.4 or not above else above if choice < 0.6
                 else rng.sample(above, rng.randint(1, len(above))))
        return insert_above(p, under)
    below = lower_covers(state, p)
    choice = rng.random()
    over = ([] if choice < 0.4 or not below else below if choice < 0.6
            else rng.sample(below, rng.randint(1, len(below))))
    return insert_below(p, over)


# ---------------------------------------------------------------- evaluation

def decoration_vector(order: Order, seconds: float = 5.0) -> Vector | None:
    try:
        values = decoration_values(order, check_budget=deadline_budget(seconds))
    except _Timeout:
        return None
    return tuple(values[p] for p in DECORATION_PROPERTIES)


def state_automorphism(state: State, *, fixed_point_free: bool, rng: random.Random,
                       seconds: float = 2.0) -> dict[int, int] | None:
    """A nontrivial automorphism (fixed-point-free if asked), on state labels."""
    order, labels = state.order()
    up = upper_sets(order)
    identity = tuple(range(len(order)))
    found = []
    try:
        budget = deadline_budget(seconds)
        for g in automorphisms(order, up, fixed_point_free=fixed_point_free, check_budget=budget):
            if g != identity:
                found.append(g)
                if fixed_point_free or len(found) >= 8:
                    break
    except _Timeout:
        pass
    if not found:
        return None
    g = rng.choice(found)
    return {labels[i]: labels[g[i]] for i in range(len(order))}


def colour_classes(state: State) -> list[list[int]]:
    """Classes of the colour refinement, on state labels (an upper bound for the orbits)."""
    order, labels = state.order()
    return [[labels[i] for i in block] for block in refinement(order, upper_sets(order))]


def orbits(sigma: dict[int, int]) -> list[set[int]]:
    seen, out = set(), []
    for x in sigma:
        if x in seen:
            continue
        orbit, y = set(), x
        while y not in orbit:
            orbit.add(y)
            y = sigma[y]
        seen |= orbit
        out.append(orbit)
    return out


# ---------------------------------------------------------------- macros

GADGETS = ("pendant", "inner", "chain-above", "chain-below")


def gadget_steps(state: State, p: int, gadget: str, length: int) -> list[dict]:
    """Beat insertions marking the point p; new points get labels from len(state.lower) on.

    * ``pendant``: a new maximal point over p when p is not maximal (this keeps
      semiregularity); over a maximal p, a "flag": a point q with p' < q < p for
      a lower cover p' of p, and a pendant maximal point over q;
    * ``chain-above`` / ``chain-below``: a chain of `length` new points over
      (under) p.
    """
    n = len(state.lower)
    if gadget == "inner":
        # A point just above p, below one upper cover u of p and below p's private
        # pendants (maximal points covering only p): on a semiregular space this
        # usually keeps semiregularity, and different choices of p mark points.
        above = upper_covers(state, p)
        private = [y for y in above if not strict_up(state, y) and lower_covers(state, y) == [p]]
        others = [y for y in above if y not in private]
        if others:
            return [insert_above(p, [others[0], *private])]
        gadget = "pendant"
    if gadget == "pendant":
        if strict_up(state, p):
            return [insert_above(p)]
        below = lower_covers(state, p)
        if not below:
            return chain_above(state, p, 1)
        return [insert_above(below[0], [p]), insert_above(n)]
    if gadget == "chain-below":
        return chain_below(state, p, length)
    return chain_above(state, p, length)


def _relabel_steps(steps: list[dict], old: Callable[[int], int], n: int, offset: int) -> list[dict]:
    """Map old labels by `old` and new labels n + j to offset + j."""
    f = lambda x: offset + x - n if x >= n else old(x)
    out = []
    for step in steps:
        if "above" in step:
            out.append(insert_above(f(step["above"]), map(f, step["under"])))
        else:
            out.append(insert_below(f(step["below"]), map(f, step["over"])))
    return out


def rigidify(state: State, gadget: str, *, sigma: dict[int, int] | None = None,
             max_steps: int = 40, max_points: int = 320) -> Iterable[State]:
    """Attach gadgets at points of nontrivial refinement classes, yielding every stage.

    With `sigma`, the gadget goes on every point of the orbit of the chosen
    point, transported by the powers of sigma, so sigma extends to the new
    points and survives; a class that is a single orbit of sigma counts as
    trivial.
    """
    used: dict[int, int] = defaultdict(int)  # gadgets already attached per class
    marked: set[int] = set()
    for _ in range(max_steps):
        if state.size > max_points:
            return
        orbit_of = {}
        if sigma is not None:
            for orbit in orbits(sigma):
                for x in orbit:
                    orbit_of[x] = frozenset(orbit)
        classes = [c for c in colour_classes(state)
                   if len(c) > 1 and not (sigma is not None and set(c) == orbit_of.get(c[0]))]
        if not classes:
            return
        classes.sort(key=len, reverse=True)
        cls = classes[0]
        candidates = [p for p in cls if p not in marked]
        if gadget in ("pendant", "inner"):
            # Prefer non-maximal points of any class: a pendant over them keeps semiregularity.
            plain = [(c, [p for p in c if p not in marked and strict_up(state, p)]) for c in classes]
            cls, candidates = next(((c, ps) for c, ps in plain if ps), (cls, candidates))
        key = min(cls)
        p = (candidates or cls)[0]
        length = 1 + used[key]
        used[key] += 1
        local = gadget_steps(state, p, gadget, length)
        n = len(state.lower)
        if sigma is None:
            steps = local
            marked.add(p)
        else:
            size = len(local)
            images = [p]
            while sigma[images[-1]] != p:
                images.append(sigma[images[-1]])
            steps, power = [], dict((x, x) for x in sigma)
            for k, q in enumerate(images):
                marked.add(q)
                current = dict(power)
                steps += _relabel_steps(local, lambda x: current[x], n, n + k * size)
                power = {x: sigma[y] for x, y in power.items()}
            new_sigma = dict(sigma)
            for k in range(len(images)):
                for j in range(size):
                    new_sigma[n + k * size + j] = n + ((k + 1) % len(images)) * size + j
            sigma = new_sigma
        state = state.apply(steps)
        if state is None:
            return
        yield state


def semiregularise_steps(state: State) -> list[dict]:
    """A pendant maximal point over every non-maximal point that lacks one.

    As in `finite_poset_constructions.semiregularise`, the result is semiregular:
    every non-maximal x then lies below a maximal point covering only x and
    below some other maximal point. A point that already has such a private
    pendant and another maximal point above gets no new one (a new one would
    be a twin of the old, a symmetry).
    """
    steps = []
    for x in bits(state.alive):
        above = strict_up(state, x)
        if not above:
            continue
        maximal = [y for y in above if not strict_up(state, y)]
        private = [y for y in maximal if lower_covers(state, y) == [x]]
        if private and len(maximal) > len(private):
            continue
        steps.append(insert_above(x))
    return steps


# ---------------------------------------------------------------- the search

@dataclass
class Base:
    name: str
    term: object
    values: dict
    n: int


def key_of(values: dict) -> tuple:
    return tuple(values[p] for p in CORE_INVARIANT)


def vector_of(values: dict) -> Vector:
    return tuple(values[p] for p in DECORATION_PROPERTIES)


@dataclass
class KeySearch:
    """The search for one core-invariant key."""

    targets: set[Vector]
    rng: random.Random
    max_points: int = 320
    seconds: float = 120.0
    found: dict[Vector, State] = field(default_factory=dict)
    seen: set[Vector] = field(default_factory=set)
    evaluated: int = 0
    log: Callable[[str], None] | None = None
    # For a disconnected key, X ⊔ X has the same key as X; each newly seen
    # decoration profile is also tried doubled (the swap has no fixed point).
    double: bool = False

    def distance(self, vector: Vector | None) -> float:
        if vector is None:
            return float("inf")
        remaining = self.targets - set(self.found)
        if not remaining:
            return 0.0
        return min(sum(a != b for a, b in zip(vector, t)) for t in remaining)

    def look(self, state: State | None) -> Vector | None:
        if state is None or state.size > self.max_points:
            return None
        order, _ = state.order()
        vector = decoration_vector(order)
        self.evaluated += 1
        fresh = vector is not None and vector not in self.seen
        if vector is not None:
            self.seen.add(vector)
        if vector is not None and vector in self.targets:
            old = self.found.get(vector)
            if old is None or state.size < old.size:
                self.found[vector] = state
        if fresh and self.double and 2 * state.size <= self.max_points:
            recipe = state.recipe()
            self.look(State.of(f"[{state.base}+{len(state.steps)}]x2",
                               {"op": "disjoint-union", "of": [recipe, recipe]}))
        return vector

    def done(self) -> bool:
        return set(self.found) >= self.targets

    def run(self, bases: Sequence[State]) -> None:
        stop = time.monotonic() + self.seconds
        seeds = []
        for base in bases:
            seeds.append(base)
            core = base.apply(base.core_steps())
            if core is not None and core.steps:
                seeds.append(core)
        for seed in seeds:
            self.look(seed)
        # Macros, round-robin over the seeds.
        streams = [iter(self.macro_states(seed, stop)) for seed in seeds]
        while streams and not self.done() and time.monotonic() < stop:
            for stream in list(streams):
                state = next(stream, None)
                if state is None:
                    streams.remove(stream)
                    continue
                self.look(state)
        # Local search from the seeds and the states found so far.
        pool = seeds + list(self.found.values())
        while not self.done() and time.monotonic() < stop:
            self.walk(self.rng.choice(pool), stop)

    def macro_states(self, seed: State, stop: float) -> Iterable[State]:
        wants = self.targets - set(self.found)
        want_free = any(not v[DECORATION_PROPERTIES.index("homeomorphism-fixed-point-property")]
                        for v in wants)
        starts = [seed]
        semi = seed.apply(semiregularise_steps(seed))
        if semi is not None:
            starts.append(semi)
        for start in starts:
            yield start
            for gadget in GADGETS:
                if time.monotonic() > stop:
                    return
                last = start
                for state in rigidify(start, gadget, max_points=self.max_points):
                    last = state
                    yield state
                if gadget != "pendant" and last is not start:
                    yield last.apply(semiregularise_steps(last))
            for free in ((True, False) if want_free else (False,)):
                sigma = state_automorphism(start, fixed_point_free=free, rng=self.rng)
                if sigma is None:
                    continue
                for gadget in GADGETS:
                    if time.monotonic() > stop:
                        return
                    for state in rigidify(start, gadget, sigma=sigma, max_points=self.max_points):
                        yield state

    def walk(self, state: State, stop: float, length: int = 25, branching: int = 6) -> None:
        current, score = state, self.distance(self.look(state))
        for _ in range(length):
            if time.monotonic() > stop or self.done():
                return
            children = []
            for _ in range(branching):
                child = self.random_child(current)
                if child is None:
                    continue
                children.append((self.distance(self.look(child)), self.rng.random(), child))
            if not children:
                return
            children.sort(key=lambda c: c[:2])
            best = children[0]
            if best[0] <= score or self.rng.random() < 0.2:
                current, score = best[2], best[0]

    def random_child(self, state: State) -> State | None:
        r = self.rng.random()
        if r < 0.15:
            beats = state.beat_points()
            if beats:
                return state.apply([{"remove": self.rng.choice(beats)}])
        if r < 0.3:
            sigma = state_automorphism(state, fixed_point_free=self.rng.random() < 0.5, rng=self.rng,
                                       seconds=0.5)
            if sigma is not None:
                return state.apply(orbit_steps(random_step(state, self.rng), sigma))
        if r < 0.38:
            p = self.rng.choice(list(bits(state.alive)))
            return state.apply(chain_above(state, p, self.rng.randint(2, 4)))
        if r < 0.42:
            return state.apply(semiregularise_steps(state))
        return state.apply([random_step(state, self.rng)])


# ---------------------------------------------------------------- inputs and outputs

def frontier_rows(frontier: dict) -> tuple[list[dict], list[dict]]:
    props = frontier["properties"]
    rows = {status: [dict(zip(props, (c == "1" for c in row))) for row in profiles]
            for status, profiles in frontier["candidate_profiles"].items()}
    witnessed = rows.pop("witnessed", [])
    return witnessed, [r for status in rows.values() for r in status]


def read_bases(paths: Iterable[Path]) -> list[Base]:
    """Witnesses with every coordinate decided, one per poset.

    A witness keeps its recipe where one is recorded (or its construction name);
    otherwise its covers become a `covers` atom.
    """
    found: dict[tuple, Base] = {}
    for path in paths:
        document = json.loads(path.read_text())
        for i, w in enumerate(document.get("witnesses", [])):
            values = w.get("values", {})
            if set(values) != set(PROPERTIES) or any(values[p] is None for p in PROPERTIES):
                continue
            if w.get("covers") is None:
                continue
            name = w.get("name") or f"{path.stem}#{i}"
            term = w.get("recipe") or (name if name in NAMES else None)
            poset = (w["n"], json.dumps(sorted(map(tuple, w["covers"]))))
            if term is None:
                if poset in found:
                    continue
                term = {"op": "covers", "n": w["n"], "covers": w["covers"]}
            old = found.get(poset)
            if old is not None and not (isinstance(old.term, dict) and old.term.get("op") == "covers"):
                continue
            found[poset] = Base(name, term, values, w["n"])
    return list(found.values())


def verify(state: State, target: dict, seconds: float = 120.0) -> dict | None:
    """Rebuild from the recipe and evaluate all 32 coordinates; None unless it is the target.

    The evaluation (`evaluate` with the SAT test, then `full_row`) is given a
    time budget; TimeoutError if it runs out.
    """
    from finite_poset_search import evaluate

    recipe = state.recipe()
    order = build(recipe)
    budget = deadline_budget(seconds)
    try:
        computed = evaluate(order, check_budget=budget, has_fixed_point_free_map=lambda d, u:
                            sat_fixed_point_free_map(d, u, seconds=seconds))
    except _Timeout as error:
        raise TimeoutError("verification ran out of time") from error
    row = full_row(recipe, order, computed)
    if row["undecided"] or any(row["values"][p] != target[p] for p in PROPERTIES):
        return None
    return {"name": f"deco:{state.base}+{len(state.steps)}", "n": len(order), "covers": covers(order),
            "values": row["values"], "recipe": recipe, "source": row["source"],
            "homotopy": row["components"], "transfer_rules": row["rules"]}


# The opposite order of a finite T₀ space has the same continuous self-maps
# (order-preserving maps of P and of its opposite coincide) and the same
# homeomorphisms, so the fixed-point property, the homeomorphism fixed-point
# property, rigidity, the abelian homeomorphism group, the H-space property and
# every homotopy coordinate are unchanged; only these depend on the direction.
ORDER_SENSITIVE = ("almost-discrete", "normal", "completely-normal", "semiregular",
                   "extremally-disconnected", "dim-at-most-one", "hyperconnected", "ultraconnected")


def dual_base(base: Base) -> Base:
    """The dual order as a base with the same key.

    Only the order-sensitive coordinates are recomputed; the others are
    copied from the base (see `ORDER_SENSITIVE`).
    """
    term = {"op": "dual", "of": base.term}
    order = build(term)
    local = decoration_values(order, upper_sets(order), with_automorphisms=False)
    return Base(base.name + "|dual", term,
                {**base.values, **{p: local[p] for p in ORDER_SENSITIVE}}, len(order))


FIVE = ("rigid", "abelian-homeomorphism-group", "semiregular", "dim-at-most-one",
        "homeomorphism-fixed-point-property")


def choose_bases(bases: Sequence[Base], limit: int) -> list[Base]:
    """The smallest base of each distinct decoration profile, then the smallest others."""
    ordered = sorted(bases, key=lambda b: (b.n, len(json.dumps(b.term))))
    chosen, profiles = [], set()
    for b in ordered:
        profile = tuple(b.values[p] for p in FIVE)
        if profile not in profiles:
            profiles.add(profile)
            chosen.append(b)
    chosen = chosen[:limit]
    for b in ordered:
        if len(chosen) >= limit:
            break
        if b not in chosen:
            chosen.append(b)
    return chosen


# ---------------------------------------------------------------- component models
#
# A disconnected space is determined, for every core-invariant coordinate, by
# the homotopy data of its components: the nine coordinates and the Euler
# characteristic by the transfer rules (`definitions`), the H-space property by
# whether some component has a one-point core, and the fixed-point property is
# false. So any component may be replaced by another model with the same data,
# and a disconnected space may be doubled (X ⊔ X; the swap has no fixed point).

@dataclass
class ComponentModel:
    name: str
    term: object
    signature: str
    one_point_core: bool
    n: int
    profile: tuple  # the FIVE coordinates (None where the automorphism search timed out)
    component: object = None  # the Component (finite_poset_constructions) of the model

    def has(self, prop: str, value: bool = True) -> bool:
        return self.profile[FIVE.index(prop)] is value


def component_signature(component) -> str:
    g = component.pi1
    return json.dumps([component.homology, g.trivial, g.abelian, g.finite, g.torsion_free,
                       component.aspherical])


def _model(name: str, term: object) -> ComponentModel | None:
    from finite_poset_constructions import homotopy
    from finite_poset_search import beat_core

    try:
        components = homotopy(term)
        order = build(term)
    except (ValueError, AssertionError):
        return None
    if len(components) != 1:
        return None
    up = upper_sets(order)
    try:
        local = decoration_values(order, up, check_budget=deadline_budget(2.0))
    except _Timeout:
        local = decoration_values(order, up, with_automorphisms=False)
    core = beat_core((1 << len(order)) - 1, order, up)
    return ComponentModel(name, term, component_signature(components[0]), core.bit_count() == 1,
                          len(order), tuple(local[p] for p in FIVE), components[0])


def min_wedge(a: object, b: object) -> dict:
    """The wedge at minimal points: the dual of the wedge of the duals.

    A chain through the common minimal point lies in one piece, so the order
    complex is again the one-point union; no point gains a minimal point, so
    dimension at most one is kept (the wedge at maximal points does not keep it).
    """
    return {"op": "dual", "of": {"op": "wedge", "of": [{"op": "dual", "of": a}, {"op": "dual", "of": b}]}}


def component_models(bases: Iterable[Base], max_points: int = 160, wedge_points: int = 60,
                     suspend_points: int = 40) -> dict[str, list[ComponentModel]]:
    """Connected models indexed by the homotopy data of their single component.

    The models are the connected bases, their duals, wedges at minimal points
    of two small models of dimension at most one (new models of dimension at
    most one for wedge types), and non-Hausdorff suspensions of small models
    and of two copies of a small model.
    """
    out: dict[str, list[ComponentModel]] = defaultdict(list)
    for b in bases:
        if not b.values["connected"] or b.values["empty"] or b.n > max_points:
            continue
        for name, term in ((b.name, b.term), (b.name + "|dual", {"op": "dual", "of": b.term})):
            m = _model(name, term)
            if m is not None:
                out[m.signature].append(m)
    small = []
    for models in out.values():
        flat = [m for m in sorted(models, key=lambda m: m.n)
                if m.has("dim-at-most-one") and m.n <= wedge_points]
        small.extend(flat[:1])
    small.sort(key=lambda m: m.n)
    for i, x in enumerate(small):
        for y in small[i:]:
            m = _model(f"({x.name})v_min({y.name})", min_wedge(x.term, y.term))
            if m is not None:
                out[m.signature].append(m)
    # Suspensions of small models and of doubled small models: the swap of the
    # two suspension points composed with an automorphism without fixed points
    # (or the swap of the two copies) has no fixed point, so these give
    # connected models with fixed-point-free automorphisms.
    seeds = [m for group in list(out.values()) for m in group[:1] if m.n <= suspend_points]
    for x in seeds:
        for label, term in ((f"S({x.name})", {"op": "suspension", "of": x.term}),
                            (f"S(2x{x.name})", {"op": "suspension",
                                                "of": {"op": "disjoint-union", "of": [x.term, x.term]}})):
            m = _model(label, term)
            if m is not None:
                out[m.signature].append(m)
    for models in out.values():
        models.sort(key=lambda m: m.n)
    return out


def diverse(models: Sequence[ComponentModel], limit: int) -> list[ComponentModel]:
    """The smallest model of each distinct profile, up to `limit`."""
    chosen, seen = [], set()
    for m in models:
        if m.profile not in seen:
            seen.add(m.profile)
            chosen.append(m)
    return chosen[:limit]


def _fixed_point_property(m: ComponentModel, rationally_acyclic: bool) -> bool | None:
    """The fixed-point property of a connected model, as the evaluator decides it."""
    hfpp = m.profile[FIVE.index("homeomorphism-fixed-point-property")]
    if hfpp is None:
        return None
    if not hfpp:
        return False
    if rationally_acyclic:
        return True
    order = build(m.term)
    try:
        return not sat_fixed_point_free_map(order, upper_sets(order), seconds=10.0)
    except TimeoutError:
        return None


def connected_alternatives(base: Base, models: dict[str, list[ComponentModel]], *,
                           limit: int = 8) -> list[Base]:
    """Connected models, of any homotopy type, with the key of a connected base.

    The nine coordinates and the Euler characteristic follow from the model's
    homotopy data (`derived_values`), the H-space property from its core; the
    fixed-point property is not a homotopy invariant, so it is computed: false
    when some automorphism has no fixed point, true when rationally acyclic
    (finite-poset Lefschetz), otherwise by the SAT search for a
    fixed-point-free order-preserving map. The smallest model of each distinct
    decoration profile is kept.
    """
    from finite_poset_constructions import derived_values

    v = base.values
    if not v["connected"] or v["empty"]:
        return []
    candidates = []
    for sig, group in models.items():
        if group[0].component is None:
            continue
        derived = derived_values([group[0].component])
        if any(derived[p] != v[p] for p in derived):
            continue
        candidates += [m for m in group if m.one_point_core == v["h-space"]]
    candidates.sort(key=lambda m: m.n)
    out, profiles = [], set()
    for m in candidates:
        if m.profile in profiles or None in m.profile:
            continue
        if _fixed_point_property(m, v["rationally-acyclic"]) != v["fixed-point-property"]:
            continue
        profiles.add(m.profile)
        out.append(Base(m.name, m.term, dict(v), m.n))
        if len(out) >= limit:
            break
    return out


def union_variants(base: Base, models: dict[str, list[ComponentModel]], *,
                   max_points: int = 320) -> list[Base]:
    """Disconnected bases with the same key: components replaced by other models, and doubled."""
    from finite_poset_constructions import homotopy

    if base.values["connected"] or base.values["empty"]:
        return []
    try:
        components = homotopy(base.term)
    except Exception:
        return []
    signatures = [component_signature(c) for c in components]
    replacements = []
    if all(sig in models for sig in signatures):
        for wanted in ((), ("dim-at-most-one",), ("semiregular",), ("dim-at-most-one", "semiregular"),
                       ("rigid",), ("rigid", "dim-at-most-one"),
                       ("homeomorphism-fixed-point-property",)):
            terms, names = [], []
            for sig in signatures:
                pool = [m for m in models[sig] if all(m.has(w) for w in wanted)]
                if not pool:
                    break
                # A weakly contractible component keeps whether its core is a point.
                same = [m for m in pool if m.one_point_core == base.values["h-space"]]
                m = (same or pool)[0]
                terms.append(m.term)
                names.append(m.name)
            else:
                if (label := "+".join(names)) not in {r[0] for r in replacements}:
                    replacements.append((label, terms))
    out = []
    for label, terms in [*replacements, (base.name, None)]:
        for doubled in (False, True):
            if terms is None:
                if not doubled:
                    continue
                term = {"op": "disjoint-union", "of": [base.term, base.term]}
            else:
                term = {"op": "disjoint-union", "of": terms + terms if doubled else terms}
            name = f"[{label}]" + ("x2" if doubled else "")
            try:
                order = build(term)
            except ValueError:
                continue
            if len(order) > max_points:
                continue
            out.append(Base(name, term, dict(base.values), len(order)))
    return out


def search_key(key: tuple, targets: list[dict], bases: list[Base], *, seconds: float, seed: int,
               max_bases: int = 6, max_points: int = 320, use_duals: bool = True,
               models: dict[str, list[ComponentModel]] | None = None) -> dict:
    """Search one key; returns verified witnesses and statistics."""
    rng = random.Random(seed)
    chosen = choose_bases(bases, max_bases)
    pool = list(chosen)
    if use_duals:
        for b in chosen:
            try:
                pool.append(dual_base(b))
            except ValueError:
                pass
    if models is not None:
        for b in chosen[:3]:
            pool.extend(union_variants(b, models, max_points=max_points))
        if chosen and chosen[0].values["connected"]:
            pool.extend(connected_alternatives(chosen[0], models))
    states = []
    for b in pool:
        try:
            s = State.of(b.name, b.term)
        except ValueError:
            continue
        if s.size <= max_points:
            states.append(s)
    vectors = {vector_of(t): t for t in targets}
    search = KeySearch(set(vectors), rng, max_points=max_points, seconds=seconds,
                       double=not targets[0]["connected"] and not targets[0]["empty"])
    started = time.monotonic()
    search.run(states)
    witnesses, failures = [], []
    for vector, state in search.found.items():
        try:
            result = verify(state, vectors[vector])
        except (ValueError, TimeoutError) as error:
            result = None
            failures.append(repr(error))
        if result is None:
            failures.append(json.dumps(state.recipe())[:300])
        else:
            witnesses.append(result)
    return {"key": list(key), "targets": len(targets), "bases": [b.name for b in pool],
            "found": len(witnesses), "failures": failures, "evaluated": search.evaluated,
            "seconds": round(time.monotonic() - started, 1), "witnesses": witnesses}


def _search_job(args: tuple) -> dict:
    key, targets, bases, options = args
    try:
        return search_key(key, targets, bases, **options)
    except Exception as error:  # keep the batch going; the error is reported
        return {"key": list(key), "targets": len(targets), "found": 0, "error": repr(error),
                "witnesses": [], "failures": []}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--frontier", type=Path, required=True, help="frontier report (finite_poset_frontier.py)")
    parser.add_argument("--bases", type=Path, nargs="+", required=True,
                        help="reports whose witnesses (with recipes or covers) are decoration bases")
    parser.add_argument("--output", "-o", type=Path, required=True,
                        help="witness report to write (rewritten after every key; resumed if present)")
    parser.add_argument("--seconds", type=float, default=60.0, help="search time per key")
    parser.add_argument("--max-bases", type=int, default=6, help="bases per key (smallest recipes first)")
    parser.add_argument("--max-points", type=int, default=320)
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--seed", type=int, default=0)
    parser.add_argument("--limit-keys", type=int, help="only the first N keys (by number of targets)")
    args = parser.parse_args()

    frontier = json.loads(args.frontier.read_text())
    witnessed, unwitnessed = frontier_rows(frontier)
    previous = json.loads(args.output.read_text()) if args.output.exists() else {"witnesses": [], "keys": []}
    have = {tuple(w["values"][p] for p in PROPERTIES) for w in previous["witnesses"]}
    bases = read_bases(args.bases)
    by_key: dict[tuple, list[Base]] = defaultdict(list)
    for b in bases:
        by_key[key_of(b.values)].append(b)
    targets: dict[tuple, list[dict]] = defaultdict(list)
    for row in unwitnessed:
        if key_of(row) in by_key and tuple(row[p] for p in PROPERTIES) not in have:
            targets[key_of(row)].append(row)
    keys = sorted(targets, key=lambda k: -len(targets[k]))
    if args.limit_keys:
        keys = keys[:args.limit_keys]
    print(f"{sum(len(targets[k]) for k in keys)} target rows over {len(keys)} keys; "
          f"{len(bases)} bases", file=sys.stderr)
    models = component_models(bases)
    print(f"{sum(map(len, models.values()))} component models of {len(models)} homotopy types",
          file=sys.stderr)
    options = {"seconds": args.seconds, "max_bases": args.max_bases, "max_points": args.max_points,
               "models": models}
    jobs = [(k, targets[k], by_key[k], {**options, "seed": args.seed + i}) for i, k in enumerate(keys)]
    report = {"properties": list(PROPERTIES),
              "note": "beat-point decorations of finite_poset_decorate.py, each rebuilt from its recipe "
                      "and evaluated (full_row)", "witnesses": previous["witnesses"],
              "keys": previous.get("keys", [])}

    def save() -> None:
        args.output.write_text(json.dumps(report, indent=1) + "\n", encoding="utf-8")

    if args.jobs > 1:
        from multiprocessing import Pool
        with Pool(args.jobs) as workers:
            results = workers.imap_unordered(_search_job, jobs)
            for result in results:
                _record(report, result)
                save()
    else:
        for job in jobs:
            _record(report, _search_job(job))
            save()
    found = sum(r["found"] for r in report["keys"])
    print(f"done: {found} new witnesses", file=sys.stderr)


def _record(report: dict, result: dict) -> None:
    report["witnesses"].extend(result.pop("witnesses"))
    report["keys"].append(result)
    print(f"key {''.join('1' if v else '0' for v in result['key'])}: {result['found']}/{result['targets']}"
          f" ({result.get('evaluated', 0)} evaluated, {result.get('seconds')} s)"
          + (f" ERROR {result['error']}" if "error" in result else "")
          + (f" {len(result['failures'])} verification failures" if result.get("failures") else ""),
          file=sys.stderr, flush=True)


if __name__ == "__main__":
    main()
