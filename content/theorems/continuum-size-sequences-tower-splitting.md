---
name: Sequential compactness up to the continuum when $\mathfrak t=\mathfrak s$
kind: general
status: lean
lean: TopologyByExample.TopologicalAlternatives.continuumSizeSequences_iff_of_tower_eq_splitting
concerns:
  properties: [compact, t2, cardinality-at-most-c, sequentially-compact]
---
## Statement

Suppose the [tower number](../axioms/tower-number-aleph-one.md) $\mathfrak t$ and the [splitting number](../axioms/splitting-number-aleph-one.md) $\mathfrak s$ are equal. Then every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most continuum](../properties/cardinality-at-most-c.md) is [sequentially compact](../properties/sequentially-compact.md) if and only if $\mathfrak c<2^{\mathfrak s}$.

## Proof

In general the two numbers give bounds in opposite directions. A compact Hausdorff space with a sequence having no convergent subsequence has at least $2^{\mathfrak t}$ points by the [binary tree argument](tower-number-continuum-compact-t2-card-at-most-c-implies-sequentially-compact.md). Hence $\mathfrak c<2^{\mathfrak t}$ suffices.

Conversely, the [Cantor cube on $\mathfrak s$ coordinates](cantor-cube-splitting-number.md) is compact Hausdorff and fails to be sequentially compact. If all such counterexamples are larger than the continuum, then $\mathfrak c<2^{\mathfrak s}$. The two bounds agree when $\mathfrak t=\mathfrak s$. $\blacksquare$
