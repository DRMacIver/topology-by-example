---
name: Sum of three rigid compact dendrites
aliases:
- triple rigid dendrite
construction:
  operator: sum
  args:
  - rigid-dendrite
  - two-rigid-dendrites
lean:
  type: TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the sum of three rigid compact dendrites
---
## Definition

The **sum of three rigid compact dendrites** is the disjoint sum $(D \sqcup D) \sqcup D$ of three copies of the [rigid compact dendrite](../rigid-dendrite/index.md).

## Description

Permuting the three rigid connected summands yields $\operatorname{Homeo}((D \sqcup D) \sqcup D) \cong S_3$, giving a compact metrizable space with a finite, non-abelian homeomorphism group and no fixed-point property for homeomorphisms.
