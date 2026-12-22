"""Replay hereditarily connected Artinian models from ordinal lower topologies."""
from __future__ import annotations

from collections import defaultdict
from dataclasses import asdict, dataclass
from itertools import product
from pathlib import Path
from typing import Iterator, Mapping

AMBIENT = ("artinian", "hereditarily-connected")
SIZE = tuple("""empty-space-property subsingleton at-least-three-points at-least-four-points
finite countable cardinality-aleph-one cardinality-less-than-c cardinality-at-most-c
cardinality-c cardinality-less-than-2-to-c cardinality-at-most-2-to-c cardinality-2-to-c
below-measurable""".split())


def require(ok, *message):
    if not ok:
        raise ValueError(*message)


@dataclass(frozen=True)
class CardinalCell:
    """One possible comparison pattern for |X|. k denotes a cardinal in this cell."""
    name: str
    condition: str
    finite: int | None = None  # 4 denotes all finite sizes at least four.
    aleph_one: bool = False
    c_cmp: int = -1  # -1, 0, 1 compare k to c
    power_cmp: int = -1
    below: bool = True
    singular_condition: str | None = None

    @property
    def countable(self) -> bool:
        return self.finite is not None or self.name == "aleph0"

    def facts(self) -> dict[str, bool]:
        n = self.finite
        return dict(zip(SIZE, (
            n == 0, n in (0, 1), n not in (0, 1, 2), n in (None, 4),
            n is not None, self.countable, self.aleph_one, self.c_cmp < 0, self.c_cmp <= 0,
            self.c_cmp == 0, self.power_cmp < 0, self.power_cmp <= 0, self.power_cmp == 0,
            self.below,
        ), strict=True))


CELLS = (
    *(CardinalCell(str(n) if n < 4 else "finite_ge_four", "zfc", n) for n in range(5)),
    CardinalCell("aleph0", "zfc"),
    CardinalCell("aleph1_eq_c", "ch", aleph_one=True, c_cmp=0),
    CardinalCell("aleph1_lt_c", "not_ch", aleph_one=True),
    CardinalCell("aleph1_to_c", "gap_aleph1_c", singular_condition="singular_gap_aleph1_c"),
    CardinalCell("c_gt_aleph1", "not_ch", c_cmp=0),
    CardinalCell("c_to_power", "gap_c_power", c_cmp=1, singular_condition="singular_gap_c_power"),
    CardinalCell("power", "zfc", c_cmp=1, power_cmp=0),
    CardinalCell("above_power_small", "zfc", c_cmp=1, power_cmp=1,
                 singular_condition="zfc"),
    CardinalCell("above_power_large", "measurable", c_cmp=1, power_cmp=1, below=False,
                 singular_condition="measurable"),
)


@dataclass(frozen=True)
class OrdinalShape:
    """An infinite ordinal of cardinality lambda, with designated cofinality type."""
    level_count: str  # aleph0, aleph1, k
    tail: str  # initial, 1, omega, omega1
    compact: bool
    lindelof: bool
    le_omega: bool
    le_omega1: bool
    second: bool
    weight_c: bool


def shapes(k: CardinalCell, t0: bool) -> Iterator[OrdinalShape]:
    require(k.finite is None, "infinite ordinals require infinite size")
    choices = ["k"]
    if not t0 and not k.countable:
        choices.append("aleph0")
        if not k.aleph_one:
            choices.append("aleph1")
    for level in choices:
        countable = level == "aleph0" or k.countable
        first_uncountable = level == "aleph1" or k.aleph_one and level == "k"
        weight = level != "k" or k.c_cmp <= 0
        tails = ["1", "omega"]
        if not countable:
            tails.append("omega1")
        # Beyond omega1 only the T0 case needs initial ordinals.
        if t0 or countable or first_uncountable:
            tails.insert(0, "initial")
        for tail in tails:
            initial = tail == "initial"
            lindelof = countable if initial else tail != "omega1"
            options = [lindelof]
            if initial and t0 and k.singular_condition is not None:
                options.append(True)
            for l in options:
                yield OrdinalShape(
                    level_count=level,
                    tail=tail,
                    compact=tail == "1",
                    lindelof=l,
                    le_omega=initial and countable,
                    le_omega1=countable or (initial and first_uncountable),
                    second=countable,
                    weight_c=weight,
                )


