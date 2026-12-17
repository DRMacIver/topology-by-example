"""Topological cardinal functions and their order calculus.

Each edge is a weak or strict inequality, with a proof trail back to binary
properties, named theorems and direct computations. Equality contributes both
directions. Constants are only partially ordered strictly: in particular the
continuum can equal aleph one. The node "card" is internal to the inequality
calculus. The public cardinality is always "size".
"""
from __future__ import annotations

from dataclasses import dataclass
from functools import lru_cache
from pathlib import Path
import re

from .records import compact
from .yaml_load import safe_load_yaml


@dataclass(frozen=True)
class Function:
    name: str
    symbol: str
    property: str
    definition: str
    domain: str = ""


FUNCTIONS = {
    "size": Function("Cardinality", "|X|", "countable", "The number of points of the space."),
    "weight": Function("Weight", "w", "second-countable", "The least size of a basis of open sets."),
    "density": Function("Density", "d", "separable", "The least size of a dense subset."),
    "cellularity": Function("Cellularity", "c", "countable-chain-condition",
                            "The supremum of the sizes of pairwise disjoint families of nonempty open sets."),
    "lindelofDegree": Function("Lindelöf degree", "L", "lindelof",
                              "The least bound on the size of a subcover that can be chosen from each open cover."),
    "character": Function("Character", "χ", "first-countable",
                          "The supremum over points of the least size of a neighbourhood basis at the point."),
    "piWeight": Function("π-weight", "πw", "countable-pi-weight",
                         "The least size of a family of nonempty open sets such that every nonempty open set "
                         "contains a member of the family."),
    "networkWeight": Function("Network weight", "nw", "countable-network",
                              "The least size of a family of subsets such that every open set is a union of members."),
    "piCharacter": Function("π-character", "πχ", "countable-pi-character",
                            "At each point take the least size of a family of nonempty open sets such that "
                            "every neighbourhood of the point contains a member. Take the supremum over points."),
    "pseudocharacter": Function("Pseudocharacter", "ψ", "gdelta-points",
                                "At each point take the least number of open sets whose intersection is "
                                "the singleton consisting of that point. Take the supremum over points.", "t1"),
    "tightness": Function("Tightness", "t", "countable-tightness",
                          "The least κ such that whenever a point belongs to the closure of a set, "
                          "it belongs to the closure of some subset of size at most κ."),
    "spread": Function("Spread", "s", "countable-spread", "The supremum of the sizes of discrete subspaces."),
    "extent": Function("Extent", "e", "countable-extent", "The supremum of the sizes of closed discrete subspaces."),
    "hereditaryDensity": Function("Hereditary density", "hd", "hereditarily-separable",
                                  "The supremum of the densities of all subspaces."),
    "hereditaryLindelof": Function("Hereditary Lindelöf degree", "hL", "hereditarily-lindelof",
                                   "The supremum of the Lindelöf degrees of all subspaces."),
}
NS = "TopologyByExample.Cardinals."
SMALL = ("zero", "one", "2", "3", "4", "8", "13", "26", "93", "2197")
CONSTANTS = {
    "zero": "0", "one": "1", **{k: k for k in SMALL[2:]},
    "aleph0": "ℵ₀", "aleph1": "ℵ₁", "aleph2": "ℵ₂", "c": "𝔠", "succC": "𝔠⁺",
    "powerOne": "2^ℵ₁", "power": "2^𝔠", "doublePowerOne": "2^(2^ℵ₁)", "doublePower": "2^(2^𝔠)",
    "cofContinuum": "cf(𝔠)", "logPower": "log(2^𝔠)", "sepCountable": "sepω(𝔠)",
    "dominatingReal": "cof(ℕ^𝔠, ≤)", "uniformWeight": "max(𝔠, χ(𝒱))",
    "boundingStar": "𝔟*", "densityZeroCof": "cof(𝒵₀)", "ordinalFanCof": "cof(P)",
    "dominating": "𝔡", "dominatingOne": "𝔡(ω₁)", "hyperCharacter": "χ(𝒰)", "uniformCharacter": "χ(𝒱)",
}
STANDARD = NS + "Standard."
CHARACTERISTICS = "TopologyByExample.CardinalCharacteristics."
SUCCESSORS = (("aleph0", "aleph1"), ("aleph1", "aleph2"), ("c", "succC"))
# Relations on the constants. The catalogue verifier checks the indicated bounds on
# each characteristic, including the two fixed choices of ultrafilter.
INTERVALS = {
    "boundingStar": ("aleph1", "dominating", STANDARD + "aleph_one_le_boundingStar",
                     STANDARD + "boundingStar_le_dominatingNumber"),
    "densityZeroCof": ("dominating", "c", STANDARD + "dominating_le_densityZeroCof",
                       STANDARD + "densityZeroCof_le_continuum"),
    "ordinalFanCof": ("aleph1", "powerOne", STANDARD + "aleph_one_le_ordinalFanCof",
                      STANDARD + "ordinalFanCof_le_power_one"),
    "cofContinuum": ("aleph1", "c", STANDARD + "aleph_one_le_cofContinuum", "Ordinal.cof_ord_le"),
    "logPower": ("aleph1", "c", STANDARD + "aleph_one_le_logPower", STANDARD + "logPower_le_continuum"),
    "sepCountable": ("aleph1", "c", STANDARD + "aleph_one_le_sepCountable", STANDARD + "sepCountable_le_continuum"),
    "dominating": ("aleph1", "c", STANDARD + "aleph_one_le_dominating",
                   CHARACTERISTICS + "dominatingNumber_le_continuum"),
    "dominatingOne": ("aleph2", "powerOne", STANDARD + "aleph_two_le_dominatingOne",
                      STANDARD + "dominatingOne_le_power_aleph_one"),
    "hyperCharacter": ("aleph1", "c", STANDARD + "aleph_one_le_hyperCharacter",
                       STANDARD + "hyperCharacter_le_continuum"),
    "uniformCharacter": ("aleph2", "powerOne", STANDARD + "aleph_two_le_uniformCharacter",
                         STANDARD + "uniformCharacter_le_powerOne"),
}
FIXED = frozenset(INTERVALS) | {"dominatingReal", "uniformWeight"}
POWERS = (("aleph0", "c"), ("aleph1", "powerOne"), ("c", "power"),
          ("powerOne", "doublePowerOne"), ("power", "doublePower"))
