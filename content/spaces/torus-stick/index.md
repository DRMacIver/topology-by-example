---
name: Torus with an attached interval
aliases: ['$T^2 \vee [0, 1]$', torus stick]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.TorusStick"
  module: TopologyByExample.Spaces.CWComplexes.Bundle02
forms:
  subject: the torus with an attached interval
---
## Definition

The **torus with an attached interval** $T^2 \vee [0, 1]$ is the wedge obtained by attaching the endpoint $0$ of the [unit interval](../unit-interval/index.md) to a basepoint of the [torus](../torus/index.md).

## Description

Contracting the attached interval $[0, 1]$ onto the attachment point gives a strong deformation retraction onto $T^2$, so $T^2 \vee [0, 1]$ is a [compact](compact.md), [connected](connected.md) [CW-complex](cw-complex.md) of [covering dimension greater than one](dim-at-most-one.md) sharing every homotopy and homology property of the torus: it is [aspherical](aspherical.md), [admits an H-space structure](h-space.md), has [abelian](abelian-fundamental-group.md), [infinite](finite-fundamental-group.md), [torsion-free](torsion-free-fundamental-group.md) fundamental group $\mathbb{Z}^2$, has [torsion-free homology](torsion-free-homology.md) with [nontrivial first homology](trivial-first-homology.md), and has [vanishing Euler characteristic](euler-characteristic-zero.md).

Because the torus has no cut points, the cut points of $T^2 \vee [0, 1]$ are precisely the half-open stem $[0, 1)$, and the attachment point $0$ is the unique cut point whose removal leaves that set connected. Every autohomeomorphism therefore fixes the attachment point, giving the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) and breaking [homogeneity](homogeneous.md), while strong local homogeneity of $T^2$ yields [finitely many orbits](finitely-many-orbits.md). Retracting onto $T^2$ and translating breaks the [fixed-point property](fixed-point-property.md).
