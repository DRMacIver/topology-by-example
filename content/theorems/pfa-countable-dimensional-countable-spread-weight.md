---
name: Cardinality of countable-dimensional T₀ spaces of countable spread under PFA
kind: implication
hypotheses: [countable-dimensional, t0, countable-spread, weight-at-most-c]
conclusion: cardinality-at-most-c
axioms: [pfa]
status: lean
lean: TopologyByExample.CompactHausdorff.pfa_dimensional_spread_weight
lean_proof: "TopologyByExample.CompactHausdorff.pfa_dimensional_spread_weight (TopologyByExample.SetTheory.PFAFor.base a1)"
references:
- source: dow-juhasz-2023
  locator: Theorem 3.3 in the arXiv version
  note: Applied separately to the zero-dimensional subspaces in a countable cover.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [countable-dimensional](../properties/countable-dimensional.md)
[T₀](../properties/t0.md) space of
[countable spread](../properties/countable-spread.md) and
[weight at most the continuum](../properties/weight-at-most-c.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Write $X=\bigcup_{n<\omega} X_n$ with each $X_n$ zero-dimensional.
A clopen base makes $X_n$ regular. It inherits T₀ separation and
countable spread from $X$. Restricting a base of $X$ to $X_n$
gives a base of size at most $\mathfrak c$ if we start with one of
that size. Hence the [regular case](pfa-regular-countable-spread-weight.md)
gives $|X_n|\leq\mathfrak c$. Taking the countable union gives
$|X|\leq\mathfrak c$.

The same argument works for a cover by at most $\mathfrak c$
regular T₀ subspaces, each of weight at most $\mathfrak c$.
$\blacksquare$