SYMBOLS = {**CONSTANTS, **{k: f.symbol for k, f in FUNCTIONS.items()}, "card": "max(ℵ₀, |X|)"}
FLOORED = ("card", *list(FUNCTIONS)[1:])


@dataclass(frozen=True)
class Bridge:
    """A binary property equivalent to a cardinal statement."""
    left: str
    op: str
    right: str
    proof: str = "Iff.rfl"
    domain: str = ""


BRIDGES = {
    f.property: Bridge(k, "=", "aleph0", NS + k + (
        "_countable_iff" if k.startswith("hereditary") else "_eq_aleph0_iff"), f.domain)
    for k, f in FUNCTIONS.items() if k != "size"
}
BRIDGES.update({
    "countable": Bridge("size", "≤", "aleph0", "Cardinal.mk_le_aleph0_iff"),
    "finite": Bridge("size", "<", "aleph0", "Cardinal.mk_lt_aleph0_iff"),
    "empty-space-property": Bridge("size", "=", "zero", "Cardinal.mk_eq_zero_iff"),
    "subsingleton": Bridge("size", "≤", "one", "Cardinal.le_one_iff_subsingleton"),
    "at-least-three-points": Bridge("3", "≤", "size"),
    "at-least-four-points": Bridge("4", "≤", "size"),
    "countably-infinite": Bridge("size", "=", "aleph0"),
    "cardinality-aleph-one": Bridge("size", "=", "aleph1"),
    "cardinality-c": Bridge("size", "=", "c"),
    "cardinality-at-most-c": Bridge("size", "≤", "c"),
    "cardinality-less-than-c": Bridge("size", "<", "c"),
    "cardinality-2-to-c": Bridge("size", "=", "power"),
    "cardinality-at-most-2-to-c": Bridge("size", "≤", "power"),
    "cardinality-less-than-2-to-c": Bridge("size", "<", "power"),
    "density-at-most-c": Bridge("density", "≤", "c"),
    "weight-at-most-c": Bridge("weight", "≤", "c", NS + "weight_le_continuum_iff"),
})


