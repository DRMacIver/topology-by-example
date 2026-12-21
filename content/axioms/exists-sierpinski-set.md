---
name: Existence of a Sierpiński set
abbreviation: Sierpiński set
negation: no Sierpiński set exists
consistency: 'A Sierpiński set exists under CH and in the random real model; none exists in the Cohen real model or under $\mathsf{MA}(\aleph_1)$. Both statements are consistent relative to ZFC.'
lean: TopologyByExample.SetTheory.ExistsSierpinskiSet
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, pp. 205–208
  note: 'consistency of a Sierpiński set under CH and in the random real model'
- source: blass-2003-combinatorial-cardinal
  locator: §5 and §11
  note: 'consistency of the negation in the Cohen real model and under $\mathsf{MA}(\aleph_1)$ (since $\mathrm{cov}(\mathcal{M}) > \aleph_1$ excludes Sierpiński sets)'
---
## Statement

A subset $S \subseteq \mathbb{R}$ is a *Sierpiński set* if $S$ is uncountable and $S \cap N$ is countable for every Lebesgue-null subset $N \subseteq \mathbb{R}$.

The axiom **existence of a Sierpiński set** states that $\mathbb{R}$ contains a Sierpiński set. It is the measure-theoretic dual of the existence of a [Luzin set](exists-luzin-set.md). It follows from the [continuum hypothesis](ch.md) via [$\mathrm{CH}$ implies a Sierpiński set exists](../theorems/ch-implies-exists-sierpinski-set.md) and implies [$\mathrm{cov}(\mathcal{M}) = \aleph_1$](meagre-covering-aleph-one.md), so [Martin’s axiom at $\aleph_1$](martins-axiom-aleph-one.md) refutes it.
