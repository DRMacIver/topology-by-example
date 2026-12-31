---
name: Supercontinuum many two-spheres
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SupercontinuumTwoSpheres.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.SupercontinuumTwoSpheres.nontrivial
lean:
  type: TopologyByExample.SupercontinuumTwoSpheres.Space
  module: TopologyByExample.Spaces.FrontierSpaces
forms:
  subject: the disjoint union of supercontinuum many two-spheres
---
## Definition

Let $I = \mathcal{P}(\mathcal{P}(\mathbb{R}))$ carry the discrete topology, and let $S^2$ be the unit two-sphere in $\mathbb{R}^3$. The space is the product $I \times S^2$, i.e., a disjoint union of $2^{2^{\mathfrak{c}}}$ copies of $S^2$.

## Description

This is a [metrizable](metrizable.md), [locally $n$-Euclidean](locally-n-euclidean.md) space that is not [aspherical](aspherical.md), not [$\omega$-bounded](omega-bounded.md), not of [weight at most continuum](weight-at-most-c.md), and not of [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
