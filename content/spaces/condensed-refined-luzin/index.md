---
name: Condensed generic Luzin set with countable deletions
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.CondensedLuzinDeletion.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.CondensedLuzinDeletion.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.CondensedLuzinDeletion
  module: TopologyByExample.Spaces.CondensedLuzinDeletion
forms:
  subject: the condensed generic Luzin set with countable deletions
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). On the
[condensed generic Luzin set](../condensed-generic-luzin-set/index.md) $C\subseteq\mathbb R$ take as a basis all sets
$V\setminus A$, where $V$ is relatively open in $C$ and $A$ is countable.

## Description

The space is [Hausdorff](t2.md) and [every countable set is closed](countable-sets-closed.md). It is a
[Baire space](baire.md) [without isolated points](has-isolated-point.md). It is
[ω-Rothberger](omega-rothberger.md) but [does not have groupable ω-subcovers](omega-choose-groupable.md). Its
[cardinality is $\mathfrak c$](cardinality-c.md).
