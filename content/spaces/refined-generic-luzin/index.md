---
name: Generic Luzin set with countable deletions
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.GenericLuzinSpace.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.GenericLuzinSpace.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.LuzinDeletion.Space
  module: TopologyByExample.Spaces.LeafBundle022
forms:
  subject: the generic Luzin set with countable deletions
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). On the
[generic Luzin set](../generic-luzin-set/index.md) take as a basis all
sets $V\setminus C$, where $V$ is relatively open in the usual topology
of the line and $C$ is countable.

## Description

The refinement is [Hausdorff](t2.md), [makes every countable set closed](countable-sets-closed.md)
and [preserves the $\omega$-Rothberger property](omega-rothberger.md).
The second player still has [no winning strategy in the ordinary
Menger game](strategically-menger.md), and there are
[ω-covers without groupable ω-subcovers](omega-choose-groupable.md).
