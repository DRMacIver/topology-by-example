---
name: "Lifting cardinal bounds through countable fibres"
kind: general
concerns: {properties: [cardinality-at-most-c, cardinality-at-most-2-to-c]}
status: lean
lean: TopologyByExample.QuotientCardinality.lift_bound
---
## Statement

Let $\kappa$ be an infinite cardinal. If the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
has cardinality at most $\kappa$ and each class of indistinguishable
points is at most countable, then $|X|\le\kappa$.

## Proof

Write $X$ as the union of the fibres of the quotient map. There are
at most $\kappa$ fibres, each of cardinality at most $\aleph_0$.
Thus $|X|\le\kappa\cdot\aleph_0=\kappa$. $\blacksquare$
