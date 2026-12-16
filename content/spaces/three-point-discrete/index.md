---
name: Three-point discrete space
aliases:
- discrete three-point space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
lean:
  type: TopologyByExample.ThreePointDiscrete
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the three-point discrete space
---
## Definition

The **three-point discrete space** is the three-element set $\{0, 1, 2\}$ equipped with the discrete topology.

## Description

Because every bijection is a homeomorphism, its homeomorphism group is the symmetric group $S_3$, which is finite and non-abelian. It is [discrete](discrete.md), [finite](finite.md), [metrizable](../../properties/metrizable.md), [compact](../../properties/compact.md), and [admits a topological group structure](../../properties/admits-topological-group-structure.md) (via $\mathbb{Z}/3\mathbb{Z}$), while failing to have an [abelian homeomorphism group](abelian-homeomorphism-group.md) or to be [uniquely homogeneous](../../properties/uniquely-homogeneous.md).
