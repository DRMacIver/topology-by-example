---
name: 'The covering number of category is $\aleph_1$'
abbreviation: '$\mathrm{cov}(\mathcal{M}) = \aleph_1$'
negation: '$\mathrm{cov}(\mathcal{M}) > \aleph_1$'
consistency: '$\mathrm{cov}(\mathcal{M}) = \aleph_1$ follows from CH and holds in the random real model; its negation holds in the Cohen real model and under $\mathsf{MA}(\aleph_1)$. Both statements are consistent relative to ZFC.'
lean: TopologyByExample.CardinalCharacteristics.meagreCoveringNumber = Cardinal.aleph 1
references:
- source: blass-2003-combinatorial-cardinal
  locator: §5 and §11
  note: 'consistency of $\mathrm{cov}(\mathcal{M}) = \aleph_1$ (under CH and in the random real model) and its position in Cichoń’s diagram'
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2 and Chapter VII, §5–§6
  note: 'consistency of the negation $\mathrm{cov}(\mathcal{M}) > \aleph_1$ under $\mathsf{MA}(\aleph_1)$ and after adding $\aleph_2$ Cohen reals'
---
## Statement

A subset of a topological space is *meagre* (or *of first category*) if it is a countable union of nowhere-dense subsets. The *covering number of the meagre ideal* $\mathrm{cov}(\mathcal{M})$ is the least cardinality of a family of meagre subsets of Baire space $\mathbb{N}^{\mathbb{N}}$ whose union is $\mathbb{N}^{\mathbb{N}}$. Because every nonempty Polish space without isolated points contains a [dense $G_\delta$ subspace homeomorphic to $\mathbb{N}^{\mathbb{N}}$](../theorems/crowded-polish-baire-embedding.md), replacing $\mathbb{N}^{\mathbb{N}}$ by $\mathbb{R}$ or any nonempty crowded Polish space yields the same cardinal.

The axiom **$\mathrm{cov}(\mathcal{M}) = \aleph_1$** states that $\mathrm{cov}(\mathcal{M}) = \aleph_1$. By the Baire category theorem $\aleph_1 \le \mathrm{cov}(\mathcal{M}) \le \mathfrak{c}$, so the axiom holds if and only if $\mathbb{N}^{\mathbb{N}}$ can be covered by $\aleph_1$ meagre sets, and its negation is $\mathrm{cov}(\mathcal{M}) > \aleph_1$. It follows from [$\mathfrak{d} = \aleph_1$](dominating-number-aleph-one.md) and from the existence of a [Sierpiński set](exists-sierpinski-set.md), and is refuted by [Martin’s axiom at $\aleph_1$](martins-axiom-aleph-one.md).