@dataclass(frozen=True)
class Witness:
    cell: CardinalCell
    kind: str  # ordinal, finite, constant, growing
    shape: OrdinalShape | None
    # 'k' means an infinite fibre of the total cardinality. The two interior
    # positions on infinite ordinals are always distinct from either endpoint.
    sizes: tuple[int | str, ...] = ()
    default: int | None = None

    def validate(self):
        """Check level counts, allowed exceptional indices and the cardinal sum."""
        k, a, s = self.cell, self.shape, self.sizes
        if a is not None:
            require(a in shapes(k, self.kind == "ordinal"), "invalid ordinal", self)
        if self.kind == "ordinal":
            require(not s and self.default is None, "T0 has no exceptional fibres", self)
            require((a is None) == (k.finite is not None), "incorrect ordinal size", self)
            return
        require(s and all(n == "k" or (type(n) is int and n > 0) for n in s),
                "invalid sizes", self)
        if self.kind == "finite":
            require(a is None and self.default is None, "finite levels expected", self)
            require(any(n != 1 for n in s), "T0 finite chain", self)
            if "k" not in s:
                require(min(4, sum(s)) == k.finite, "incorrect finite size", self)
            else:
                require(k.finite is None, "an infinite fibre is too large", self)
            return
        require(a is not None and len(s) == 3 + int(a.compact),
                "missing exceptional levels", self)
        require("k" in s or a.level_count == "k", "incorrect infinite size", self)
        if self.kind == "constant":
            require(self.default in (1, 2), "invalid default", self)
            require(self.default == 2 or any(n != 1 for n in s), "T0 constant chain", self)
        else:
            require(self.kind == "growing" and "k" not in s and self.default is None,
                    "invalid unbounded family", self)

    def singular(self) -> bool:
        return bool(self.kind == "ordinal" and self.shape and self.shape.tail == "initial"
                    and self.shape.lindelof and not self.cell.countable)

    def condition(self) -> str:
        if self.singular():
            require(self.cell.singular_condition is not None, "uncountable cofinality", self)
            return self.cell.singular_condition
        return self.cell.condition

    def cardinal_choice(self) -> str:
        """One specific target k, with i, P and delta as in the accompanying note."""
        k = self.cell
        if k.finite is not None:
            return str(sum(self.sizes) if self.sizes else k.finite)
        return {
            "aleph0": "aleph_0",
            "aleph1_eq_c": "aleph_1",
            "aleph1_lt_c": "aleph_1",
            "aleph1_to_c": "aleph_omega" if self.singular() else "aleph_2",
            "c_gt_aleph1": "c",
            "c_to_power": "aleph_(i+omega)" if self.singular() else "succ(c)",
            "power": "P",
            "above_power_small": "P^(+omega)" if self.singular() else "succ(P)",
            "above_power_large": "delta^(+omega)" if self.singular() else "succ(delta)",
        }[k.name]

    def facts(self) -> dict[str, bool]:
        """Only predicates justified by the construction and its cardinal assumptions."""
        k, a = self.cell, self.shape
        f = {**dict.fromkeys(AMBIENT, True), **k.facts(), "t0": self.kind == "ordinal"}
        f["compact"] = a is None or a.compact
        f["lindelof"] = a is None or a.lindelof
        if self.kind == "ordinal":
            f["locally-finite"] = a is None or a.le_omega
            f["locally-countable"] = a is None or a.le_omega1
            f["toronto"] = a is None or a.tail == "initial"
            return f
        s = self.sizes
        all_finite = "k" not in s
        all_countable = all_finite or k.countable
        many_moved = self.default == 2 or self.kind == "growing"
        f["indiscrete"] = a is None and len(s) == 1
        f["finitely-many-open-sets"] = a is None
        f["second-countable"] = a is None or a.second
        f["weight-at-most-c"] = a is None or a.weight_c
        f["locally-finite"] = (a is None or a.le_omega) and all_finite
        f["locally-countable"] = (a is None or a.le_omega1) and all_countable
        f["has-isolated-point"] = s[0] == 1
        f["has-closed-point"] = f["compact"] and s[-1] == 1
        f["has-generic-point"] = True
        f["has-focal-point"] = f["compact"]
        ipc = s[0] == "k" and k.c_cmp >= 0
        f["injectively-path-connected"] = ipc
        f["locally-injectively-path-connected"] = ipc
        f["homeomorphism-fixed-point-property"] = 1 in s or self.default == 1
        f["nontrivial-point-stabilizers"] = (many_moved or sum(x != 1 for x in s) >= 2
                                             or any(x not in (1, 2) for x in s))
        f["abelian-homeomorphism-group"] = self.kind != "growing" and all(x in (1, 2) for x in s)
        f["torsion-homeomorphism-group"] = self.kind != "growing" and all_finite
        f["finite-homeomorphism-group"] = not many_moved and all_finite
        f["countable-homeomorphism-group"] = f["finite-homeomorphism-group"]
        return f