@dataclass(frozen=True)
class Rule:
    """A weak inequality, given a property and/or other weak inequalities."""
    left: str
    right: str
    theorem: str
    guard: str | tuple[str, ...] = ""
    needs: tuple[tuple[str, str], ...] = ()

    @property
    def guards(self) -> tuple[str, ...]:
        if isinstance(self.guard, str):
            return (self.guard,) if self.guard else ()
        return self.guard


ORDERS = (
    ("cellularity", "density"), ("density", "piWeight"), ("piWeight", "weight"),
    ("density", "networkWeight"), ("networkWeight", "weight"), ("networkWeight", "card"),
    ("lindelofDegree", "networkWeight"), ("character", "weight"), ("piCharacter", "character"),
    ("piCharacter", "piWeight"), ("tightness", "character"), ("pseudocharacter", "character", "t1"),
    ("pseudocharacter", "card", "t1"), ("extent", "spread"), ("extent", "lindelofDegree"),
    ("cellularity", "spread"), ("density", "hereditaryDensity"),
    ("lindelofDegree", "hereditaryLindelof"), ("spread", "hereditaryDensity"),
    ("spread", "hereditaryLindelof"), ("hereditaryDensity", "networkWeight"),
    ("hereditaryLindelof", "networkWeight"), ("tightness", "networkWeight"),
    ("tightness", "hereditaryDensity"),
    ("pseudocharacter", "hereditaryLindelof", "t2"),
)
RULES = (
    *(Rule(a, b, a + "_le_" + b, *guard) for a, b, *guard in ORDERS),
    *(Rule("aleph0", k, "aleph0_le_" + k) for k in FLOORED),
    Rule("card", "cellularity", "Standard.card_le_cellularity_of_almostDiscrete", "almost-discrete"),
    Rule("lindelofDegree", "extent", "Standard.lindelofDegree_le_extent_of_almostDiscrete", "almost-discrete"),
    Rule("piWeight", "cellularity", "Standard.piWeight_le_cellularity_of_scattered", "scattered"),
    Rule("piCharacter", "tightness", "Standard.piCharacter_le_tightness_of_scattered", "scattered"),
    Rule("hereditaryDensity", "spread", "Standard.hereditaryDensity_le_spread_of_scattered", "scattered"),
    Rule("weight", "networkWeight", "Standard.weight_le_networkWeight_of_compact", ("compact", "t2")),
    Rule("character", "pseudocharacter", "Standard.character_le_pseudocharacter_of_compact", ("compact", "t2")),
    Rule("size", "card", "mk_le_card"),
    Rule("card", "cellularity", "card_le_cellularity_of_discrete", "discrete"),
    Rule("card", "extent", "card_le_extent_of_discrete", "discrete"),
    Rule("c", "extent", "continuum_le_extent_of_exists_closed_discrete", "closed-discrete-continuum"),
    Rule("card", "c", "card_le_continuum_of_weight_le_aleph0", "t0", (("weight", "aleph0"),)),
    Rule("weight", "c", "weight_le_continuum_of_card_le_aleph0", "", (("card", "aleph0"),)),
    Rule("card", "c", "card_le_continuum_of_density_le_continuum_of_character_le_aleph0",
         "t2", (("density", "c"), ("character", "aleph0"))),
    Rule("card", "c", "card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0",
         "t2", (("cellularity", "aleph0"), ("character", "aleph0"))),
    Rule("card", "c", "card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0",
         "t2", (("character", "aleph0"), ("lindelofDegree", "aleph0"))),
    Rule("density", "c", "density_le_continuum_of_ccc_lindelof_character_le_continuum",
         "t2", (("cellularity", "aleph0"), ("lindelofDegree", "aleph0"), ("character", "c"))),
    *(Rule("piWeight", k, "piWeight_le_of_density_piCharacter", "", (("density", k), ("piCharacter", k)))
      for k in SYMBOLS if k not in (*SMALL, "piWeight")),
    *(Rule("weight", k, "weight_le_of_card_character", "", (("card", k), ("character", k)))
      for k in SYMBOLS if k not in (*SMALL, "weight")),
)
INPUTS = frozenset(BRIDGES) | {g for r in RULES for g in r.guards}


