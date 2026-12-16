---
name: Sum of two open rigid dendrites
aliases:
- double open rigid dendrite
construction:
  operator: sum
  args:
  - open-rigid-dendrite
  - open-rigid-dendrite
lean:
  type: TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the sum of two open rigid dendrites
---
## Definition

The **sum of two open rigid dendrites** is the disjoint sum $D_0 \sqcup D_0$ of two copies of the [open rigid dendrite](../open-rigid-dendrite/index.md).

## Description

Because $D_0$ is connected, rigid, and non-compact, $D_0 \sqcup D_0$ is a non-compact metrizable space with $\operatorname{Homeo}(D_0 \sqcup D_0) \cong \mathbb{Z}/2\mathbb{Z}$, failing both the homeomorphism fixed-point property and finiteness of orbits.
