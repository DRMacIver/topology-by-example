"""Additional constraints on profiles of spaces in Type.

The compiled catalogue checks the signed solutions and finite-space rules.
The remaining inputs here are queries. Only their SAT consequences are used.
"""

from __future__ import annotations

from collections.abc import Iterable, Mapping
from pathlib import Path
from typing import TYPE_CHECKING

from pysat.solvers import Solver

from .content import CONTENT_DIR, Content, axiom_closure, parse_literal
from .finite_profiles import finite_t0_clauses
from .reuse_evidence import clauses

if TYPE_CHECKING:
    from .profile_dag import TheoryCNF


def checked_clauses(c: Content, var: Mapping[str, int]) -> Iterable[tuple[int, ...]]:
    """Direct, signed inputs for both sparse studies and global counts."""
    if c.root.resolve() != CONTENT_DIR.resolve():
        return
    for clause in clauses(c):
        yield tuple(var[p] if v else -var[p] for p, v in clause)
    yield from finite_t0_clauses(var)


def by_cases(c: Content, theory: TheoryCNF, axiom: str) -> Iterable[tuple[int, ...]]:
    """If A implies C and not A implies D, then C or D holds unconditionally."""
    def available(literal):
        known = axiom_closure(c, (literal,))
        return [cl for guard, group in theory.conditional_clauses.items()
                if known.issuperset(guard) for cl in group]

    for left in available(axiom):
        for right in available("~" + axiom):
            union = set(left + right)
            if not any(-v in union for v in union):
                yield tuple(sorted(union, key=abs))


# Suggested inputs to total unary constructions. Each requires a fresh
# impossibility check against the current transfer laws before it may be used.
_INPUTS = """\
one-point-compactification almost-discrete cech-complete compact-open-basis ~frechet-urysohn
one-point-compactification abelian-homeomorphism-group cardinality-aleph-one ~cardinality-c cech-complete compact-open-basis
one-point-compactification 2-markov-menger cech-complete compact-open-basis ~countable-pi-character frechet-urysohn
one-point-compactification 2-markov-menger abelian-homeomorphism-group admits-topological-group-structure baire ~below-measurable ~contains-beta-nat
one-point-compactification 2-markov-menger cech-complete core-compact ~countable-pi-character embeds-in-w-group
one-point-compactification 2-markov-menger ~abelian-homeomorphism-group ~admits-topological-group-structure bihomogeneous cardinality-at-most-c ~cardinality-c cech-complete
kolmogorov-quotient ~2-markov-menger acyclic countable-dimensional countable-homeomorphism-group countably-compact extremally-disconnected pseudonormal
kolmogorov-quotient admits-topological-group-structure anticompact ~torsion-free-fundamental-group
kolmogorov-quotient ~abelian-fundamental-group euler-characteristic-zero extremally-disconnected r1
kolmogorov-quotient collectionwise-normal ~countably-compact locally-relatively-compact pseudocompact
kolmogorov-quotient connected ~countably-compact has-countable-dispersion-set limit-point-compact locally-relatively-compact normal
kolmogorov-quotient acyclic basically-disconnected closed-discrete-continuum countable-homeomorphism-group locally-relatively-compact pseudonormal
kolmogorov-quotient ~aspherical countable gdelta-space
kolmogorov-quotient collectionwise-normal ~countable-tightness gdelta-space pseudoradial
kolmogorov-quotient 2-markov-menger admits-topological-group-structure gdelta-space k2-space ~sequential
kolmogorov-quotient admits-topological-group-structure ~alexandrov k2-space p-space
kolmogorov-quotient bihomogeneous collectionwise-normal countable-k-network ~k2-space pseudoradial
kolmogorov-quotient ~2-markov-menger acyclic anticompact gdelta-space
kolmogorov-quotient completely-normal ~countable-tightness gdelta-space k2-space
kolmogorov-quotient collectionwise-normal gdelta-space k2-space ~sequential
kolmogorov-quotient ~aspherical coherent has-countable-dispersion-set locally-pseudometrizable
kolmogorov-quotient anticompact ~aspherical open-orbits
kolmogorov-quotient ~alpha-1 basically-disconnected completely-regular countable-chain-condition pseudoradial
cofinite-refinement has-countable-dispersion-set ~has-nontrivial-convergent-sequence ~well-filtered
kolmogorov-quotient r0 coherent well-filtered has-countable-dispersion-set ~aspherical
kolmogorov-quotient r0 coherent well-filtered has-countable-dispersion-set ~torsion-free-fundamental-group
kolmogorov-quotient r0 coherent well-filtered has-countable-dispersion-set ~torsion-free-homology
kolmogorov-quotient r0 coherent well-filtered has-countable-dispersion-set locally-path-connected cardinality-2-to-c ~countable-dense-homogeneous
kolmogorov-quotient r0 coherent well-filtered has-countable-dispersion-set injectively-path-connected cardinality-2-to-c
kolmogorov-quotient r0 coherent well-filtered cardinality-less-than-c ~aspherical
kolmogorov-quotient r0 coherent well-filtered cardinality-less-than-c ~torsion-free-fundamental-group
kolmogorov-quotient r0 coherent well-filtered cardinality-less-than-c ~torsion-free-homology
kolmogorov-quotient r0 coherent well-filtered cardinality-less-than-c locally-path-connected ~partition-topology
kolmogorov-quotient r0 coherent well-filtered cardinality-less-than-c path-connected ~indiscrete
kolmogorov-quotient abelian-homeomorphism-group basically-disconnected connected core-compact countable-dimensional ~countably-compact countably-metacompact pseudonormal
kolmogorov-quotient acyclic basically-disconnected compact-open-basis ~countable-extent countable-homeomorphism-group pseudonormal
kolmogorov-quotient core-compact countable-homeomorphism-group ~limit-point-compact pseudocompact pseudonormal
kolmogorov-quotient countable-dimensional ~countably-compact countably-metacompact extremally-disconnected finitely-generated-homology pseudonormal torsion-homeomorphism-group
kolmogorov-quotient abelian-homeomorphism-group closed-discrete-continuum compact-open-basis pseudocompact pseudonormal
"""