@compact
@dataclass(frozen=True, slots=True)
class Trail:
    """Leaf properties (signed), named results and direct computations used."""
    facts: tuple[str, ...] = ()
    results: tuple[str, ...] = ()
    axioms: tuple[str, ...] = ()

    def __add__(self, other: Trail) -> Trail:
        return Trail(tuple(dict.fromkeys(self.facts + other.facts)),
                     tuple(dict.fromkeys(self.results + other.results)),
                     tuple(dict.fromkeys(self.axioms + other.axioms)))


@compact
@dataclass(frozen=True, slots=True)
class Bound:
    term: str
    strict: bool
    proof: Trail


@compact
@dataclass(frozen=True, slots=True)
class Value:
    lower: Bound | None = None
    upper: Bound | None = None
    domain: str = ""

    @property
    def exact(self) -> str | None:
        if self.lower and self.upper and self.lower.term == self.upper.term:
            return self.lower.term
        return None

    @property
    def proof(self) -> Trail:
        return (self.lower.proof if self.lower else Trail()) + (self.upper.proof if self.upper else Trail())

    def label(self, key: str) -> str:
        if self.domain:
            return self.domain
        if self.exact:
            return SYMBOLS[self.exact]
        lo, hi = self.lower, self.upper
        if not lo and not hi:
            return "Currently unknown"
        left = SYMBOLS[lo.term] + (" < " if lo.strict else " ≤ ") if lo else ""
        right = (" < " if hi.strict else " ≤ ") + SYMBOLS[hi.term] if hi else ""
        return left + SYMBOLS[key] + right


def read_computations(c) -> dict[str, tuple[tuple[str, str, str, str], ...]]:
    """Only direct results live on disk. A member computation is about its witness."""
    path = c.root / "cardinals.yaml"
    if not path.exists():
        return {}
    records = safe_load_yaml(path.read_text(encoding="utf8"))
    if not isinstance(records, list):
        raise ValueError(f"{path}: expected a list")
    by_space = {}
    for record in records:
        if not isinstance(record, list) or len(record) != 5 or not all(isinstance(x, str) for x in record):
            raise ValueError(f"{path}: invalid cardinal computation {record!r}")
        sid, a, op, b, name = record
        if (sid not in c.spaces or not c.spaces[sid].lean or a not in SYMBOLS or b not in SYMBOLS
                or op not in {"=", "≤", "<"} or a == b or (a in CONSTANTS and b in CONSTANTS)
                or not re.fullmatch(r"[a-zA-Z_][.a-zA-Z0-9_']*", name)):
            raise ValueError(f"{path}: invalid cardinal computation {record!r}")
        row = by_space.setdefault(sid, [])
        if any(item[:3] == (a, op, b) for item in row):
            raise ValueError(f"{path}: duplicate cardinal computation {record!r}")
        row.append((a, op, b, name))
    return {sid: tuple(items) for sid, items in by_space.items()}


