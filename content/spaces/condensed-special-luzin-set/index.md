---
name: Condensed special Luzin set
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.CondensedSpecialLuzin.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.CondensedSpecialLuzin.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.CondensedSpecialLuzin
  module: TopologyByExample.Spaces.CondensedLuzin
forms:
  subject: the condensed special Luzin set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md), and let $L\subseteq \mathbb Z^{\mathbb N}$ be the
[special Luzin set](../special-luzin-set/index.md). The space is
$$
C=\{x\in L:U\cap L\text{ is uncountable for every neighbourhood }U\text{ of }x\}
$$
with the subspace topology.

## Description

[Only countably many points](cardinality-c.md) of $L$ are removed. The space is a [Baire space](baire.md) and is
[Rothberger](rothberger.md), but it is [not ω-Menger](omega-menger.md). It is [metrizable](metrizable.md),
[zero-dimensional](zero-dimensional.md) and has [cardinality $\mathfrak c$](cardinality-c.md).