def witnesses() -> Iterator[Witness]:
    for k in CELLS:
        if k.finite is not None:
            yield Witness(k, "ordinal", None)
        else:
            for shape in shapes(k, True):
                yield Witness(k, "ordinal", shape)
        if k.finite in (0, 1):
            continue
        entries = (1, 2, 3, 4) if k.finite is not None else (1, 2, 3, "k")
        for n in range(1, 5):
            for s in product(entries, repeat=n):
                if all(x == 1 for x in s):
                    continue
                if k.finite is None:
                    if "k" not in s:
                        continue
                elif min(4, sum(s)) != k.finite:
                    continue
                yield Witness(k, "finite", None, s)
        if k.finite is not None:
            continue
        for shape in shapes(k, False):
            for s in product((1, 2, 3, "k"), repeat=3 + int(shape.compact)):
                if shape.level_count != "k" and "k" not in s:
                    continue
                for d in (1, 2):
                    if d == 1 and all(x == 1 for x in s):
                        continue
                    yield Witness(k, "constant", shape, s, d)
                if "k" not in s:
                    yield Witness(k, "growing", shape, s)


def key(f: Mapping[str, bool]) -> tuple[tuple[str, bool], ...]:
    return tuple(sorted(f.items()))


def match(candidates):
    tables = {}
    for w in witnesses():
        f = w.facts()
        fkey = key(f)
        if fkey in tables:
            require(tables[fkey].condition() == w.condition(), "inconsistent conditions", w)
        else:
            w.validate()
            tables[fkey] = w
    by_fields = defaultdict(dict)
    for fkey, w in tables.items():
        by_fields[tuple(p for p, _ in fkey)][tuple(v for _, v in fkey)] = w
    hits, misses = {}, []
    for m in candidates:
        found = []
        for fields, ws in by_fields.items():
            w = ws.get(tuple(m[p] for p in fields))
            if w is not None:
                found.append(w)
        if not found:
            misses.append(m)
            continue
        require(len(found) == 1, "multiple certificates", found)
        w, = found
        require(w not in hits, "duplicate row or undetermined coordinates", w)
        hits[w] = m
    extra = set(tables.values()) - hits.keys()
    return hits, misses, extra


# Signed conjunctions ruled out by the named Lean implication, including
# the negation of the conclusion. They apply to the baseline before promotion.
EXCLUSIONS = {
    "alexandrov-generic-focal-no-isolated-no-closed-stabilizers": """
        alexandrov has-generic-point has-focal-point ~indiscrete ~has-isolated-point
        ~has-closed-point ~nontrivial-point-stabilizers""".split(),
    "nontrivial-stabilizers-not-t0-not-indiscrete-four-points": """
        ~t0 ~indiscrete nontrivial-point-stabilizers ~at-least-four-points""".split(),
}
CONDITIONS = {
    "zfc": "True",
    "ch": "c = aleph_1",
    "not_ch": "aleph_1 < c",
    "gap_aleph1_c": "aleph_2 < c",
    "gap_c_power": "succ(c) < 2^c",
    "singular_gap_aleph1_c": "aleph_omega <= c",
    "singular_gap_c_power": "aleph_(i+omega) < 2^c, where c = aleph_i",
    "measurable": "a measurable cardinal exists",
}
AXIOM_LITERALS = {
    "ch": "ch",
    "not_ch": "~ch",
    "gap_aleph1_c": "continuum-above-aleph-two",
    "singular_gap_aleph1_c": "continuum-at-least-aleph-omega",
    "measurable": "~no-measurable-cardinals",
}
BASE_THEOREMS = {
    "ordinal": "ordinal-lower-topology-sizes-and-covers",
    "finite": "ordinal-indiscrete-fibres-finite-levels",
    "constant": "ordinal-indiscrete-fibres-constant-off-finite",
    "growing": "ordinal-indiscrete-fibres-unbounded-finite",
}
LEAN = {
    "ordinal-lower-uncountable-closed": "LowerOrdinal.uncountableClosed_iff",
    "ordinal-lower-closed-tails": "LowerOrdinal.closed_tests",
    "ordinal-lower-countable-sum": "LowerOrdinal.countable_sum_initial",
    "product-pseudonormal-countable-closed-test": "UltraconnectedProduct.pseudonormal_iff",
    "alexandrov-generic-focal-no-isolated-no-closed-stabilizers":
        "PointStabilizers.of_generic_focal",
    "nontrivial-stabilizers-not-t0-not-indiscrete-four-points":
        "PointStabilizers.four_of_not_t0_not_indiscrete",
    "ordinal-lower-topology-sizes-and-covers": "LowerOrdinal.properties",
    "ordinal-indiscrete-fibres-finite-levels": "OrdinalFibres.exists_finite_levels",
    "ordinal-indiscrete-fibres-constant-off-finite": "OrdinalFibres.exists_constant_off_finite",
    "ordinal-indiscrete-fibres-unbounded-finite": "OrdinalFibres.exists_unbounded_finite",
    "ordinal-indiscrete-fibres-prescribed-sizes": "OrdinalFibres.exists_with_sizes",
    "initial-ordinal-lower-topology": "LowerOrdinal.initial",
    "non-toronto-ordinal-lower-topologies": "LowerOrdinal.exists_nonToronto",
    "toronto-artinian-chain-cardinal": "LowerOrdinal.torontoCardinal_iff",
    "toronto-artinian-chain-intervals": "LowerOrdinal.toronto_intervals",
    "toronto-artinian-chain-continuum-interval": "LowerOrdinal.continuum_intervals",
    "toronto-artinian-chain-larger": "LowerOrdinal.larger_toronto",
    "toronto-artinian-chain-above-power": "LowerOrdinal.above_power",
    "cardinality-at-most-2-to-c-implies-below-measurable": "BelowMeasurable.two_continuum",
}