class Order:
    """Incremental transitive closure. A strict path beats any weak path."""
    def __init__(self):
        self.paths = {(k, k): (False, Trail()) for k in SYMBOLS}
        self.before = {k: [k] for k in SYMBOLS}
        self.after = {k: [k] for k in SYMBOLS}

    def add(self, a: str, b: str, proof: Trail, strict: bool = False) -> None:
        old = self.paths.get((a, b))
        if old and old[0] >= strict:
            return
        if (b, a) in self.paths and (strict or self.paths[b, a][0]):
            raise ValueError(f"inconsistent cardinal bounds: {a}, {b}, {proof}, {self.paths[b, a]}")
        for x in tuple(self.before[a]):
            sx, px = self.paths[x, a]
            for y in self.after[b]:
                sy, py = self.paths[b, y]
                stronger = strict or sx or sy
                old = self.paths.get((x, y))
                if old is None:
                    self.before[y].append(x)
                    self.after[x].append(y)
                elif old[0] >= stronger:
                    continue
                self.paths[x, y] = stronger, px + proof + py

    def compare(self, a: str, b: str) -> str:
        if (a, b) in self.paths:
            if (b, a) in self.paths:
                return "="
            return "<" if self.paths[a, b][0] else "≤"
        if (b, a) in self.paths:
            return ">" if self.paths[b, a][0] else "≥"
        return "?"

    def value(self, key: str) -> Value:
        # Under CH, for instance, either name may denote the same value.
        for k in CONSTANTS:
            if self.compare(key, k) == "=":
                return Value(Bound(k, *self.paths[k, key]), Bound(k, *self.paths[key, k]))
        def best(lower: bool) -> Bound | None:
            # Keep the tightest comparable bound. If several are incomparable
            # the first in display order wins. All remain searchable.
            def path(k):
                return (k, key) if lower else (key, k)

            available = [k for k in CONSTANTS if path(k) in self.paths]
            for k in available:
                if any(self.compare(k, j) in ({"<", "≤"} if lower else {">", "≥"})
                       and (not self.paths[path(k)][0] or self.paths[path(j)][0] or
                            self.compare(k, j) in {"<", ">"}) for j in available):
                    continue
                return Bound(k, *self.paths[path(k)])
            return None

        lo, hi = best(True), best(False)
        if lo and not lo.strict and lo.term == ("zero" if key == "size" else "aleph0"):
            lo = None  # the defining floor alone tells us nothing
        return Value(lo, hi)

    def binary(self, pid: str) -> bool | None:
        """The converse direction of a bridge, for property searches."""
        bridge = BRIDGES[pid]
        relation = self.compare(bridge.left, bridge.right)
        if relation in {"<", "=", ">"}:
            return relation == bridge.op or (bridge.op == "≤" and relation != ">")
        if relation == "≤" and bridge.op == "≤":
            return True
        if relation == "≥" and bridge.op == "<":
            return False
        return None


@dataclass(frozen=True)
class Profile:
    order: Order
    values: dict[str, Value]


