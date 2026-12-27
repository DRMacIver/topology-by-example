---
name: 'Strongly Choquet subspaces of narrow P-groups are scattered'
kind: general
concerns: {properties: [strongly-choquet, p-space, scattered, admits-topological-group-structure]}
status: lean
lean: TopologyByExample.NarrowP.scattered
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md)
space admitting a continuous injection into a Hausdorff
[$\omega$-narrow](real-factorization-narrow.md) topological
[P-group](../properties/p-space.md) is
[scattered](../properties/scattered.md).

## Proof

By the [constant piece theorem](strong-choquet-narrow-p-constant.md)
each nonempty subspace contains a nonempty relatively open set
with constant image. Injectivity makes this set a singleton. $\blacksquare$
