---
name: Existence of a Luzin set
abbreviation: Luzin set
negation: no Luzin set exists
consistency: 'A Luzin set exists under CH and in the Cohen real model; none exists in the random real model or under $\mathsf{MA}(\aleph_1)$. Both statements are consistent relative to ZFC.'
lean: TopologyByExample.SetTheory.ExistsLuzinSet
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 5 (Miller), §2, pp. 205–208
  note: 'consistency of a Luzin set under CH and in the Cohen real model'
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2 and Chapter VIII, §6
  note: 'consistency of the negation under $\mathsf{MA}(\aleph_1)$ (since $\mathrm{non}(\mathcal{M}) > \aleph_1$ excludes Luzin sets)'
---
## Statement

A subset $L \subseteq \mathbb{N}^{\mathbb{N}}$ of Baire space is a *Luzin set* if $L$ is uncountable and $L \cap M$ is countable for every meagre subset $M \subseteq \mathbb{N}^{\mathbb{N}}$.

The axiom **existence of a Luzin set** states that Baire space $\mathbb{N}^{\mathbb{N}}$ contains a Luzin set. It follows from the [continuum hypothesis](ch.md) via [$\mathrm{CH}$ implies a Luzin set exists](../theorems/ch-implies-exists-luzin-set.md) and implies [$\mathrm{non}(\mathcal{M}) = \aleph_1$](meagre-uniformity-aleph-one.md), so [Martin’s axiom at $\aleph_1$](martins-axiom-aleph-one.md) refutes it.
