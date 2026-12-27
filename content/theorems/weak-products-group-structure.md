---
name: 'Changing the centre in weak products of topological groups'
kind: general
concerns: {properties: [admits-topological-group-structure]}
status: lean
lean: TopologyByExample.WeakProduct.groupable
---
## Statement

Every [weak product](weak-products-normality.md) of topological
groups [admits a compatible group structure](../properties/admits-topological-group-structure.md).

## Proof

For a centre $b$, coordinatewise left translation
$x_i\mapsto b_i^{-1}x_i$ gives a homeomorphism onto the subgroup
of tuples with only finitely many nonidentity entries. Transport
the group operation back along this homeomorphism. $\blacksquare$
