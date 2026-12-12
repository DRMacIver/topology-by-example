---
name: Periodic incidence sum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum, lean_proof: "TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.sequence"}
lean:
  type: TopologyByExample.Spaces.Incidence.Periodic.Y
  module: TopologyByExample.Spaces.PeriodicComponents
forms:
  subject: the periodic incidence sum
---
## Definition

For each $n\geq 0$ take the group
$$
G_n=\left(\bigoplus_{k\in\mathbb N} C_3\right) \times C_2^n,
$$
where $C_j$ denotes the cyclic group of order $j$. Give $G_n$ the
[incidence topology](../../families/incidence-spaces/index.md) with asymmetric
labels. The first two ternary generators supply a seed for the label construction. Take the
topological sum of these spaces.

## Description

The summands are the [homeomorphism orbits](open-orbits.md). Each has
only countably many translations. Choosing them independently gives
[uncountably many homeomorphisms](countable-homeomorphism-group.md)
of the sum, though [every sixth power is the identity](torsion-homeomorphism-group.md).
