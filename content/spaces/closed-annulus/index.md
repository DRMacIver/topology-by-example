---
name: Closed annulus
aliases: [closed cylinder, '$S^1 \times [0, 1]$']
construction:
  operator: product
  args: [circle, unit-interval]
lean:
  type: "Circle × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle02
forms:
  subject: the closed annulus
---
## Definition

The **closed annulus** (or **closed cylinder**) is the product $S^1 \times [0, 1]$ of the [circle](../circle/index.md) and the [unit interval](../unit-interval/index.md), with the product topology.

## Description

Because $[0, 1]$ is contractible, the closed annulus is homotopy equivalent to the circle and shares all of its homotopy and homology invariants: it is [aspherical](../../properties/aspherical.md), [admits an H-space structure](../../properties/h-space.md), has fundamental group $\mathbb{Z}$, has [torsion-free homology](../../properties/torsion-free-homology.md), and has [vanishing Euler characteristic](../../properties/euler-characteristic-zero.md). It has [covering dimension greater than one](dim-at-most-one.md) and is [not homogeneous](homogeneous.md) because boundary points on $S^1 \times \{0, 1\}$ cannot be mapped to interior points in $S^1 \times (0, 1)$. Rotating the $S^1$ factor yields a fixed-point-free autohomeomorphism, while rotations, coordinate flips, and interval stretches act with [finitely many orbits](finitely-many-orbits.md).
