---
name: Four-point crown
aliases:
- four-point pseudocircle
- 2-by-2 crown poset
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.FourPointCrown
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the four-point crown
---
## Definition

The **four-point crown** is the four-element set $\{a_0, a_1, b_0, b_1\}$ with the Alexandrov upper-set topology of the partial order whose sole strict relations are $a_i < b_j$ for all $i, j \in \{0, 1\}$.

## Description

The two minimal points $\{a_0, a_1\}$ and the two maximal points $\{b_0, b_1\}$ form two orbits that may be independently swapped, so $\operatorname{Homeo}(X) \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$. It is a [finite](finite.md), [connected](connected.md), non-$T_1$ [$T_0$](t0.md) space with a non-trivial [abelian homeomorphism group](abelian-homeomorphism-group.md) that fails both [homogeneity](../../properties/homogeneous.md) and the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).
