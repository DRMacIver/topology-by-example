---
name: 'The separable R₁ nodec case up to indistinguishability'
kind: general
concerns:
  properties: [separable, r1, nodec, countable-extent]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.quotient
---
## Statement

Assume $\mathfrak b>\aleph_1$. A separable
[$R_1$](../properties/r1.md) nodec space $X$ of countable extent
has countable Kolmogorov quotient.

## Proof

The quotient is [Hausdorff](kolmogorov-quotient-r1.md) and separable.
If uncountable, it contains an
[uncountable nowhere dense subset](large-bounding-uncountable-nowhere-dense.md).
Take one representative in $X$ of each class in this subset.
Every open set in $X$ is the inverse image of an open set of the
quotient, so these representatives are nowhere dense in $X$.
They form an uncountable closed discrete set by the nodec property. $\blacksquare$
