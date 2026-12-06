---
name: Non-zero-dimensional Gruenhage–Nyikos square $D(Q)^2$
construction: base
requires: [martins-axiom-sigma-centred, ~ch]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.GruenhageNyikosNonZd.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.GruenhageNyikosNonZd.nontrivial
lean:
  type: TopologyByExample.GruenhageNyikosNonZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
references:
  - source: kunen-1980-independence-proofs
    locator: Chapter II, §2 (Martin’s axiom and Q-sets)
  - source: encyclopedia-general-topology
    locator: Completely normal spaces and ordered compacta
forms:
  subject: the non-zero-dimensional Gruenhage–Nyikos square
---
## Definition

Assume [Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md) together with the negation of [the continuum hypothesis](../../axioms/ch.md). Choose a symmetric subset $Q \subseteq (0, 1/4) \cup (3/4, 1)$ of cardinality $\aleph_1$ disjoint from the middle interval $(1/4, 3/4)$, and let $D(Q)$ be the partial double arrow obtained by splitting each point of $Q$ in $[0, 1]$. The **non-zero-dimensional Gruenhage–Nyikos square** is the product $D(Q) \times D(Q)$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [separable](../../properties/separable.md), [first countable](../../properties/first-countable.md), [completely normal](../../properties/completely-normal.md), and of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), yet is [not zero-dimensional](../../properties/zero-dimensional.md), [not connected](../../properties/connected.md), [not hereditarily paracompact](../../properties/hereditarily-paracompact.md), and [not hereditarily separable](../../properties/hereditarily-separable.md).
