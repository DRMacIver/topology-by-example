---
name: Countable direct sum of real lines
aliases: ['$\mathbb{R}^\infty$', infinite-dimensional Euclidean CW-complex]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RealDirectSum.nonempty}
lean:
  type: "TopologyByExample.RealDirectSum"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle12
forms:
  subject: the countable direct sum of real lines
---
## Definition

The **countable direct sum of real lines** $\mathbb{R}^\infty$ is the vector space of finitely supported sequences $(x_n)_{n \in \mathbb{N}}$ of real numbers, endowed with the inductive-limit (weak) topology determined by the inclusions $\mathbb{R}^n \hookrightarrow \mathbb{R}^\infty$ of the initial finite-dimensional subspaces. A subset $U \subseteq \mathbb{R}^\infty$ is open if and only if its intersection with $\mathbb{R}^n$ is open in the standard Euclidean topology for every $n \in \mathbb{N}$.

## Description

Decomposing each coordinate into integer vertices and open unit intervals gives $\mathbb{R}^\infty$ a cubical [CW-complex](cw-complex.md) structure with cells of every finite dimension, so it is [not finite-dimensional](finite-dimensional.md). Linear radial scaling contracts the space to the origin, making it [contractible](contractible.md), and rational finitely supported sequences form a countable dense subset, so it is [separable](separable.md).

Coordinatewise addition and negation are continuous in the inductive-limit topology, so $\mathbb{R}^\infty$ [admits a topological group structure](admits-topological-group-structure.md) and is therefore [homogeneous](../../properties/homogeneous.md). Piecewise-linear coordinate bumps inside open coordinate boxes further witness [strong local homogeneity](strongly-locally-homogeneous.md), while translation by a nonzero basis vector shows that it lacks the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md). Every compact subset is contained in some finite-dimensional subspace $\mathbb{R}^n$, which allows pairs of coordinate shears near the identity to send the origin outside a fixed neighbourhood; consequently, its autohomeomorphism group fails to be a [compact-open topological homeomorphism group](compact-open-homeo-group.md), and the space is [not locally compact](../../theorems/cw-complex-locally-compact-implies-compact-open-homeo-group.md).
