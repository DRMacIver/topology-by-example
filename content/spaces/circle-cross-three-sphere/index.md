---
name: Product of the circle and the three-sphere
aliases: ['$S^1 \times S^3$']
construction:
  operator: product
  args: [circle, three-sphere]
lean:
  type: "Circle × TopologyByExample.ThreeSphere"
  module: TopologyByExample.Spaces.CWComplexes.Bundle02
forms:
  subject: 'the product $S^1 \times S^3$'
---
## Definition

The **product of the circle and the three-sphere** is the product $S^1 \times S^3$ of the [circle](../circle/index.md) and the [three-sphere](../three-sphere/index.md), with the product topology.

## Description

As a product of two compact connected Lie groups, $S^1 \times S^3$ is a [compact](../../properties/compact.md), [connected](../../properties/connected.md) [CW-complex](../../properties/cw-complex.md) that [admits a topological group structure](../../properties/admits-topological-group-structure.md) and is therefore [homogeneous](../../properties/homogeneous.md) with a fixed-point-free autohomeomorphism. Its fundamental group is $\mathbb{Z}$, which is [abelian](../../properties/abelian-fundamental-group.md), [torsion-free](../../properties/torsion-free-fundamental-group.md), and [infinite](../../properties/finite-fundamental-group.md), while the $S^3$ factor prevents [asphericity](../../properties/aspherical.md). By the Mayer–Vietoris splitting for products with $S^1$, its integral homology is [torsion-free](torsion-free-homology.md) with Betti numbers $(1, 1, 0, 1, 1)$ and [vanishing Euler characteristic](euler-characteristic-zero.md), so it is [not rationally acyclic](rationally-acyclic.md).
