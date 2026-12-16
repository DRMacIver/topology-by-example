---
name: Disjoint sum of Euclidean spaces
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SumOfEuclideanSpaces.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle12
forms:
  subject: the disjoint sum of Euclidean spaces
---
## Definition

The underlying set is the disjoint union $\Sigma = \bigsqcup_{n \ge 1} \mathbb{R}^n$, equipped with the disjoint union topology in which each summand $\mathbb{R}^n$ carries its standard Euclidean topology and is clopen in $\Sigma$.

## Description

The disjoint sum of Euclidean spaces is [strongly locally homogeneous](strongly-locally-homogeneous.md), since open balls in each $\mathbb{R}^n$ admit radial pushes fixing their exterior, yet it has [infinitely many homeomorphism orbits](finitely-many-orbits.md), because autohomeomorphisms map connected components homeomorphically onto connected components and the covering dimension of $\mathbb{R}^n$ is unbounded as $n \to \infty$.
