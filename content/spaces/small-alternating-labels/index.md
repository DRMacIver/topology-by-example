---
name: A countable homogeneous model for the alternating group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SmallAlternating.nonempty}
lean:
  type: TopologyByExample.SmallAlternating.Space
  module: TopologyByExample.Spaces.SmallAlternating
forms:
  subject: the countable homogeneous model for the alternating group
---
## Definition

Let $G$ be the alternating group $A_5$ on five letters. On every infinite coinfinite
subset of $\mathbb N$ take all labellings by $G$. Order these partial
functions by extension and give their union $E$ the topology of
all upward sets. Give $Q$ the quotient topology under simultaneous
left translation of the labels.

Choose a nonempty countable homogeneous subspace $X$ of $Q$ that is path
connected and aspherical, with fundamental group isomorphic to $G$
at each point. Require the compact-open topology on its homeomorphism
group to be a group topology and $X$ to be coherent. Such a
[subspace exists](results/existence.md).

## Description

The [first integral homology](trivial-first-homology.md) vanishes
although the [fundamental group](results/fundamental-group.md)
has [nontrivial torsion](torsion-free-fundamental-group.md).