#: Combinations suggested by ``tools/mine_quotient_exclusions.py``: no Kolmogorov quotient of a
#: space can have them. Most say that a theorem on T0, T1 or Hausdorff spaces holds without T0.
QUOTIENT_INPUTS = Path(__file__).with_name("quotient_exclusions.txt")


def quotient_inputs(known: Iterable[str]) -> str:
    """The queries of the list, without those naming a property that is not in ``known``."""
    known = set(known)
    lines = QUOTIENT_INPUTS.read_text(encoding="utf-8").splitlines() if QUOTIENT_INPUTS.exists() else []
    return "\n".join(f"kolmogorov-quotient {line}" for line in lines
                     if all(term.removeprefix("~") in known for term in line.split()))


def operator_exclusions(c: Content, theory: TheoryCNF, inputs: str | None = None) -> Iterable[tuple[int, ...]]:
    """The negations of those ``inputs`` that the operators' transfer laws refute."""
    from .profile_dag import OperatorEngine

    if inputs is None:
        inputs = _INPUTS
    queries = [line.split() for line in inputs.splitlines()]
    with OperatorEngine(c, theory, only={q[0] for q in queries}) as engine:
        for name, *terms in queries:
            op = engine.operators[name]
            if op.arity != 1 or not c.operators[name].lean or c.operators[name].stub:
                raise ValueError(f"expected a formal unary operator: {name}")
            inputs = tuple(theory.lit(*parse_literal(term)) for term in terms)
            if not engine._solver(name).solve(assumptions=list(inputs)):
                yield tuple(-v for v in inputs)


_IRREDUNDANT_CACHE: dict[int, tuple[tuple[tuple[int, ...], ...], tuple[tuple[int, ...], ...]]] = {}


def irredundant_prefix(clauses: Iterable[tuple[int, ...]]) -> tuple[tuple[int, ...], ...]:
    """Preserve the model set, omitting clauses implied by earlier retained clauses."""
    cache_key = id(clauses) if type(clauses) is tuple else None
    if cache_key is not None:
        hit = _IRREDUNDANT_CACHE.get(cache_key)
        if hit is not None and hit[0] is clauses:
            return hit[1]
    from . import _query
    native_fn = getattr(_query, "irredundant_prefix", None)
    if native_fn is not None:
        cl_list = [list(cl) for cl in clauses]
        res = tuple(tuple(cl) for cl in native_fn(cl_list))
    else:
        kept = []
        with Solver(name="g4") as solver:
            for clause in sorted(clauses, key=lambda cl: (len(cl), cl)):
                neg = [-v for v in clause]
                # Most redundant clauses are already falsified by unit propagation alone;
                # skip the full CDCL solve when propagate detects conflict.
                ok, _ = solver.propagate(assumptions=neg)
                if ok and solver.solve(assumptions=neg):
                    solver.add_clause(clause)
                    kept.append(clause)
        res = tuple(kept)
    if cache_key is not None:
        if len(_IRREDUNDANT_CACHE) >= 8:
            _IRREDUNDANT_CACHE.clear()
        _IRREDUNDANT_CACHE[cache_key] = (clauses, res)  # type: ignore[assignment]
    return res
