---
name: Product of the circle and real projective 3-space
aliases: ['$S^1 \times \mathbb{R}P^3$']
construction:
  operator: product
  args: [circle, real-projective-three-space]
lean:
  type: "Circle × TopologyByExample.RealProjectiveThreeSpace"
  module: TopologyByExample.Spaces.CWComplexes.Bundle02
forms:
  subject: 'the product $S^1 \times \mathbb{R}P^3$'
---
## Definition

The **product of the circle and real projective $3$-space** is the product $S^1 \times \mathbb{R}P^3$ of the [circle](../circle/index.md) and [real projective $3$-space](../real-projective-three-space/index.md), with the product topology.

## Description

Because both factors are compact connected Lie groups, $S^1 \times \mathbb{R}P^3$ is a [compact](../../properties/compact.md), [connected](../../properties/connected.md) [CW-complex](../../properties/cw-complex.md) that [admits a topological group structure](../../properties/admits-topological-group-structure.md). Its fundamental group is $\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$: [abelian](../../properties/abelian-fundamental-group.md) and [finitely generated](../../properties/finitely-generated-fundamental-group.md), yet neither [finite](../../properties/finite-fundamental-group.md) nor [torsion-free](../../properties/torsion-free-fundamental-group.md). Because the $\mathbb{R}P^3$ factor is not aspherical and has $2$-torsion in $H_1$, the product is neither [aspherical](../../properties/aspherical.md) nor [torsion-free in homology](../../properties/torsion-free-homology.md), while the Mayer–Vietoris splitting for products with $S^1$ gives [vanishing Euler characteristic](euler-characteristic-zero.md) and shows it is [not rationally acyclic](rationally-acyclic.md).
