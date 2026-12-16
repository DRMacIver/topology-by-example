---
name: Three-sphere with an attached interval
aliases: ['$S^3 \vee [0, 1]$', three-sphere stick]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ThreeSphereStick"
  module: TopologyByExample.Spaces.CWComplexes.Bundle02
forms:
  subject: the three-sphere with an attached interval
---
## Definition

The **three-sphere with an attached interval** $S^3 \vee [0, 1]$ is the wedge obtained by attaching the endpoint $0$ of the [unit interval](../unit-interval/index.md) to a basepoint of the [three-sphere](../three-sphere/index.md).

## Description

Contracting the attached interval gives a homotopy equivalence $S^3 \vee [0, 1] \simeq S^3$, so this [compact](compact.md), [connected](connected.md) [CW-complex](cw-complex.md) of [covering dimension greater than one](dim-at-most-one.md) is [simply connected](simply-connected.md), [not contractible](contractible.md), [not aspherical](aspherical.md), [admits an H-space structure](h-space.md), has [torsion-free homology](torsion-free-homology.md), and has [vanishing Euler characteristic](euler-characteristic-zero.md).

As with $T^2 \vee [0, 1]$, the cut points are the half-open stem $[0, 1)$ and every autohomeomorphism fixes the attachment point $0$, giving the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) with [finitely many orbits](finitely-many-orbits.md) while breaking [homogeneity](homogeneous.md) and the [fixed-point property](fixed-point-property.md).