def validate_pages(*directories: Path) -> dict[str, str]:
    """Require the exact named Lean declarations and the two exclusion clauses."""
    import yaml
    result = {}
    for page, short_name in LEAN.items():
        path = next((f for d in directories if (f := d / (page + ".md")).is_file()), None)
        require(path is not None, "missing theorem page", page)
        data = yaml.safe_load(path.read_text().split("---", 2)[1])
        full_name = "TopologyByExample." + short_name
        require(data["status"] == "lean" and data["lean"] == full_name,
                "incorrect theorem linkage", path)
        if page in EXCLUSIONS:
            require(data["kind"] == "implication" and not data.get("axioms")
                    and set([*data["hypotheses"], "~" + data["conclusion"]])
                    == set(EXCLUSIONS[page]), "incorrect refutation", path)
        elif page == "cardinality-at-most-2-to-c-implies-below-measurable":
            require(data["kind"] == "implication" and not data.get("axioms")
                    and data["hypotheses"] == ["cardinality-at-most-2-to-c"]
                    and data["conclusion"] == "below-measurable", "incorrect bound", path)
        else:
            require(data["kind"] == "general", "incorrect construction page", path)
        result[page] = full_name
    return result


def required_condition(m: Mapping[str, bool]) -> str:
    """Compute the necessary cardinal constraint directly from the complete profile."""
    if m["countable"]:
        return "zfc"
    if not m["below-measurable"]:
        return "measurable"
    if m["cardinality-aleph-one"]:
        return "ch" if m["cardinality-c"] else "not_ch"
    if m["cardinality-c"]:
        return "not_ch"
    countable_cofinality = m["hereditarily-connected"] and m["t0"] and m["toronto"] and m["lindelof"]
    if m["cardinality-less-than-c"]:
        return "singular_gap_aleph1_c" if countable_cofinality else "gap_aleph1_c"
    if m["cardinality-less-than-2-to-c"]:
        return "singular_gap_c_power" if countable_cofinality else "gap_c_power"
    return "zfc"


def references(w: Witness) -> list[str]:
    """Links for the topology and the conditional cardinality choice."""
    r = [BASE_THEOREMS[w.kind]]
    if w.kind != "ordinal":
        r.append("ordinal-indiscrete-fibres-prescribed-sizes")
    if w.shape is not None:
        r.append("ordinal-lower-topology-sizes-and-covers")
        if w.shape.tail == "initial":
            r.append("initial-ordinal-lower-topology")
            if w.kind == "ordinal":
                r.append("toronto-artinian-chain-cardinal")
        else:
            r.append("non-toronto-ordinal-lower-topologies")
    if w.cell.name in ("aleph1_to_c", "c_to_power"):
        r.append("toronto-artinian-chain-intervals")
        if w.cell.name == "aleph1_to_c":
            r.append("toronto-artinian-chain-continuum-interval")
    if w.cell.name in ("above_power_small", "above_power_large"):
        r.append("toronto-artinian-chain-above-power")
        r.append("toronto-artinian-chain-larger")
    else:
        r.append("cardinality-at-most-2-to-c-implies-below-measurable")
    require(set(r) <= LEAN.keys(), "unknown proof reference", r)
    return list(dict.fromkeys(r))


def matches(m, literals):
    return all(m[p.lstrip("~")] == (not p.startswith("~")) for p in literals)


def encode(m, properties):
    return "".join("1" if m[p] else "0" for p in properties)


