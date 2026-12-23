---
name: Luzin set with prescribed sums and countable deletions
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.SumLuzinDeletion.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.SumLuzinDeletion.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.SumLuzinDeletion
  module: TopologyByExample.Spaces.SumLuzin
forms:
  subject: the Luzin set with prescribed sums and countable deletions
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). On the [Luzin set with prescribed sums](../sum-luzin-set/index.md)
$L\subseteq\mathbb R$ take as a basis all sets $V\setminus A$, where $V$ is relatively open in $L$ and $A$ is countable.

## Description

The space is [Hausdorff](t2.md) and [every countable set is closed](countable-sets-closed.md). It is a [Baire space](baire.md) of
[cardinality $\mathfrak c$](cardinality-c.md). It is [Rothberger](rothberger.md) and [ω-Menger](omega-menger.md), but
[not ω-Rothberger](omega-rothberger.md), and it [does not have groupable ω-subcovers](omega-choose-groupable.md).
