---
name: 'If $\mathfrak b>\aleph_1$, a separable R₁ nodec space of countable extent has countable Kolmogorov quotient'
kind: general
concerns:
  properties: [separable, r1, nodec, countable-extent]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.quotient
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [separable](../properties/separable.md)
[$R_1$](../properties/r1.md) [nodec](../properties/nodec.md) space
of [countable extent](../properties/countable-extent.md) has
[countable](../properties/countable.md)
[Kolmogorov quotient](../operators/kolmogorov-quotient.md).

## Proof

The quotient is [Hausdorff](kolmogorov-quotient-r1.md) and separable.
If uncountable, it contains an
[uncountable nowhere dense subset](large-bounding-uncountable-nowhere-dense.md).
Take one representative in $X$ of each class in this subset.
Every open set in $X$ is the inverse image of an open set of the
quotient, so these representatives are nowhere dense in $X$.
They form an uncountable closed discrete set by the nodec property. $\blacksquare$
