---
name: Sierpiński cube
aliases:
- threefold product of Sierpiński space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.SierpinskiCube
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the Sierpiński cube
---
## Definition

The **Sierpiński cube** is the threefold product $\mathbb{S}^3 = \{0, 1\}^3$ of the [Sierpiński space](../sierpinski-space/index.md), with the product topology.

## Description

Permuting the three coordinates embeds $S_3$ into $\operatorname{Homeo}(\mathbb{S}^3)$ (in fact $\operatorname{Homeo}(\mathbb{S}^3) \cong S_3$), while every autohomeomorphism fixes the unique open singleton $(1, 1, 1)$. Thus the Sierpiński cube is a [finite](finite.md), [connected](connected.md), non-$T_1$ [$T_0$](t0.md) space with a non-abelian homeomorphism group and the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).
