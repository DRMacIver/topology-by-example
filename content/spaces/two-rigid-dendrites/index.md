---
name: Sum of two rigid compact dendrites
aliases:
- double rigid dendrite
construction:
  operator: sum
  args:
  - rigid-dendrite
  - rigid-dendrite
lean:
  type: TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle04
forms:
  subject: the sum of two rigid compact dendrites
---
## Definition

The **sum of two rigid compact dendrites** is the disjoint sum $D \sqcup D$ of two copies of the [rigid compact dendrite](../rigid-dendrite/index.md).

## Description

Because $D$ is connected and rigid, every autohomeomorphism of $D \sqcup D$ either fixes both summands pointwise or swaps them, giving $\operatorname{Homeo}(D \sqcup D) \cong \mathbb{Z}/2\mathbb{Z}$. It is a compact metrizable disconnected space with a finite, abelian, non-trivial homeomorphism group, infinitely many orbits, and no fixed-point property for homeomorphisms.
