"""Property clamping: settle every remaining profile under a very restrictive property.

Fix ("clamp") one property as true or false. If only a few full profiles are still allowed by the
Lean-verified theorems, they can all be settled: each is realised by a space, excluded by a theorem,
or shown independent. This tool finds the literals for which this is feasible and says what is left.

    uv run python -m topology_by_example.property_clamp                       # every literal, up to 1000 profiles
    uv run python -m topology_by_example.property_clamp discrete ~at-least-four-points --show 20
    uv run python -m topology_by_example.property_clamp finite+homogeneous compact+t2+almost-discrete
    uv run python -m topology_by_example.property_clamp --at-fixed-size 40     # classes nearly determined by size

A literal may be a conjunction, written with ``+``. The last form ranks the literals by how many
properties they leave undetermined once the cardinality is fixed (the largest number over the size
classes of ``SIZES``). This finds classes, like the cofinite spaces, with many profiles only because
several properties depend on the cardinality or on one unresolved question.

A profile assigns true or false to every property, secondary ones included. A profile is *allowed*
if it satisfies all ZFC theorems. Each allowed profile under the literal has one status:

* ``realised``     a space has this profile in ZFC;
* ``independent``  a space has it under one consistent set of axioms, and another excludes it;
* ``excluded``     some consistent set of axioms excludes it, and no space is known to have it;
* ``conditional``  a space has it under some consistent axioms, and nothing excludes it;
* ``open``         neither.

The first two are resolved. A space has a profile if its derived values, together with the theorems
that hold in the same context, leave no other allowed profile. Contexts are the consistent sets of
axioms recorded in ``content/`` (cited single literals, ``consistency.yaml`` and the axioms of
conditional theorems). An excluded profile is marked ``*`` in the listing if every axiom set that
excludes it contains a literal whose negation has no cited consistency proof (as for the absence of
measurable cardinals): no recorded context can then contain a space with the profile.
"""

from __future__ import annotations

import argparse
import json
import sys
from collections import Counter
from collections.abc import Iterable, Mapping, Sequence
from concurrent.futures import ProcessPoolExecutor
from dataclasses import dataclass, field

from pysat.solvers import Solver

from .content import (
    Content,
    axiom_closure,
    consistency_covered,
    literal_consistency_cited,
    load_content,
    space_requirements,
    space_row,
)
from .profile_clauses import irredundant_prefix
from .profile_dag import TheoryCNF, extract_theory_cnf, precompute_space_rows
from .profile_seeds import verified_values

LIMIT = 1000
RESOLVED = frozenset({"realised", "independent"})
STATUSES = ("realised", "independent", "excluded", "conditional", "open")

#: Size classes used by `at_fixed_size`: together the literals settle every cardinality property.
SIZES: Mapping[str, tuple[str, ...]] = {
    "countably infinite": ("countably-infinite",),
    "c": ("cardinality-c", "~cardinality-aleph-one"),
    "2^c": ("cardinality-2-to-c",),
    "above 2^c": ("below-measurable", "~cardinality-at-most-2-to-c"),
}

Clause = tuple[int, ...]
Context = tuple[str, ...]


@dataclass(frozen=True)
class Profile:
    """One allowed profile: its true variables, its status and the evidence for it."""

    model: frozenset[int]
    status: str
    witnesses: tuple[tuple[str, Context], ...] = ()
    exclusions: tuple[Context, ...] = ()
    #: some exclusion uses only axioms whose negations have no cited consistency proof
    one_sided: bool = False


@dataclass
class Clamp:
    """The allowed profiles under one literal, or ``None`` if there are more than the limit."""

    literal: str
    profiles: list[Profile] | None = field(default_factory=list)

    @property
    def counts(self) -> Counter[str]:
        return Counter(p.status for p in self.profiles or ())

    @property
    def unresolved(self) -> list[Profile]:
        return [p for p in self.profiles or () if p.status not in RESOLVED]


def parse_literal(theory: TheoryCNF, text: str) -> int:
    """The signed variable of ``<property id>`` or ``~<property id>``."""
    name = text.removeprefix("~")
    if name not in theory.var:
        raise ValueError(f"unknown property {name!r}")
    return -theory.var[name] if text.startswith("~") else theory.var[name]


