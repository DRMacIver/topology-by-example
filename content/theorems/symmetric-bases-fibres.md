---
name: Symmetrizability lifts from a base and its fibres under two openness tests
kind: general
concerns:
  properties: [symmetrizable, weakly-first-countable]
status: lean
lean: TopologyByExample.FiniteRows.Fibres.symmetrizable
---
## Statement

Consider a surjection $p:X\to I$ with the
[two openness tests for fibres](weak-bases-fibres.md).
If $I$ and all the fibres are
[symmetrizable](../properties/symmetrizable.md), so is $X$.

## Proof

Choose decreasing symmetric balls with diagonal intersection in the
base and in each fibre. Combine them as in the
[weak base construction](weak-bases-fibres.md). The combined balls
test openness. For two points in the same fibre, membership in one
another's balls is symmetric by the choice inside that fibre.
For points in different fibres it is symmetric by the choice in
the base.

If $y$ lies in every combined ball about $x$, then $p(y)$ lies in
every base ball about $p(x)$, so their labels coincide. Within this
fibre $y$ lies in every ball about $x$, hence $y=x$. $\blacksquare$
