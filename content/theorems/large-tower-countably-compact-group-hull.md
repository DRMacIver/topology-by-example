---
name: 'Compact subgroups containing separable subspaces when $\mathfrak p>\aleph_1$'
kind: general
concerns:
  properties: [admits-topological-group-structure, countably-compact, countable-tightness, separable, compact, second-countable]
status: lean
lean: TopologyByExample.Alpha.LargeTower.hull
---
## Statement

Suppose the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ exceeds $\aleph_1$. In a
[countably compact](../properties/countably-compact.md)
[topological group](../properties/admits-topological-group-structure.md)
of [countable tightness](../properties/countable-tightness.md), every
[separable](../properties/separable.md) subspace is contained in a closed
[compact](../properties/compact.md)
[second countable](../properties/second-countable.md) subgroup.

## Proof

Take a countable dense set in the subspace and let $H$ be the closure
of the subgroup it generates. The generated subgroup is countable,
so $H$ is separable. It is again a subgroup, countably compact by
closedness and of countable tightness by heredity.

The [tower number also exceeds $\aleph_1$](pseudo-intersection-and-tower-at-aleph-one.md),
since it is [uncountable](tower-number-uncountable.md). Hence $H$ is
[second countable](large-tower-countably-compact-separable-tight-group-second-countable.md).
Every open cover now has a countable subcover and thus a finite one.
$\blacksquare$
