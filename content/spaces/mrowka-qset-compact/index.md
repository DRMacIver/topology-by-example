---
name: One-point compactification of the Cantor-tree Mrówka space on a Q-set
construction: base
requires:
- martins-axiom-sigma-centred
- ~ch
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.MrowkaQSetCompact.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.MrowkaQSetCompact.nontrivial
lean:
  type: TopologyByExample.MrowkaQSetCompact.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred
    required_neg_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
references:
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2
- source: handbook-set-theoretic-topology
  locator: Chapter 16 (Tall), Example G'
forms:
  subject: the one-point compactification of the Cantor-tree Mrówka space on a Q-set
---
## Definition

Assume [Martin’s axiom for $\sigma$-centred posets](../../axioms/martins-axiom-sigma-centred.md) together with the negation of [the continuum hypothesis](../../axioms/ch.md). Fix a subset $Q \subseteq 2^\omega$ of cardinality $\aleph_1$ (a $Q$-set under these assumptions) and let $\Psi(\mathcal{A}_Q) = 2^{<\omega} \cup Q$ be the Mrówka space of the almost disjoint family of branches $\{q \upharpoonright n : n < \omega\}$ ($q \in Q$). The space is the one-point compactification $\alpha(\Psi(\mathcal{A}_Q))$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [separable](../../properties/separable.md), [scattered](../../properties/scattered.md), [zero-dimensional](../../properties/zero-dimensional.md), [completely normal](../../properties/completely-normal.md), [Fréchet–Urysohn](../../properties/frechet-urysohn.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not first countable](../../properties/first-countable.md), [not hereditarily separable](../../properties/hereditarily-separable.md), and [not hereditarily paracompact](../../properties/hereditarily-paracompact.md).
