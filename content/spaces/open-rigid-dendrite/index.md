---
name: Open rigid dendrite
aliases:
- punctured rigid dendrite
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.OpenRigidDendrite.nontrivial
  lean_proof: (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
- condition: nontrivial
  status: lean
  lean: TopologyByExample.OpenRigidDendrite.nontrivial
lean:
  type: TopologyByExample.OpenRigidDendrite
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the open rigid dendrite
---
## Definition

Remove the root endpoint $0$ from the [rigid compact dendrite](../rigid-dendrite/index.md), equipping the complement $X \setminus \{0\}$ with the subspace topology.

## Description

As a dense open proper subspace of a compact Hausdorff space, the open rigid dendrite is locally compact, $\sigma$-compact, and non-compact, while remaining connected, locally connected, contractible, one-dimensional, and [rigid](../../properties/rigid.md). Sliding points halfway toward the deleted root along the spine produces a fixed-point-free continuous self-map.
