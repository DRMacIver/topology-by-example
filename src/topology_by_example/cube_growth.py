"""Construction-first search for full cubes across different kinds of witnesses.

The search tree contains only full cubes. A job on the boundary is either
an untried child or a child waiting for a specific smaller construction.
All axis sets are masks in a fixed property order. Witness masks, in
contrast, index rows of the catalogue or of an individual sum pool.
"""

from __future__ import annotations

from collections import Counter
from dataclasses import dataclass
from hashlib import sha256
from itertools import combinations, product
import json
from random import Random

from pysat.card import CardEnc
from pysat.solvers import Solver

from .finite_sums import EULER, HFPP
from .full_cubes import Pool


def _bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask -= bit


def _first(mask):
    return (mask & -mask).bit_length() - 1


def _blocking_face(mask, cuts):
    """Find the first contained cut, keeping the catalogue's priority on ties."""
    # Early layers have few subfaces but can already have thousands of
    # unrelated gaps. Membership tests avoid scanning them for each face.
    if 1 << mask.bit_count() < len(cuts):
        hit = None
        face = mask
        while True:
            if face in cuts:
                if hit is not None:
                    break
                hit = face
            if not face:
                return hit
            face = (face - 1) & mask
    return next((cut for cut in cuts if mask & cut == cut), None)


@dataclass
class Sums:
    pool: Pool
    labels: tuple
    laws: dict
    euler: bool = False
    # The correction spaces can change these signs. They are usable only
    # for rows requesting the change, never as a free cube coordinate.
    must_change: frozenset[str] = frozenset()
    signed: bool = False

    def __post_init__(self):
        if self.signed and not self.euler:
            raise ValueError("signed corrections need the Euler switch")
        if self.euler and not self.pool.marked:
            raise ValueError("Euler correction requires a marked pool")
        if self.must_change and (not self.euler or not self.must_change <= self.laws.keys()):
            raise ValueError("expected one-sided Euler coordinates from the sum laws")

    def cube(self, axes):
        """A simultaneous proof for all faces, including the empty one."""
        props = [p for p in axes if not (p == HFPP and self.pool.marked or p == EULER and self.euler)]
        if not props or any(p not in self.laws or p in self.must_change for p in props):
            return None
        cube = self.pool.root
        for p in props:
            cube = self.pool.append(cube, p)
            if not all(cube.witnesses):
                return None
        proof = cube.certificate(self.labels, marked=self.pool.marked)
        if self.euler:
            proof["euler"] = "signed" if self.signed else True
        return proof

    def row(self, assignment):
        """Realise one sign pattern, allowing a supplier to change several bits."""
        pool = self.pool
        eligible = pool.suppliers
        laws = self.laws
        neutral = pool.neutral
        must_change = self.must_change
        marked = pool.marked
        euler = self.euler
        changes = []
        for p, value in assignment.items():
            if (p == HFPP and marked) or (p == EULER and euler):
                continue
            law = laws.get(p)
            if law is None:
                return None
            if value == law:
                if p in must_change:
                    return None
                eligible &= neutral[p]
                if not eligible:
                    return None
            else:
                changes.append(p)
        # A neutral marker differs from every selected supplier on an
        # invariant coordinate, so no supplier introduces a second copy.
        changed = pool.changed
        masks = []
        if marked or not changes:
            base = eligible & pool.root.witnesses[0]
            if not base:
                return None
            if marked:
                for p in changes:
                    base &= neutral[p]
                    if not base:
                        return None
            masks.append(base)
        for p in changes:
            m = eligible & changed[p]
            if not m:
                return None
            masks.append(m)
        labels = self.labels
        proof = {"summands": [labels[(m & -m).bit_length() - 1] for m in masks],
                 "marked": marked,
                 "double": marked and assignment.get(HFPP) is False}
        if euler:
            proof["euler_zero"] = assignment.get(EULER, True)
            if self.signed:
                proof["corrections"] = "signed"
        return proof


