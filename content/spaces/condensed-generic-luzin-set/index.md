---
name: Condensed generic Luzin set
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.CondensedGenericLuzin.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.CondensedGenericLuzin.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.CondensedGenericLuzin
  module: TopologyByExample.Spaces.CondensedLuzin
forms:
  subject: the condensed generic Luzin set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md), and let $H\subseteq \mathbb R$ be the
[generic Luzin set](../generic-luzin-set/index.md). The space is
$$
C=\{x\in H:U\cap H\text{ is uncountable for every neighbourhood }U\text{ of }x\}
$$
with the subspace topology.

## Description

[Only countably many points](cardinality-c.md) of $H$ are removed. The space is a [Baire space](baire.md) and is
[ω-Rothberger](omega-rothberger.md), but it [does not have groupable ω-subcovers](omega-choose-groupable.md). It is
[metrizable](metrizable.md), [zero-dimensional](zero-dimensional.md) and has [cardinality $\mathfrak c$](cardinality-c.md).
