---
name: Open path components give a discrete family of circles
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, has-countable-dispersion-set, finite-fundamental-group, open-path-components]
  spaces: [circle, discrete-naturals]
status: lean
lean: TopologyByExample.DispersionCosets.discrete_product
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and a nontrivial fundamental group at some point. If $G$ has
[open path components](../properties/open-path-components.md),
it is homeomorphic to $S^1\times D$ for a nonempty finite discrete
space $D$ or to $S^1\times\mathbb N$ with $\mathbb N$ discrete.

## Proof

The path components are [circles](dispersion-group-circle-components.md)
and the [set of components is countable](dispersion-group-countable-quotient.md).
They form a disjoint open cover. Index them by a nonempty discrete set
$D$ and choose a homeomorphism of each with $S^1$. Together these give
a homeomorphism onto $S^1\times D$, since both it and its inverse are
continuous on each member of an open cover. If $D$ is infinite it is
homeomorphic to the discrete natural numbers. $\blacksquare$