class Witnesses:
    """Checked recipes, replayed cubes and sum constructions, all reusable by restriction."""

    def __init__(self, props, rows, seeds=None, sums=()):
        self.props = tuple(props)
        self.seeds = seeds or {}
        self.sums = sums
        self.masks = {(p, v): 0 for p in self.props for v in (False, True)}
        self.names = []
        for i, (name, row) in enumerate(rows):
            self.names.append(name)
            bit = 1 << i
            for p, v in row.items():
                if (p, v) in self.masks:
                    self.masks[p, v] |= bit
        self.all_rows = (1 << len(self.names)) - 1

    def compressed(self, props):
        for name, axes in self.seeds.items():
            if all(p in axes for p in props):
                return {"projection": name}
        for sums in self.sums:
            if certificate := sums.cube(props):
                return {"sum": certificate}
        return None

    def row(self, assignment):
        possible = self.all_rows
        masks = self.masks
        for key in assignment.items():
            possible &= masks[key]
            if not possible:
                break
        if possible:
            return self.names[(possible & -possible).bit_length() - 1]
        for sums in self.sums:
            if witness := sums.row(assignment):
                return witness
        return None

    def catalogue_bound(self, *, extensions=None):
        """Bound all mixtures of these row algorithms, ignoring the enumeration limit.

        Outside the sum laws and independent switches, only direct rows or
        a whole seed work. Project away HFPP. Each singleton change must be supplied
        by a direct row or one summand with all the other signs neutral.
        Drop all restrictions on the base, markers and mixing between pools.
        For a cube containing Euler, restrict to the Euler-zero face. Only
        direct witnesses with that sign and corrected sums can supply it.
        Pass a frontier to enumerate ties on this face and screen the
        extensions possible with one more signature.
        """
        bound = max((len(set(self.props).intersection(s)) for s in self.seeds.values()), default=0)
        direct = max(0, len(self.names).bit_length() - 1)
        ordinary = self._singleton_bound(False)
        upper = max(bound, direct, ordinary["relaxed_dimension"] + int(HFPP in self.props))
        if EULER in self.props and any(s.euler for s in self.sums):
            corrected = self._singleton_bound(True, extensions=extensions)
            ordinary["euler_zero_face"] = corrected
            # Outside the corrected laws the entire positive face needs
            # distinct direct inputs. A one-sided law only requires them
            # on its neutral half, with both Euler and that sign fixed.
            count = self.masks[EULER, True].bit_count()
            corrected["direct_upper"] = max(0, count.bit_length() - 1)
            for s in self.sums:
                for p in s.must_change:
                    neutral = self.masks[EULER, True] & self.masks[p, s.laws[p]]
                    corrected["direct_upper"] = max(corrected["direct_upper"],
                                                    neutral.bit_count().bit_length())
            upper = max(upper, corrected["direct_upper"] + 1,
                        corrected["relaxed_dimension"] + 1 + int(HFPP in self.props))
        return {**ordinary, "direct_upper": direct, "seed_upper": bound, "upper_dimension": upper}

    def _singleton_bound(self, euler, *, extensions=None):
        pools = [s for s in self.sums if not euler or s.euler]
        conventions = {}
        laws = {}
        for s in pools:
            for p, v in s.laws.items():
                if p in (HFPP, EULER) or conventions.setdefault(p, v) != v:
                    raise ValueError("incompatible sum conventions")
                if not euler or p not in s.must_change:
                    laws[p] = v
        if not laws:
            return {"relaxed_dimension": 0}
        rows = {"0" * len(laws)}

        def include(n, neutral, changed):
            # A column missing from a pool cannot prove either sign.
            if not n:
                return
            columns = []
            for p in laws:
                zero = f"{neutral.get(p, 0):0{n}b}"
                one = f"{changed.get(p, 0):0{n}b}"
                columns.append("".join("0" if a == "1" else "1" if b == "1" else "?"
                                       for a, b in zip(zero, one, strict=True)))
            rows.update("".join(bits) for bits in zip(*columns, strict=True))

        allowed = self.masks[EULER, True] if euler else self.all_rows
        include(len(self.names), {p: self.masks[p, v] & allowed for p, v in laws.items()},
                {p: self.masks[p, not v] & allowed for p, v in laws.items()})
        for s in pools:
            include(len(s.labels), s.pool.neutral, s.pool.changed)
        pool = Pool(tuple(laws), sorted(rows))
        report = {"columns": len(laws), "inputs": len(rows)}
        if extensions is not None:
            axes, nodes = pool.maxima(restarts=8, swaps=60)
            # Ties in the relaxation need not have any actual witnesses.
            # Recheck all switches and marker restrictions in the original pools.
            switches = [p for p in (HFPP, EULER) if p in self.props]
            verified = sum(self.compressed((*ps, *switches)) is not None for ps in axes)
            return {**report, "nodes": nodes, "relaxed_dimension": len(axes[0]),
                    "relaxed_maxima": axes, "verified_with_switches": verified,
                    "one_signature": self._extensions(pool, laws, axes, extensions)}
        cube, nodes, complete = pool.grow(restarts=8, swaps=60)
        assert complete
        return {**report, "nodes": nodes, "relaxed_dimension": len(cube.properties)}

    def _extensions(self, pool, laws, maxima, frontier):
        """Necessary conditions for adding one column with one new Euler-zero input.

        An input cannot supply two different singleton changes on the same
        projection. Delete the change it supplies. All other singletons must
        already exist and must be neutral in the deleted column. The neutral
        row itself is free in the relaxation.
        """
        excluded, pending = [], []
        for index, props in enumerate(maxima):
            cube = pool.build(props)
            for p in pool.properties:
                if p in props or not all(m & pool.neutral[p] for m in cube.witnesses[1:]):
                    continue
                row = {q: laws[q] for q in props}
                row.update({p: not laws[p], EULER: True})
                if HFPP in self.props:
                    obstruction = (frontier.obstruction({**row, HFPP: True}) or
                                   frontier.obstruction({**row, HFPP: False}))
                else:
                    obstruction = frontier.obstruction(row)
                entry = {"maximum_index": index, "change": p}
                if obstruction:
                    excluded.append({**entry, **obstruction})
                else:
                    pending.append({**entry, "required": row})
        return {"excluded": excluded, "pending": pending}

    def fingerprint(self):
        h = sha256()
        h.update(repr((self.props, self.names, self.seeds)).encode())
        for mask in self.masks.values():
            h.update(mask.to_bytes((len(self.names) + 7) // 8))
        for s in self.sums:
            h.update(repr((s.laws, s.labels, s.pool.marked, s.euler, s.signed,
                           sorted(s.must_change))).encode())
            for m in (s.pool.root.witnesses[0], *s.pool.neutral.values(), *s.pool.changed.values()):
                h.update(m.to_bytes((len(s.labels) + 7) // 8))
        return h.hexdigest()


class Growth:
    """Depth-first branch and bound with a separate queue of suspended branches.

    'deferred' is a list of reviewed signed rows with reasons. Never infer
    a mathematical obstruction from a missing construction or a deferral.
    """

    def __init__(self, witnesses, frontier, *, deferred=(), samples=16, limit=10):
        self.w = witnesses
        self.sat = frontier
        self.props = witnesses.props
        self.bit = {p: 1 << i for i, p in enumerate(self.props)}
        if (len(self.props) != len(self.bit) or not self.bit.keys() <= frontier.theory.var.keys()
                or min(samples, limit) < 0):
            raise ValueError("invalid axis order or search budget")
        self.universe = (1 << len(self.props)) - 1
        self.limit, self.samples = limit, samples
        self.parked = {}
        for entry in deferred:
            row = entry["row"]
            if not entry["reason"] or not row or any(type(v) is not bool for v in row.values()):
                raise ValueError("need a reviewed signed row and a reason")
            if not row.keys() <= frontier.theory.var.keys():
                raise ValueError("unknown deferred property")
            if row.keys() <= self.bit.keys():
                self.parked[self.mask(row)] = entry
        # Each clause forbids one assignment on its support. All regimes
        # have separate consistency certificates. Never conjoin the regimes.
        self.cuts = {}
        for guard, clauses in frontier.regimes:
            for clause in clauses:
                if any(-i in clause for i in clause):
                    continue
                row = {frontier.theory.all_props[abs(i)-1]: i < 0 for i in clause}
                if row.keys() <= self.bit.keys():
                    self.cuts.setdefault(self.mask(row), {"assumptions": list(guard), "forbidden": row})
        self.learned = {}
        self.edges = {b: 0 for b in _bits(self.universe)}
        self.other = set()
        for cut in self.cuts:
            self._index(cut)
        self.valid = {0: {"empty": True}}
        self.gaps = {}
        self.waiting = {}
        self.stack = [[0, self.universe]]
        self.suspended = []
        self.thirds = {}
        self.implications = []
        self.cap = len(self.props)
        self.bound_budget = 0
        self.bound_rows = 0
        self.steps = 0
        self.best = 0
        for name, axes in witnesses.seeds.items():
            mask = self.mask(self.bit.keys() & set(axes))
            if self.candidates(mask, 0) is None:
                raise ValueError("a seed contradicts the theory")
            self._accept(mask, {"projection": name})

    def mask(self, props):
        return sum(self.bit[p] for p in set(props))

    def names(self, mask):
        return [self.props[_first(b)] for b in _bits(mask)]

    def _accept(self, mask, proof):
        if any(mask & c == c for c in self.parked):
            raise ValueError("a construction settles a deferred row, review the deferral")
        self.valid[mask] = proof
        if mask.bit_count() > self.best.bit_count():
            self.best = mask

    def _index(self, cut):
        if cut.bit_count() == 2:
            a, b = _bits(cut)
            self.edges[a] |= b
            self.edges[b] |= a
        else:
            self.other.add(cut)

    def _learn(self, result):
        cut = self.mask(result["forbidden"])
        if cut in self.valid or any(all(p in axes for p in result["forbidden"])
                                    for axes in self.w.seeds.values()):
            raise ValueError("an obstruction contradicts a construction")
        self._index(cut)
        self.learned[cut] = self.cuts[cut] = result
        return cut

    @staticmethod
    def _patterns_near_constants(n):
        full = (1 << n) - 1
        if n <= 3:
            return list(range(full + 1))
        return [0, full, *(1 << i for i in range(n)), *(full ^ (1 << i) for i in range(n))]

    def _patterns(self, axes):
        n = len(axes)
        rng = Random(repr(axes))
        first = self._patterns_near_constants(n)
        if n > 3:
            first.extend(rng.getrandbits(n) for _ in range(self.samples))
        seen = set(first)
        yield from dict.fromkeys(first)
        if n <= self.limit:
            yield from (i for i in range(1 << n) if i not in seen)

    def _rows(self, mask):
        axes = self.names(mask)
        recipes, missing = {}, []
        for bits in self._patterns(axes):
            row = {p: bool(bits & (1 << j)) for j, p in enumerate(axes)}
            recipe = self.w.row(row)
            if recipe is not None:
                recipes[str(bits)] = recipe
            elif bad := self.sat.obstruction(row):
                return self._learn(bad)
            else:
                missing.append(row)
        if not missing and len(recipes) == 1 << len(axes):
            self._accept(mask, {"rows": recipes})
            return None
        self.gaps[mask] = {"missing": missing, "sampled": len(missing) + len(recipes),
                           "exhaustive": len(missing) + len(recipes) == 1 << len(axes)}
        return mask

    def require(self, mask):
        """Return a blocking face, or None after constructing all assignments.

        A single replayed family can discharge the entire down-set at once.
        Otherwise no row of the new cube is tried until every deletion works.
        """
        if mask in self.valid:
            return None
        for b in _bits(mask):
            if conflict := self.edges[b] & mask:
                return b | (conflict & -conflict)
        if self.thirds:
            for a, b in combinations(_bits(mask), 2):
                if conflict := self.thirds.get(a | b, 0) & mask:
                    return a | b | (conflict & -conflict)
        for cuts in (self.other, self.parked, self.gaps):
            if block := _blocking_face(mask, cuts):
                return block
        if proof := self.w.compressed(self.names(mask)):
            self._accept(mask, proof)
            return None
        for bit in _bits(mask):
            child = mask ^ bit
            if block := self.require(child):
                self.waiting[mask] = child
                return block
        return self._rows(mask)

    def pairs(self):
        """Construct the first two layers before choosing a branch order."""
        singles = [b for b in _bits(self.universe) if self.require(b) is None]
        for a, b in combinations(singles, 2):
            mask = a | b
            if self.edges[a] & b or mask in self.valid or mask in self.parked:
                continue
            if proof := self.w.compressed(self.names(mask)):
                self._accept(mask, proof)
            else:
                self._rows(mask)

    def _forced_extension(self, axes, p):
        """Try the constant rows and single changes for each choice of switches.

        Only a forced sign can exclude an addition. A satisfiable call
        gives no evidence for the construction of any new face.
        """
        switches = [q for q in (HFPP, EULER) if q in axes]
        ordinary = [q for q in axes if q not in switches]
        for bits in self._patterns_near_constants(len(ordinary)):
            row = {q: bool(bits & (1 << j)) for j, q in enumerate(ordinary)}
            for signs in product((True, False), repeat=len(switches)):
                row.update(zip(switches, signs))
                cut = (self.sat.obstruction({**row, p: True}) or
                       self.sat.obstruction({**row, p: False}))
                if cut:
                    if p not in cut["forbidden"]:
                        raise ValueError("an obstruction contradicts the parent")
                    return self._learn(cut)
        return None

    def _extend_one(self, parent, bit):
        """Check the new singleton, pairs and triples before going deeper."""
        for n in range(3):
            for face in combinations(_bits(parent), n):
                if block := self.require(bit | sum(face)):
                    return block
        return self.require(parent | bit)

    def extend(self, parents, *, through=None, additions=None):
        """Try each distinct one-axis extension of the given witnessed cubes.

        Keep the global queue intact. Several parents may lead to the same
        child, so count children separately from parent/axis choices. Inspect
        the small faces involving the added axis first, sharing the answers
        across parents. Every positive result still goes through require().
        """
        if through is not None and through < 1:
            raise ValueError("expected a positive face size")
        if additions is not None:
            additions = dict.fromkeys(additions)
            if through is None or not additions.keys() <= self.bit.keys():
                raise ValueError("expected search axes and a face size")
        parents = sorted(set(parents))
        if any(p not in self.valid for p in parents):
            raise ValueError("extensions need validated parents")
        children = {}
        for parent in parents:
            for bit in _bits(self.universe ^ parent):
                children.setdefault(parent | bit, []).append(bit)

        blocked = {}
        for parent in parents:
            options = self.candidates(parent, self.universe)
            if options is None:
                raise ValueError("a validated parent contradicts the theory")
            axes = self.names(parent)
            for b in _bits(options):
                child = parent | b
                if b != children[child][0] or child in self.valid:
                    continue
                if self._forced_extension(axes, self.props[_first(b)]):
                    continue
                if block := self._extend_one(parent, b):
                    blocked[child] = block

        if through is None:
            return self._extension_report(len(parents), children, blocked)
        # A first missing deletion suffices to suspend a branch. For research
        # we can additionally expose all independent gaps on its small faces.
        # Each new obstruction immediately prunes the other affected branches.
        faces = {}
        for p in self.props if additions is None else additions:
            bit = self.bit[p]
            targets = [child for child in blocked if bit in children[child]
                       and self.candidates(child, 0, working=True) is not None]
            if targets:
                faces[p] = self._extension_faces(bit, targets, through)
        report = self._extension_report(len(parents), children, blocked)
        return {**report, "faces": faces}

    def _extension_faces(self, bit, targets, through):
        """Count distinct faces containing bit, in order of dimension.

        A missing assignment belongs to the first face on which it is
        needed. Supersets blocked by that face count separately as waiting.
        """
        layers = []
        for size in range(1, through + 1):
            faces = Counter(bit | sum(face) for child in targets
                            for face in combinations(_bits(child ^ bit), size - 1))
            if not faces:
                break
            gaps = []
            validated = excluded = waiting = 0
            for mask, count in faces.most_common():
                block = self.require(mask)
                if block is None:
                    validated += 1
                elif block in self.gaps and mask == block:
                    gaps.append({"axes": self.names(mask), "children": count, **self.gaps[mask]})
                elif block in self.gaps:
                    waiting += 1
                else:
                    excluded += 1
            layers.append({"size": size, "children": len(targets), "faces": len(faces),
                           "validated": validated, "excluded": excluded, "waiting": waiting,
                           "gaps": gaps})
            if not validated:
                break
            if excluded:
                targets = [m for m in targets if self.candidates(m, 0, working=True) is not None]
        return layers

    def _extension_report(self, parents, children, blocked):
        # Later calls can learn a smaller cut covering an earlier gap.
        hits = Counter()
        pending = Counter()
        solved, deferred = [], []
        for child, additions in children.items():
            if child in self.valid:
                solved.append(self.names(child))
            elif child in blocked and self.candidates(child, 0) is not None:
                if self.candidates(child, 0, working=True) is None:
                    deferred.append(self.names(child))
                else:
                    hits[blocked[child]] += 1
                    pending.update(self.names(sum(additions)))
        return {"parents": parents, "children": len(children),
                "excluded": len(children) - len(deferred) - len(solved) - hits.total(),
                "validated": solved, "deferred": deferred, "pending": hits.total(),
                "pending_by_addition": dict(pending.most_common()),
                "gaps": [{"axes": self.names(m), "children": n, **self.gaps[m]}
                         for m, n in hits.most_common()]}

    def euler_layer(self, sums, size, *, pairs=False):
        """Grow a witnessed layer, prioritising children missing just one input.

        Retain the marker and all previous single changes. Their witnesses
        may be replaced, but each must allow the new coordinate to stay
        neutral. The new change may require a different construction or a
        row-by-row proof. Skipping other children here leaves them in the
        unrestricted branch-and-bound search.
        """
        if (sums not in self.w.sums or not sums.euler or sums.must_change
                or not {EULER, HFPP} <= self.bit.keys()):
            raise ValueError("expected a two-sided Euler pool with both switches")
        pool = sums.pool
        if size < 3 or not set(pool.properties) <= self.bit.keys():
            raise ValueError("expected a nonempty projection in the search vocabulary")
        layer, nodes = pool.layer(size - 2)
        children, blocked, joins = {}, {}, {}
        switches = self.bit[EULER] | self.bit[HFPP]
        columns = self.mask(pool.properties)
        for axes in layer:
            parent = self.mask(axes) | switches
            cube = pool.build(axes)
            if parent not in self.valid:
                # The simultaneous family discharges every deletion.
                proof = cube.certificate(sums.labels, marked=True)
                self._accept(parent, {"sum": {**proof, "euler": "signed" if sums.signed else True}})
            options = self.candidates(parent, columns)
            if options is None:
                raise ValueError("a validated parent contradicts the theory")
            compatible = {}
            for bit in _bits(options):
                p = self.props[_first(bit)]
                witnesses = tuple(w & pool.neutral[p] for w in cube.witnesses)
                if not all(witnesses):
                    continue
                if pairs:
                    # Each old supplier must allow *both* new signs to
                    # stay neutral at once, including the same marker.
                    for other, previous in compatible.items():
                        if all(w & pool.neutral[p] for w in previous):
                            joins.setdefault(parent | bit | other, set()).add(bit | other)
                    compatible[bit] = witnesses
                child = parent | bit
                additions = children.setdefault(child, [])
                additions.append(bit)
                if len(additions) > 1 or child in self.valid:
                    continue
                # Test smaller obligations first. A missing face, even a
                # very frequent one, never creates an exclusion.
                gap = _blocking_face(child, self.gaps)
                if gap or (gap := self._extend_one(parent, bit)):
                    blocked[child] = gap
        extra = {"joins": self._layer_joins(sums, joins)} if pairs else {}
        return {"nodes": nodes, **self._extension_report(len(layer), children, blocked), **extra}

    def _layer_joins(self, sums, joins):
        """Check which two one-step branches can still lead to a common cube.

        Even for suspended siblings, known implications on a witnessed
        parent's neutral row can rule out the joint extension. Never enter
        the joint branch until both siblings have complete constructions.
        """
        pending, deferred, validated = [], [], []
        for mask, pairs in joins.items():
            if self.candidates(mask, 0) is None:
                continue
            if self.candidates(mask, 0, working=True) is None:
                deferred.append(self.names(mask))
                continue
            for pair in sorted(pairs):
                if mask in self.valid:
                    break
                if self._incompatible(sums, mask, pair):
                    break
                if all(mask ^ b in self.valid for b in _bits(pair)):
                    # require checks every other deletion as well.
                    self.require(mask)
                    break
            if mask in self.valid:
                validated.append(self.names(mask))
            elif self.candidates(mask, 0) is not None:
                pending.append({"axes": self.names(mask),
                                "additions": [self.names(p) for p in sorted(pairs)]})
        # A cut learned on a later branch may also rule out an earlier one.
        pending = [r for r in pending if self.candidates(self.mask(r["axes"]), 0) is not None]
        deferred = [r for r in deferred if self.candidates(self.mask(r), 0) is not None]
        return {"considered": len(joins), "pending": pending, "deferred": deferred,
                "validated": validated,
                "excluded": len(joins) - len(pending) - len(validated) - len(deferred)}

    def _incompatible(self, sums, mask, pair):
        varying = self.names(pair) + [HFPP, EULER]
        row = {p: sums.laws[p] for p in self.names(mask) if p not in varying}
        for signs in product((True, False), repeat=len(varying)):
            row.update(zip(varying, signs))
            if cut := self.sat.obstruction(row):
                if not pair & self.mask(cut["forbidden"]):
                    raise ValueError("an obstruction contradicts the parent")
                self._learn(cut)
                return True
        return False

    def greedy(self, restarts=16):
        """Improve the incumbent by constructive walks before exhaustive branching.

        Each pool adds one axis at a time while retaining simultaneous
        witnesses. Recheck the resulting prefixes through the normal face
        validator. No pool-specific conflict affects the global queue.
        """
        if restarts < 1:
            raise ValueError("greedy growth needs a positive restart count")
        for sums in self.w.sums:
            if sums.must_change:
                # The ordinary corrected pools already search the two-sided laws.
                continue
            cube, _, _ = sums.pool.search(restarts=restarts, swaps=100)
            axes = [p for p in cube.properties if p in self.bit]
            if not axes:
                continue
            if sums.pool.marked and HFPP in self.bit:
                axes.append(HFPP)
            if sums.euler and EULER in self.bit:
                axes.append(EULER)
            if len(axes) <= self.best.bit_count():
                continue
            mask = 0
            for p in axes:
                mask |= self.bit[p]
                if self.require(mask) is not None:
                    break

    def _partition(self):
        """Disjoint pair-conflict cliques. At most one axis per class."""
        conflicts = self.edges
        left = self.universe
        while left:
            # Give the most constrained vertex first choice of partners,
            # then retain as many common neighbours as possible.
            group = min(_bits(left), key=lambda b: (conflicts[b] & left).bit_count())
            left ^= group
            choices = left & conflicts[group]
            while choices:
                bit = max(_bits(choices), key=lambda b: ((conflicts[b] & choices).bit_count(),
                                                         -(conflicts[b] & left).bit_count()))
                group |= bit
                left ^= bit
                choices &= conflicts[bit]
            yield group

    def _triples(self):
        """Propagate the four rows of each constructed pair in the unconditional theory.

        A forced sign forbids the opposite sign. Store the signed premises and two
        bit sets of forbidden conclusions. Every triple has three witnessed pairs
        and is indexed from all three sides, though only one proof is needed.
        """
        var = self.sat.theory.var
        bits = {var[p]: b for p, b in self.bit.items()}
        adjacent = dict.fromkeys(bits.values(), 0)
        for m in self.valid:
            if m.bit_count() == 2:
                a, b = _bits(m)
                adjacent[a] |= b
                adjacent[b] |= a
        with Solver(name="g4", bootstrap_with=self.sat.theory.zfc_clauses) as sat:
            for i, j in combinations(sorted(bits), 2):
                a, b = bits[i], bits[j]
                if not adjacent[a] & b:
                    continue
                left = adjacent[a] & adjacent[b] & ~self.thirds.get(a | b, 0)
                for x, y in ((i, j), (i, -j), (-i, j), (-i, -j)):
                    if not left:
                        break
                    ok, forced = sat.propagate(assumptions=[x, y])
                    if not ok:
                        raise ValueError("a constructed pair contradicts the theory")
                    yes = no = 0
                    for z in forced:
                        c = bits.get(abs(z), 0)
                        if not left & c:
                            continue
                        left ^= c
                        if z > 0:
                            no |= c
                        else:
                            yes |= c
                        self.thirds[a | c] = self.thirds.get(a | c, 0) | b
                        self.thirds[b | c] = self.thirds.get(b | c, 0) | a
                    if yes or no:
                        self.thirds[a | b] = self.thirds.get(a | b, 0) | yes | no
                        self.implications.append([x, y, yes, no])

    def _pattern_constraints(self, sat, ids, top, count):
        """Every full cube realises the restriction of each fixed ambient pattern.

        Use separate variables for every profile, including its unselected
        coordinates. Two rows may need different completions even on a
        property outside the search vocabulary.
        """
        rng = Random(0)
        theory = self.sat.theory
        for row in range(count):
            for clause in theory.zfc_clauses:
                sat.add_clause([i + top if i > 0 else i - top for i in clause])
            for i in sorted(ids.values()):
                positive = row == 0 if row < 2 else rng.random() < 0.5
                sat.add_clause([-i, top + i if positive else -top - i])
            top += theory.nvars
        return top

    def strengthen(self, conflicts, *, rows=0):
        """Tighten the root bound using only negative decisions on occupied classes.

        No model is read. A satisfiable or interrupted call leaves the last
        proved bound in force. A deferral or missing witness never yields a clause.
        """
        if conflicts <= 0 or rows < 0:
            raise ValueError("expected a positive conflict budget and nonnegative row count")
        if conflicts <= self.bound_budget and rows <= self.bound_rows:
            return
        conflicts = max(conflicts, self.bound_budget)
        rows = max(rows, self.bound_rows)
        if not self.bound_budget:
            self._triples()
            for mask in self.valid:
                if mask.bit_count() >= 3 and self._forbidden_thirds(mask) & mask:
                    raise ValueError("a triple contradicts a construction")
        ids = {b: self.sat.theory.var[p] for p, b in self.bit.items()}
        groups = list(self._partition())
        start = self.sat.theory.nvars + 1
        flags = list(range(start, start + len(groups)))
        with Solver(name="g4") as sat:
            for flag, group in zip(flags, groups, strict=True):
                sat.add_clause([-flag, *(ids[b] for b in _bits(group))])
            for cut in self.cuts:
                sat.add_clause([-ids[b] for b in _bits(cut)])
            for x, y, yes, no in self.implications:
                for b in _bits(yes | no):
                    sat.add_clause([-abs(x), -abs(y), -ids[b]])
            self.cap = min(self.cap, len(flags))
            top = self._pattern_constraints(sat, ids, start + len(flags), rows)
            while self.cap > self.best.bit_count():
                # An extension of this size must occupy at least this many
                # disjoint classes. Activate just the current threshold.
                enc = CardEnc.atleast(flags, self.cap, top_id=top)
                top = enc.nv + 1
                for clause in enc.clauses:
                    sat.add_clause([*clause, -top])
                sat.conf_budget(conflicts)
                if sat.solve_limited(assumptions=[top]) is not False:
                    break
                self.cap -= 1
        self.bound_budget = conflicts
        self.bound_rows = rows

    def _forbidden_thirds(self, mask):
        excluded = 0
        if self.thirds:
            for a, b in combinations(_bits(mask), 2):
                excluded |= self.thirds.get(a | b, 0)
        return excluded

    def candidates(self, mask, remaining, *, working=False):
        """Recompute E(C) against the current theory, including learned cores."""
        remaining &= self.universe ^ mask
        excluded = self._forbidden_thirds(mask)
        if excluded & mask:
            return None
        remaining &= ~excluded
        for b in _bits(mask):
            if self.edges[b] & mask:
                return None
            remaining &= ~self.edges[b]
        for cuts in (self.other, self.parked if working else ()):
            for c in cuts:
                need = c & ~mask
                if not need:
                    return None
                if need & (need - 1) == 0:
                    remaining &= ~need
        return remaining

    def _bound(self, mask, tail, groups):
        return min(self.cap, mask.bit_count() + sum(bool(g & tail) for g in groups))

    def advance(self, steps):
        """Visit up to 'steps' improving children, retaining untried siblings.

        The first child inherits all later possible additions. Siblings
        exclude the earlier ones. A gap suspends the entire child interval
        including all later choices, even if the gap is on a proper face.
        """
        if steps < 0:
            raise ValueError("negative step count")
        groups = tuple(self._partition())
        end = self.steps + steps
        while self.stack and self.steps < end:
            mask, rest = self.stack.pop()
            tail = self.candidates(mask, rest)
            if not tail or self._bound(mask, tail, groups) <= self.best.bit_count():
                continue
            bit = tail & -tail
            self.stack.append([mask, tail ^ bit])
            child = mask | bit
            self.steps += 1
            block = self.require(child)
            if block is None:
                self.stack.append([child, tail ^ bit])
            elif block in self.gaps or block in self.parked:
                self.suspended.append([child, tail ^ bit, block])

    def report(self):
        groups = tuple(self._partition())
        lower = self.best.bit_count()
        rigorous = working = lower
        hits = Counter()
        for jobs in (self.stack, self.suspended):
            for mask, rest, *block in jobs:
                tail = self.candidates(mask, rest)
                if tail is None:
                    continue
                upper = self._bound(mask, tail, groups)
                rigorous = max(rigorous, upper)
                if upper <= lower:
                    continue
                if self.parked:
                    tail = self.candidates(mask, tail, working=True)
                    if tail is None:
                        continue
                    upper = self._bound(mask, tail, groups)
                working = max(working, upper)
                if block and upper > lower:
                    hits[block[0]] += 1
        # Count a pair containing a forbidden singleton just once.
        pairs = Counter()
        for a, b in combinations(self.bit.values(), 2):
            m = a | b
            if a in self.cuts or b in self.cuts or m in self.cuts:
                pairs["excluded"] += 1
            elif m in self.valid:
                pairs["validated"] += 1
            elif a in self.parked or b in self.parked or m in self.parked:
                pairs["deferred"] += 1
            elif a in self.gaps or b in self.gaps or m in self.gaps:
                pairs["gaps"] += 1
            else:
                pairs["untried"] += 1
        return {
            "properties": len(self.props), "steps": self.steps, "lower": lower,
            "axes": self.names(self.best), "certificate": self.valid[self.best],
            "rigorous_upper": rigorous, "working_upper": working,
            "propagated_triples": sum((yes | no).bit_count() for _, _, yes, no in self.implications),
            "bound_rows": self.bound_rows,
            "untried_prefixes": len(self.stack), "learned": len(self.learned),
            "pairs": dict(pairs),
            "gaps": [{"axes": self.names(mask), "branches": count, **self.gaps[mask]}
                     for mask, count in hits.most_common()],
        }

    def _key(self):
        return sha256(repr((4, self.w.fingerprint(), self.sat.regimes, self.parked,
                            self.limit, self.samples)).encode()).hexdigest()

    def save(self, path):
        """Atomic local checkpoint. The evidence and queues have the same input key."""
        data = {k: getattr(self, k) for k in ("steps", "best", "stack", "suspended", "learned",
                                             "valid", "gaps", "waiting", "cap", "bound_budget",
                                             "thirds", "implications", "bound_rows")}
        tmp = path.with_suffix(path.suffix + ".tmp")
        tmp.write_text(json.dumps({"inputs": self._key(), "order": self.props, **data}) + "\n")
        tmp.replace(path)

    def resume(self, path):
        """Restart stale searches, so new evidence reopens previously suspended branches."""
        state = json.loads(path.read_text())
        if state["inputs"] != self._key():
            return False
        for k in ("steps", "best", "stack", "suspended", "cap", "bound_budget", "implications",
                  "bound_rows"):
            setattr(self, k, state[k])
        for k in ("learned", "valid", "gaps", "waiting", "thirds"):
            setattr(self, k, {int(i): v for i, v in state[k].items()})
        self.cuts.update(self.learned)
        for cut in self.learned:
            self._index(cut)
        return True
