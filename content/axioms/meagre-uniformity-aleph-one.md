---
name: 'The uniformity number of category is $\aleph_1$'
abbreviation: '$\mathrm{non}(\mathcal{M}) = \aleph_1$'
negation: '$\mathrm{non}(\mathcal{M}) > \aleph_1$'
consistency: '$\mathrm{non}(\mathcal{M}) = \aleph_1$ follows from CH and holds in the Cohen real model; its negation holds in the random real model and under $\mathsf{MA}(\aleph_1)$. Both statements are consistent relative to ZFC.'
lean: TopologyByExample.CardinalCharacteristics.meagreUniformityNumber = Cardinal.aleph 1
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5 and §11
  note: 'consistency of $\mathrm{non}(\mathcal{M}) = \aleph_1$ (under CH and in the Cohen real model) and its position in Cichoń’s diagram'
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2 and Chapter VIII, §6
  note: 'consistency of the negation $\mathrm{non}(\mathcal{M}) > \aleph_1$ under $\mathsf{MA}(\aleph_1)$ (and in the random real model)'
---
## Statement

The *uniformity number of the meagre ideal* $\mathrm{non}(\mathcal{M})$ is the least cardinality of a non-meagre subset of Baire space $\mathbb{N}^{\mathbb{N}}$. Because every nonempty Polish space without isolated points contains a [dense $G_\delta$ subspace homeomorphic to $\mathbb{N}^{\mathbb{N}}$](../theorems/crowded-polish-baire-embedding.md), replacing $\mathbb{N}^{\mathbb{N}}$ by $\mathbb{R}$ or any nonempty crowded Polish space yields the same cardinal.

The axiom **$\mathrm{non}(\mathcal{M}) = \aleph_1$** states that $\mathrm{non}(\mathcal{M}) = \aleph_1$. Since every countable subset of $\mathbb{N}^{\mathbb{N}}$ is meagre while $\mathbb{N}^{\mathbb{N}}$ itself is non-meagre, $\aleph_1 \le \mathrm{non}(\mathcal{M}) \le \mathfrak{c}$; thus the axiom holds if and only if $\mathbb{N}^{\mathbb{N}}$ has a non-meagre subset of cardinality $\aleph_1$, and its negation is $\mathrm{non}(\mathcal{M}) > \aleph_1$. It follows from the existence of a [Luzin set](exists-luzin-set.md) and implies [$\mathfrak{b} = \aleph_1$](bounding-number-aleph-one.md).