def deduce(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...] = ()) -> Profile:
    """Compute in one fixed hypothesis context. A leading ~ negates a property."""
    if any("~" + pid in facts for pid in facts):
        raise ValueError("inconsistent cardinal premises")
    g = Order()
    for a, b in zip(SMALL, (*SMALL[1:], "aleph0")):
        g.add(a, b, Trail(), True)
    for a, b in SUCCESSORS:
        g.add(a, b, Trail(), True)
    for a, b in POWERS:
        g.add(a, b, Trail(), True)
    for k, (lo, hi, lower, upper) in INTERVALS.items():
        g.add(lo, k, Trail(results=(lower,)))
        g.add(k, hi, Trail(results=(upper,)))
    g.add("aleph1", "c", Trail())
    g.add("c", "dominatingReal", Trail(results=(STANDARD + "continuum_lt_dominatingReal",)), True)
    g.add("dominatingReal", "power", Trail(results=(STANDARD + "dominatingReal_le_power",)))
    g.add("c", "uniformWeight", Trail())
    g.add("uniformCharacter", "uniformWeight", Trail())
    # The selected axioms already include construction requirements and
    # their verified consequences. Keep them separate from binary facts.
    if "@ch" in facts:
        g.add("c", "aleph1", Trail(axioms=("ch",)))
    if "~@ch" in facts:
        g.add("aleph1", "c", Trail(axioms=("~ch",)), True)
    g.add("zero", "size", Trail())
    unequal = []
    for pid, bridge in BRIDGES.items():
        a, op, b = bridge.left, bridge.op, bridge.right
        if bridge.domain and bridge.domain not in facts:
            continue
        yes = pid in facts
        if not yes and "~" + pid not in facts:
            continue
        link = () if bridge.proof == "Iff.rfl" else (bridge.proof,)
        proof = Trail(((pid if yes else "~" + pid),) + ((bridge.domain,) if bridge.domain else ()), link)
        if yes:
            g.add(a, b, proof, op == "<")
            if op == "=":
                g.add(b, a, proof)
        elif op == "=":
            unequal.append((a, b, proof))
        else:
            g.add(b, a, proof, op == "≤")
    for a, op, b, name in direct:
        if "pseudocharacter" in (a, b) and "t1" not in facts:
            raise ValueError("a pseudocharacter computation requires verified T₁")
        g.add(a, b, Trail(results=(name,)), op == "<")
        if op == "=":
            g.add(b, a, Trail(results=(name,)))
    todo = []
    for rule in RULES:
        if any(guard not in facts for guard in rule.guards):
            continue
        if "pseudocharacter" in (rule.left, rule.right) and "t1" not in facts:
            continue
        proof = Trail(rule.guards, (NS + rule.theorem,))
        if rule.needs:
            todo.append((rule, proof))
        else:
            g.add(rule.left, rule.right, proof)
    while True:
        state = (len(g.paths), sum(s for s, _ in g.paths.values()))
        for a, b, proof in unequal:
            if (a, b) in g.paths:
                g.add(a, b, proof + g.paths[a, b][1], True)
            elif (b, a) in g.paths:
                g.add(b, a, proof + g.paths[b, a][1], True)
        if g.paths["aleph0", "card"][0]:
            g.add("card", "size", g.paths["aleph0", "card"][1] + Trail(results=(NS + "card",)))
        for a, p in POWERS:
            for b, q in POWERS:
                if (a, b) in g.paths and (p, q) not in g.paths:
                    g.add(p, q, g.paths[a, b][1] + Trail(results=("Cardinal.power_le_power_left",)))
        for k in SYMBOLS:
            if (("c", k) in g.paths and ("uniformCharacter", k) in g.paths
                    and ("uniformWeight", k) not in g.paths):
                g.add("uniformWeight", k, g.paths["c", k][1] + g.paths["uniformCharacter", k][1])
            if ("aleph0", k) in g.paths and ("size", k) in g.paths and ("card", k) not in g.paths:
                g.add("card", k, g.paths["aleph0", k][1] + g.paths["size", k][1] + Trail(results=(NS + "card",)))
            for a, b in SUCCESSORS:
                if (b, k) not in g.paths and g.paths.get((a, k), (False,))[0]:
                    g.add(b, k, g.paths[a, k][1] + Trail(results=("Order.succ_le_iff",)))
                if (k, a) not in g.paths and g.paths.get((k, b), (False,))[0]:
                    g.add(k, a, g.paths[k, b][1] + Trail(results=("Order.lt_succ_iff",)))
        for a, b in zip(SMALL[:4], SMALL[1:5]):
            if g.paths.get((a, "size"), (False,))[0]:
                g.add(b, "size", g.paths[a, "size"][1])
            if g.paths.get(("size", b), (False,))[0]:
                g.add("size", a, g.paths["size", b][1])
        for rule, proof in todo:
            if (rule.left, rule.right) not in g.paths and all(p in g.paths for p in rule.needs):
                for p in rule.needs:
                    proof += g.paths[p][1]
                g.add(rule.left, rule.right, proof)
        if state == (len(g.paths), sum(s for s, _ in g.paths.values())):
            break
    values = {k: g.value(k) for k in FUNCTIONS}
    if "t1" not in facts:
        values["pseudocharacter"] = Value(domain="Undefined outside T₁" if "~t1" in facts else "T₁ status unknown")
    return Profile(g, values)


@lru_cache(maxsize=512)
def profile(facts: frozenset[str], direct: tuple[tuple[str, str, str, str], ...] = ()) -> Profile:
    """Spaces with identical verified premises share a deduction."""
    return deduce(facts, direct)


def premises(c, sid: str, axioms: tuple[str, ...] = ()) -> frozenset[str]:
    from .content import axiom_closure, space_requirements, space_row

    row = space_row(c, sid, axioms)
    context = axiom_closure(c, (*axioms, *space_requirements(c, sid)))
    facts = {pid if d.value else "~" + pid for pid, d in row.derivations.items()
             if pid in INPUTS and d.status == "lean"}
    if "ch" in context:
        facts.add("@ch")
    if "~ch" in context:
        facts.add("~@ch")
    return frozenset(facts)