def classify(properties, clauses, candidates):
    """Check the proof seeds by SAT, returning one evidence record per complete profile.

    Only the clauses over the original properties are used. A selector guards
    each blocked complete model, so the other uniqueness probes may disable it.
    """
    from pysat.solvers import Solver
    allp = tuple(properties)
    lookup = {p: i + 1 for i, p in enumerate(allp)}
    require(len(lookup) == len(allp), "duplicate property names")
    clauses = tuple(tuple(c) for c in clauses)
    require(all(1 <= abs(lit) <= len(allp) for c in clauses for lit in c),
            "invalid variable in ZFC theory")
    rows = list(candidates)
    require(all(m.keys() == lookup.keys() and all(type(v) is bool for v in m.values())
                and matches(m, AMBIENT) for m in rows), "invalid candidate")
    # Independently check both soundness and completeness of the target list.
    with Solver(name="g4", bootstrap_with=clauses) as s:
        for p in AMBIENT:
            s.add_clause([lookup[p]])
        for m in rows:
            assignment = [lookup[p] if m[p] else -lookup[p] for p in allp]
            require(s.solve(assumptions=assignment), "duplicate or impossible row", encode(m, allp))
            s.add_clause([-lit for lit in assignment])
        require(not s.solve(), "candidate list is incomplete")
    hits, misses, extra = match(rows)
    if extra:
        raise AssertionError(("construction has no candidate", next(iter(extra))))
    ledger = {}
    for m in misses:
        reasons = [name for name, conjunction in EXCLUSIONS.items() if matches(m, conjunction)]
        if not reasons:
            raise AssertionError(("unexplained candidate", m))
        ledger[encode(m, allp)] = {"kind": "excluded", "theorem": reasons[0]}
    with Solver(name="g4", bootstrap_with=clauses) as s:
        for i, (w, m) in enumerate(hits.items(), 1):
            seed = w.facts()
            require(all(m[p] == v for p, v in seed.items()), "incorrect match", w)
            require(not any(matches(m, conj) for conj in EXCLUSIONS.values()),
                    "refuted construction", w)
            require(w.condition() == required_condition(m),
                    "cardinal assumption and necessary condition differ", w)
            assumptions = [lookup[p] if v else -lookup[p] for p, v in seed.items()]
            if not s.solve(assumptions=assumptions):
                raise AssertionError(("inconsistent witness", w))
            flag = len(allp) + i
            s.add_clause([-flag, *(-lookup[p] if m[p] else lookup[p] for p in allp)])
            if s.solve(assumptions=[flag, *assumptions]):
                raise AssertionError(("ambiguous witness", w, s.get_model()[:len(allp)]))
            code = encode(m, allp)
            if code in ledger:
                raise AssertionError(("duplicate profile", code))
            ledger[code] = {
                "kind": w.kind, "condition": w.condition(), "cardinal": w.cell.name,
                "choice": w.cardinal_choice(),
                "shape": asdict(w.shape) if w.shape else None, "sizes": list(w.sizes),
                "default": w.default, "proved": seed, "references": references(w),
            }
    require(len(ledger) == len(rows), "ledger size mismatch")
    return ledger


def variants(record):
    """Yield all closed-size options for an infinite T0 ordinal record."""
    if record["kind"] != "ordinal" or record["shape"] is None:
        return
    tail = record["shape"]["tail"]
    uncountable = not record["proved"]["countable"]
    large = tail == "omega1" or tail == "initial" and uncountable
    yield dict(record, all_closed_uncountable=large,
               references=record["references"] + ["ordinal-lower-closed-tails"])
    if tail == "omega" and uncountable:
        # k * omega has each intervening tail uncountable, including at the
        # singular cardinals k. The original k + omega had a countable tail.
        yield dict(record, all_closed_uncountable=True,
                   shape=dict(record["shape"], tail="times_omega"),
                   references=record["references"] + ["ordinal-lower-countable-sum"])


def classify_bits(theory):
    """Export integer profile keys in the convention of profile_dag.TheoryCNF."""
    from topology_by_example.profile_dag import decode_profile
    props = theory.all_props
    require(all(theory.var[p] == i for i, p in enumerate(props, 1)),
            "CNF variable order must agree with property order")
    bits, truncated = theory.enumerate_models(props, AMBIENT)
    require(not truncated, "truncated enumeration")
    rows = (decode_profile(b, props) for b in bits)
    ledger = classify(props, theory.zfc_clauses, rows)
    indexed = {int(code[::-1], 2): entry for code, entry in ledger.items()}
    require(indexed.keys() == set(bits), "inconsistent bit conversion")
    return indexed