def literal_name(theory: TheoryCNF, lit: int) -> str:
    return ("" if lit > 0 else "~") + theory.all_props[abs(lit) - 1]


def parse_conjunction(theory: TheoryCNF, text: str) -> tuple[int, ...]:
    """The signed variables of literals joined by ``+``."""
    return tuple(parse_literal(theory, part.strip()) for part in text.split("+"))


def undetermined(solver: Solver, assumptions: Sequence[int]) -> list[int] | None:
    """The variables that take both values in the models of ``assumptions``; ``None`` if there is no
    model. The solver must assign every variable in each model."""
    if not solver.solve(assumptions=assumptions):
        return None
    first = solver.get_model()
    fixed = set(first)
    for x in first:
        if x in fixed and solver.solve(assumptions=[*assumptions, -x]):
            fixed.intersection_update(solver.get_model())
    return sorted(abs(x) for x in first if x not in fixed)


def _size_job(args: tuple[Sequence[Clause], int, int, Sequence[Sequence[int]]]) -> list[list[int] | None]:
    clauses, nvars, lit, sizes = args
    pad = [[v, -v] for v in range(1, nvars + 1)]
    with Solver(name="g4", bootstrap_with=[*map(list, clauses), *pad]) as solver:
        return [undetermined(solver, [lit, *size]) for size in sizes]


def at_fixed_size(c: Content, jobs: int = 4) -> list[tuple[str, dict[str, list[str] | None]]]:
    """For every literal, the properties it leaves undetermined in each size class, fewest first.
    Literals that allow no space in any of the classes are left out."""
    theory = extract_theory_cnf(c)
    clauses = [tuple(cl) for cl in irredundant_prefix(theory.zfc_clauses)]
    sizes = [tuple(parse_literal(theory, t) for t in size) for size in SIZES.values()]
    lits = [s * v for v in range(1, theory.nvars + 1) for s in (1, -1)]
    with ProcessPoolExecutor(jobs) as pool:
        found = list(pool.map(_size_job, [(clauses, theory.nvars, lit, sizes) for lit in lits], chunksize=8))
    out = [(literal_name(theory, lit), {k: None if vs is None else [theory.all_props[v - 1] for v in vs]
                                        for k, vs in zip(SIZES, row, strict=True)})
           for lit, row in zip(lits, found, strict=True) if any(vs is not None for vs in row)]
    return sorted(out, key=lambda r: (max(len(v) for v in r[1].values() if v is not None), r[0]))


def enumerate_models(clauses: Sequence[Clause], nvars: int, lits: Sequence[int],
                     limit: int) -> list[frozenset[int]] | None:
    """Every total model with ``lits`` true, or ``None`` when there are more than ``limit``."""
    models: list[frozenset[int]] = []
    pad = [[v, -v] for v in range(1, nvars + 1)]  # every variable is assigned in each model
    with Solver(name="g4", bootstrap_with=[*map(list, clauses), *pad, *([lit] for lit in lits)]) as solver:
        while solver.solve():
            model = solver.get_model()
            if len(models) == limit:
                return None
            models.append(frozenset(model))
            solver.add_clause([-x for x in model])
    return models


def _job(args: tuple[Sequence[Clause], int, Sequence[int], int]) -> list[frozenset[int]] | None:
    return enumerate_models(*args)


def contexts(c: Content, theory: TheoryCNF) -> dict[Context, frozenset[str]]:
    """The recorded consistent axiom sets, one for each distinct closure, smallest first."""
    found = [tuple(sorted(guard)) for guard in theory.conditional_clauses]
    found += [(lit,) for a in c.axioms for lit in (a, "~" + a)]
    found += [tuple(sorted(r.axioms)) for r in c.consistency]
    out: dict[Context, frozenset[str]] = {}
    seen: set[frozenset[str]] = set()
    for guard in sorted(set(found), key=lambda g: (len(g), g)):
        if not guard or not consistency_covered(c, guard):
            continue
        reach = frozenset(axiom_closure(c, guard))
        if reach not in seen:
            seen.add(reach)
            out[guard] = reach
    return out


