---
name: A countable homogeneous model for the induced group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SmallInduced.nonempty}
lean:
  type: TopologyByExample.SmallInduced.Space
  module: TopologyByExample.Spaces.SmallInduced
forms:
  subject: the countable homogeneous model for the induced group
---
## Definition

Let $G$ be the [induced group](../stage-induced-labels/index.md) $W$. On every infinite coinfinite
subset of $\mathbb N$ take all labellings by $G$. Order these partial
functions by extension and give their union $E$ the topology of
all upward sets. Give $Q$ the quotient topology under simultaneous
left translation of the labels.

Choose a nonempty countable homogeneous subspace $X$ of $Q$ that is path
connected and aspherical, with fundamental group isomorphic to $G$
at each point. Require the compact-open topology on its homeomorphism
group to be a group topology. Such a
[subspace exists](results/existence.md).

## Description

This [acyclic](acyclic.md) space has
[least open neighbourhoods](alexandrov.md).
Its [finitely generated fundamental group](finitely-generated-fundamental-group.md)
[contains an involution](torsion-free-fundamental-group.md).
