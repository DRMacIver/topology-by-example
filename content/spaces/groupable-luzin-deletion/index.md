---
name: Luzin set with groupable ω-subcovers and countable deletions
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.GroupableLuzinDeletion.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.GroupableLuzinDeletion.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.GroupableLuzinDeletion
  module: TopologyByExample.Spaces.GroupableLuzin.Refinement
forms:
  subject: the Luzin set with groupable ω-subcovers and countable deletions
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).
Let $Y\subseteq\mathbb Z^{\mathbb N}$ be the
[Luzin set with groupable ω-subcovers](../groupable-luzin-set/index.md).
On the same set give $Y'$ the topology with basis all sets $V\setminus C$
for $V$ open in $Y$ and $C$ countable.

## Description

The refined space is [Hausdorff](t2.md) and [Baire](baire.md).
[Every countable set is closed](countable-sets-closed.md), so
[all compact sets are finite](../../theorems/countable-sets-closed-implies-anticompact.md).
It is [Rothberger](rothberger.md) with
[groupable ω-subcovers](omega-choose-groupable.md) and
[fails the ω-Menger property](omega-menger.md).
