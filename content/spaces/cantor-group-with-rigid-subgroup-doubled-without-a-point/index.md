---
name: Cantor group with a rigid subgroup doubled, without one point
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RigidSplit.Punctured.not_preconnectedSpace, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.RigidSplit.Punctured.not_preconnectedSpace inferInstance"}
lean:
  type: TopologyByExample.RigidSplit.Punctured
  module: TopologyByExample.Spaces.RigidSplit.Punctured
forms:
  subject: the Cantor group with a rigid subgroup doubled, without one point
---
## Definition

Let $S$ be the [Cantor group with the points of a rigid subgroup $G$ doubled](../cantor-group-with-rigid-subgroup-doubled/index.md), with the projection $\pi$ to the group $X$ of sequences. Let $b=0^0$ be one of the two points over the zero sequence. The space is the open subspace $S\setminus\{b\}$ of $S$.

## Description

The space is locally compact and [first countable](first-countable.md), but [not compact](compact.md), [not connected](connected.md) and [not metrizable](metrizable.md). It is [strongly 2-homogeneous](strongly-2-homogeneous.md). It has homeomorphisms of [infinite order](torsion-homeomorphism-group.md) and homeomorphisms [without fixed points](homeomorphism-fixed-point-property.md).

No homeomorphism maps a compact open set onto a proper subset of itself. So the homeomorphism group is a [topological group in the compact-open topology](compact-open-homeo-group.md).
