---
name: Real projective 3-space with an attached interval
aliases: ['$\mathbb{R}P^3 \vee [0, 1]$', '$\mathbb{R}P^3$ stick']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RP3Stick"
  module: TopologyByExample.Spaces.CWComplexes.Bundle02
forms:
  subject: 'real projective $3$-space with an attached interval'
---
## Definition

**Real projective $3$-space with an attached interval** $\mathbb{R}P^3 \vee [0, 1]$ is the wedge obtained by attaching the endpoint $0$ of the [unit interval](../unit-interval/index.md) to a basepoint of [real projective $3$-space](../real-projective-three-space/index.md).

## Description

Contracting the attached interval yields a homotopy equivalence $\mathbb{R}P^3 \vee [0, 1] \simeq \mathbb{R}P^3$, so this [compact](compact.md), [connected](connected.md) [CW-complex](cw-complex.md) of [covering dimension greater than one](dim-at-most-one.md) shares all homotopy and homology invariants of $\mathbb{R}P^3$: it [admits an H-space structure](h-space.md), is [not aspherical](aspherical.md), has [finite](finite-fundamental-group.md) [abelian](abelian-fundamental-group.md) nontrivial fundamental group $\mathbb{Z}/2\mathbb{Z}$ (hence $2$-torsion in $H_1$), and has [vanishing Euler characteristic](euler-characteristic-zero.md).

Because $\mathbb{R}P^3$ has no cut points and is strongly locally homogeneous, every autohomeomorphism fixes the attachment point, yielding the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) with [finitely many orbits](finitely-many-orbits.md), while breaking [homogeneity](homogeneous.md) and the [fixed-point property](fixed-point-property.md).