def space_values(c: Content) -> dict[str, dict[str, bool]]:
    """The Lean-verified values of every space, without axioms beyond those it is built from."""
    return {sid: values for sid, _zfc, values in precompute_space_rows(c)}


def _violates(model: frozenset[int], clauses: Iterable[Clause]) -> bool:
    return any(model.isdisjoint(clause) for clause in clauses)


def classify(c: Content, theory: TheoryCNF, models: Sequence[frozenset[int]],
             ctxs: Mapping[Context, frozenset[str]] | None = None,
             rows: Mapping[str, Mapping[str, bool]] | None = None) -> list[Profile]:
    """The status of each of ``models``, which must be all allowed profiles under some literal."""
    if ctxs is None:
        ctxs = contexts(c, theory)
    if rows is None:
        rows = space_values(c)
    if not models:
        return []
    common = frozenset.intersection(*models)
    extra = {ctx: [cl for guard, group in theory.conditional_clauses.items() if set(guard) <= reach
                   for cl in group] for ctx, reach in ctxs.items()}
    allowed = {ctx: [m for m in models if not _violates(m, cls)] for ctx, cls in extra.items()}
    exclusions: dict[frozenset[int], list[Context]] = {m: [] for m in models}
    for ctx, ms in allowed.items():
        for m in set(models).difference(ms):
            exclusions[m].append(ctx)

    var = theory.var
    witnesses: dict[frozenset[int], list[tuple[str, Context]]] = {m: [] for m in models}
    # The models are every profile with the clamped literal, so a space belongs to one of them only
    # if its values entail the literal. Compare on a separate solver of the ZFC theorems.
    with Solver(name="g4", bootstrap_with=[list(cl) for cl in theory.zfc_clauses]) as solver:
        # `common` contains the literal and its consequences; a space is under the literal when no
        # profile with its values leaves `common`.
        def under(values: frozenset[int], cls: Sequence[Clause]) -> bool:
            if common <= values:
                return True
            if any(-x in values for x in common):
                return False
            if cls:
                with Solver(name="g4", bootstrap_with=[*map(list, theory.zfc_clauses), *map(list, cls)]) as s:
                    return not any(s.solve(assumptions=[*values, -x]) for x in common - values)
            return not any(solver.solve(assumptions=[*values, -x]) for x in common - values)

        def realise(sid: str, ctx: Context, candidates: Sequence[frozenset[int]], cls: Sequence[Clause]) -> None:
            row = rows[sid] if not ctx else verified_values(space_row(c, sid, ctx))
            values = frozenset(var[p] if value else -var[p] for p, value in row.items() if p in var)
            fits = [m for m in candidates if values <= m]
            if len(fits) == 1 and under(values, cls):
                witnesses[fits[0]].append((sid, ctx))

        for sid, row in rows.items():
            required = set(space_requirements(c, sid))
            values = {var[p] if value else -var[p] for p, value in row.items() if p in var}
            if any(-x in values for x in common):
                continue
            if not required:
                realise(sid, (), models, ())
            for ctx, reach in ctxs.items():
                if required <= reach:
                    realise(sid, ctx, allowed[ctx], extra[ctx])

    out = []
    for m in models:
        ws, ex = witnesses[m], exclusions[m]
        zfc = [w for w in ws if not w[1]]
        if zfc:
            status, ws = "realised", zfc
        else:
            status = {(True, True): "independent", (False, True): "excluded",
                      (True, False): "conditional", (False, False): "open"}[bool(ws), bool(ex)]
        one_sided = status == "excluded" and any(
            all(not literal_consistency_cited(c, a[1:] if a.startswith("~") else "~" + a) for a in ctx)
            for ctx in ex)
        out.append(Profile(m, status, tuple(ws), tuple(ex), one_sided))
    return out


