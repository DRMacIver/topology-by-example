---
name: Sum of three open rigid dendrites
aliases:
- triple open rigid dendrite
construction:
  operator: sum
  args:
  - open-rigid-dendrite
  - two-open-rigid-dendrites
lean:
  type: TopologyByExample.OpenRigidDendrite ⊕ (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the sum of three open rigid dendrites
---
## Definition

The **sum of three open rigid dendrites** is the disjoint sum $(D_0 \sqcup D_0) \sqcup D_0$ of three copies of the [open rigid dendrite](../open-rigid-dendrite/index.md).

## Description

Permuting the three rigid connected summands yields $\operatorname{Homeo}((D_0 \sqcup D_0) \sqcup D_0) \cong S_3$, giving a non-compact metrizable space with a finite non-abelian homeomorphism group and no fixed-point property for homeomorphisms.
