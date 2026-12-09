---
name: Figure-eight
aliases: [bouquet of two circles, '$S^1 \vee S^1$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FigureEight"
  module: TopologyByExample.Spaces.CWWedgeLandmarks
forms:
  subject: the figure-eight
---
## Definition

The **figure-eight** $S^1 \vee S^1$ is the wedge of two circles joined at a single basepoint, equipped with the weak (quotient) topology from the two closed loops.

## Description

The figure-eight is a [compact](compact.md), [path-connected](path-connected.md) $1$-dimensional [CW-complex](cw-complex.md) with [covering dimension at most one](dim-at-most-one.md). Its universal cover is the contractible $4$-regular Cayley tree of the free group $F_2$, so it is [aspherical](aspherical.md) with a [finitely generated](finitely-generated-fundamental-group.md), [torsion-free](torsion-free-fundamental-group.md), [non-abelian](abelian-fundamental-group.md) and [infinite](finite-fundamental-group.md) fundamental group.

Its singular homology is $H_0 \cong \mathbb{Z}$, $H_1 \cong \mathbb{Z}^2$, and $H_n = 0$ for $n \ge 2$, which is [torsion-free](torsion-free-homology.md) and [finitely generated](finitely-generated-homology.md), with [nontrivial first homology](trivial-first-homology.md), [not rationally acyclic](rationally-acyclic.md), and Euler characteristic $-1$ ([non-vanishing](euler-characteristic-zero.md)). Every autohomeomorphism fixes the central branch point, giving the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) with two orbits ([finitely many orbits](finitely-many-orbits.md)), while retracting onto one circle and rotating gives a fixed-point-free self-map ([lacking the fixed-point property](fixed-point-property.md)).