def clamp(c: Content, literals: Sequence[str] = (), limit: int = LIMIT, jobs: int = 4) -> list[Clamp]:
    """Clamp each of ``literals`` (literals or conjunctions), or every literal. Without explicit literals those with more than
    ``limit`` profiles, and those allowing none, are left out."""
    theory = extract_theory_cnf(c)
    clauses = [tuple(cl) for cl in irredundant_prefix(theory.zfc_clauses)]
    lits = [parse_conjunction(theory, t) for t in literals]
    lits = lits or [(s * v,) for v in range(1, theory.nvars + 1) for s in (1, -1)]
    args = [(clauses, theory.nvars, lit, limit) for lit in lits]
    if jobs > 1 and len(args) > 1:
        with ProcessPoolExecutor(jobs) as pool:
            found = list(pool.map(_job, args, chunksize=4))
    else:
        found = [_job(a) for a in args]
    ctxs, rows = contexts(c, theory), space_values(c)
    out = []
    for lit, models in zip(lits, found, strict=True):
        name = "+".join(literal_name(theory, x) for x in lit)
        if models is None:
            if literals:
                out.append(Clamp(name, None))
        elif models or literals:
            out.append(Clamp(name, classify(c, theory, models, ctxs, rows)))
    return sorted(out, key=lambda r: (r.profiles is None, len(r.profiles or ()), r.literal))


def describe(theory: TheoryCNF, result: Clamp, profile: Profile) -> dict[str, object]:
    """A profile by the values in which the profiles under the literal differ."""
    common = frozenset.intersection(*(p.model for p in result.profiles or ()))
    return {
        "status": profile.status,
        "one_sided": profile.one_sided,
        "witnesses": [{"space": s, "axioms": list(ctx)} for s, ctx in profile.witnesses],
        "excluded_by": [list(ctx) for ctx in profile.exclusions],
        "values": [literal_name(theory, x) for x in sorted(profile.model - common, key=abs)],
    }


def main(argv: Sequence[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Literals with few allowed profiles, and what is left to settle.")
    ap.add_argument("literals", nargs="*", metavar="literal", help="<property id>, ~<property id> or several joined by + (default: all)")
    ap.add_argument("--limit", type=int, default=LIMIT, help="most profiles to enumerate per literal")
    ap.add_argument("--show", type=int, default=0, metavar="N", help="list up to N unresolved profiles per literal")
    ap.add_argument("--jobs", type=int, default=4)
    ap.add_argument("--json", action="store_true", help="every profile, as JSON")
    ap.add_argument("--at-fixed-size", type=int, default=0, metavar="N",
                    help="rank by the properties undetermined at fixed cardinality, and list the first N literals")
    a = ap.parse_args(argv)
    c = load_content()
    if a.at_fixed_size:
        ranking = at_fixed_size(c, a.jobs)[: a.at_fixed_size]
        if a.json:
            json.dump([{"literal": name, "undetermined": row} for name, row in ranking], sys.stdout, indent=1)
            print()
            return 0
        for name, row in ranking:
            print(f"{name}: " + ", ".join(f"{k}: {'-' if v is None else len(v)}" for k, v in row.items()))
        return 0
    theory = extract_theory_cnf(c)
    try:
        results = clamp(c, a.literals, a.limit, a.jobs)
    except ValueError as e:
        ap.error(str(e))
    if a.json:
        json.dump([{"literal": r.literal, "profiles": None if r.profiles is None else
                    [describe(theory, r, p) for p in r.profiles]} for r in results], sys.stdout, indent=1)
        print()
        return 0
    for r in results:
        if r.profiles is None:
            print(f"{r.literal}: more than {a.limit} allowed profiles")
            continue
        starred = sum(p.one_sided for p in r.profiles)
        parts = [f"{r.counts[s]} {s}" for s in STATUSES if r.counts[s]]
        print(f"{r.literal}: {len(r.profiles)} allowed profiles: {', '.join(parts)}"
              + (f" ({starred}*)" if starred else ""))
        for p in r.unresolved[: a.show]:
            d = describe(theory, r, p)
            by = "; ".join("+".join(x) for x in d["excluded_by"][:3])  # type: ignore[index]
            print(f"  {p.status}{'*' if p.one_sided else ''}{' by ' + by if by else ''}: "
                  + ", ".join(x for x in d["values"] if not x.startswith("~")))  # type: ignore[union-attr]
    return 0


if __name__ == "__main__":
    sys.exit(main())
