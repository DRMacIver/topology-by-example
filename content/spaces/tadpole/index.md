---
name: Tadpole
aliases: [circle with a tail, '$S^1 \vee [0, 1]$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Tadpole"
  module: TopologyByExample.Spaces.CWWedgeLandmarks
forms:
  subject: the tadpole
---
## Definition

The **tadpole** $S^1 \vee [0, 1]$ is the wedge of the unit circle and the closed unit interval obtained by attaching the endpoint $0 \in [0, 1]$ to a basepoint of $S^1$.

## Description

The tadpole is a [compact](compact.md), [path-connected](path-connected.md) $1$-dimensional [CW-complex](cw-complex.md) with [covering dimension at most one](dim-at-most-one.md). Contracting the attached stem $[0, 1]$ onto the branch point gives a strong deformation retraction onto $S^1$; hence the tadpole is homotopy equivalent to the circle. In particular, it is [aspherical](aspherical.md), [admits an H-space structure](h-space.md), has a [finitely generated](finitely-generated-fundamental-group.md), [torsion-free](torsion-free-fundamental-group.md), [infinite](finite-fundamental-group.md) fundamental group $\mathbb{Z}$, has [torsion-free](torsion-free-homology.md), [nontrivial first homology](trivial-first-homology.md), and has [vanishing Euler characteristic](euler-characteristic-zero.md).

Topologically, the trivalent branch point is the unique point whose deletion leaves three components, so every autohomeomorphism fixes it, establishing the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) with [finitely many orbits](finitely-many-orbits.md). By contrast, retracting onto the circle and rotating gives a fixed-point-free continuous self-map, so it lacks the [fixed-point property](fixed-point-property.md).