def _projections(a: str, op: str, b: str, name: str):
    """Project a single certificate onto the matching binary thresholds.

    Return the literal and a proof of the cardinal side of its bridge. The
    ordinary space checker also checks any required typeclass (notably T₁).
    Other functions and combinations of properties use the implication engine.
    """
    for pid, bridge in BRIDGES.items():
        if (bridge.left, bridge.op, bridge.right) == (a, op, b):
            yield pid, True, name
    if a == "size" and op == "=" and b in SMALL:
        thresholds = {
            "zero": ("empty-space-property",),
            "one": ("subsingleton", "empty-space-property"),
            "2": ("subsingleton", "at-least-three-points"),
            "3": ("at-least-three-points", "at-least-four-points"),
        }
        order = Order()
        for left, right in zip(SMALL, SMALL[1:]):
            order.add(left, right, Trail(), True)
        order.add(a, b, Trail())
        order.add(b, a, Trail())
        for pid in thresholds.get(b, ("at-least-four-points",)):
            bridge = BRIDGES[pid]
            close = "" if b in (bridge.left, bridge.right) else "; norm_num"
            yield pid, order.binary(pid), f"by rw [{name}]{close}"
        return
    if op == "<":
        return
    le = name if op == "≤" else name + ".le"
    if a in FUNCTIONS and a != "size" and b == "aleph0" and op == "≤":
        yield FUNCTIONS[a].property, True, f"le_antisymm {le} ({NS}aleph0_le_{a} _)"
    if a in ("weight", "density") and (b == "aleph1" or (b == "c" and op == "=")):
        bound = f"{le}.trans Cardinal.aleph_one_le_continuum" if b == "aleph1" else le
        yield a + "-at-most-c", True, bound
    if a == "piWeight" and b in ("c", "aleph1"):
        bound = f"{le}.trans Cardinal.aleph_one_le_continuum" if b == "aleph1" else le
        yield "density-at-most-c", True, f"({NS}density_le_piWeight _).trans ({bound})"
    if a in ("weight", "density") and b in INTERVALS and INTERVALS[b][1] == "c":
        upper = INTERVALS[b][3] + (" _" if b == "cofContinuum" else "")
        yield a + "-at-most-c", True, f"{le}.trans ({upper})"
    if a == "size" and op == "=" and b == "powerOne":
        yield "cardinality-aleph-one", False, f"ne_of_gt ((Cardinal.cantor _).trans_eq {name}.symm)"
    if a == "size" and op == "=" and b == "doublePowerOne":
        monotone = "Cardinal.power_le_power_left two_ne_zero"
        bound = f"{monotone} ((Cardinal.two_power_aleph0).symm.trans_le ({monotone} Cardinal.aleph0_lt_aleph_one.le))"
        yield "cardinality-less-than-2-to-c", False, f"not_lt_of_ge (({bound}).trans_eq {name}.symm)"
    if b in CONSTANTS and op == "=":
        a, b, le = b, a, name + ".ge"
    if b not in FLOORED or b == "card":
        return
    if a in ("succC", "power", "dominatingReal") and b in (
            "cellularity", "density", "weight", "character", "lindelofDegree"):
        lower = {"succC": "(Order.lt_succ _)", "power": "(Cardinal.cantor _)",
                 "dominatingReal": STANDARD + "continuum_lt_dominatingReal"}[a]
        upper = {"cellularity": "density", "character": "weight", "lindelofDegree": "weight"}.get(b, b)
        bound = f"{le}.trans ({NS}{b}_le_{upper} _)" if b != upper else le
        yield upper + "-at-most-c", False, f"not_le_of_gt ({lower}.trans_le ({bound}))"
    # Any cardinal at least aleph one rules out the countable value.
    if a in INTERVALS:
        lo, _, lower, _ = INTERVALS[a]
        if lo == "dominating":
            lo, lower = "aleph1", f"({STANDARD}aleph_one_le_dominating.trans {lower})"
        lt = f"lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one {lower}" if lo == "aleph1" else (
            f"lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr "
            f"(show (1 : Ordinal) < 2 by norm_num)) {lower})")
    else:
        lt = {
            "aleph1": "Cardinal.aleph0_lt_aleph_one", "c": "Cardinal.aleph0_lt_continuum",
            "power": "Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)",
            "powerOne": "Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor _)",
            "succC": "Cardinal.aleph0_lt_continuum.trans (Order.lt_succ _)",
            "dominatingReal": f"Cardinal.aleph0_lt_continuum.trans {STANDARD}continuum_lt_dominatingReal",
        }.get(a)
    if lt:
        yield FUNCTIONS[b].property, False, f"ne_of_gt (lt_of_lt_of_le ({lt}) {le})"


