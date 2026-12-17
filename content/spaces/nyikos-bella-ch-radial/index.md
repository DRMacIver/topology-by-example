---
name: Nyikos–Bella separable radial scattered compactum under CH
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.NyikosBellaChRadial.nonempty
    lean_proof: TopologyByExample.NyikosBellaChRadial.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.NyikosBellaChRadial.nontrivial
    lean_proof: TopologyByExample.NyikosBellaChRadial.nontrivial required_pos_ch
lean:
  type: TopologyByExample.NyikosBellaChRadial.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
references:
  - source: encyclopedia-general-topology
    locator: Radial and pseudoradial spaces
forms:
  subject: the Nyikos–Bella radial scattered compactum
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md). By transfinite recursion along $\omega_1$, build a strictly increasing modulo-finite tower $(C_\alpha)_{\alpha < \omega_1}$ of coinfinite subsets of $\mathbb{N}$ such that every infinite subset $R \subseteq \mathbb{N}$ is either eventually contained modulo finite sets in some $C_\alpha$ or meets every $C_\alpha$ in a finite set (a selective co-tower / splitting-avoiding tower of length $\omega_1$). Equip $L = \mathbb{N} \sqcup \omega_1$ with the locally compact scattered topology in which points of $\mathbb{N}$ are isolated and basic neighbourhoods of $\alpha < \omega_1$ have the form $(\beta, \alpha] \cup ((C_\alpha \setminus C_\beta) \setminus F)$ for $\beta < \alpha$ and finite $F \subseteq \mathbb{N}$. The **Nyikos–Bella radial scattered compactum** is the one-point compactification $X = \alpha(L) = L \cup \{\infty\}$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [scattered](../../properties/scattered.md), [zero-dimensional](../../properties/zero-dimensional.md), [separable](../../properties/separable.md), [radial](../../properties/radial.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not countably tight](../../properties/countable-tightness.md), [not hereditarily separable](../../properties/hereditarily-separable.md), and [not completely normal](../../properties/completely-normal.md).