def direct_values(c) -> None:
    """Expose the qualitative form of each input, preserving its declaration."""
    from .content import Value, inherited_values

    for sid, items in read_computations(c).items():
        sp = c.spaces[sid]
        family = inherited_values(c, sid)
        for a, op, b, name in items:
            for pid, relation, proof in _projections(a, op, b, name):
                if pid not in c.properties or pid in sp.values:
                    continue
                if pid in family and family[pid].status == "lean" and family[pid].value == relation:
                    continue
                bridge = BRIDGES[pid]
                if bridge.domain == "t1" and not relation:
                    proof = ("fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; "
                             f"exact ({proof}) ({bridge.proof}.mpr h)")
                elif bridge.proof != "Iff.rfl":
                    convert = f"{bridge.proof}.mp" if relation else f"mt {bridge.proof}.mpr"
                    proof = f"{convert} ({proof})"
                sp.values[pid] = Value(
                    sid, pid, "true" if relation else "false", (), "lean",
                    name, proof, (), "", c.root / "cardinals.yaml")


@dataclass(frozen=True)
class FiniteProfile:
    """An unfloored calculation, with equality for every applicable field."""
    theorem: str
    parameters: tuple[int, int, int, int, int, int]
    values: dict[str, int | None]

    def comparisons(self) -> str:
        def compare(a, b):
            if a is None or b is None:
                return "?"
            return "<" if a < b else ">" if a > b else "="

        return "".join(compare(self.values[a], self.values[b]) for a in FUNCTIONS for b in FUNCTIONS)


def finite_profiles(c) -> dict[str, FiniteProfile]:
    """Read the five independent inputs. Size comes from the ordinary profile.

    Lean checks the profile parameters on the named type. Python computes
    the displayed values and enforces the T₁ constraint on pseudocharacter.
    """
    path = c.root / "finite-cardinals.yaml"
    if not path.exists():
        return {}
    records = safe_load_yaml(path.read_text(encoding="utf8"))
    if not isinstance(records, list):
        raise ValueError(f"{path}: expected a list")
    direct = read_computations(c)
    out = {}
    for row in records:
        if (not isinstance(row, list) or len(row) != 7 or not isinstance(row[0], str)
                or row[0] not in c.spaces or not c.spaces[row[0]].lean
                or not all(type(x) is int and x >= 0 for x in row[1:-1])
                or not isinstance(row[-1], str) or not re.fullmatch(r"[a-zA-Z_][.a-zA-Z0-9_']*", row[-1])):
            raise ValueError(f"{path}: invalid finite profile {row!r}")
        sid, w, d, degree, spread, extent, theorem = row
        if sid in out:
            raise ValueError(f"{path}: duplicate finite profile for {sid}")
        facts = premises(c, sid)
        size = profile(facts, direct.get(sid, ())).values["size"].exact
        if size not in SMALL:
            raise ValueError(f"{path}: {sid} has no exact finite cardinality")
        n = int(CONSTANTS[size])
        if max(w, d, degree, spread, extent) > n:
            raise ValueError(f"{path}: a finite invariant exceeds the size of {sid}")
        point = int(n > 0)
        out[sid] = FiniteProfile(theorem, (n, w, d, degree, spread, extent), {
            "size": n, "weight": w, "density": d, "lindelofDegree": degree,
            "cellularity": d, "character": point, "networkWeight": w, "piWeight": d,
            "piCharacter": point, "tightness": point, "spread": spread, "extent": extent,
            "hereditaryDensity": spread, "hereditaryLindelof": spread,
            "pseudocharacter": int(n > 1) if "t1" in facts else None,
        })
    return out
