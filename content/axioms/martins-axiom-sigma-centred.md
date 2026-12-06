---
name: Martin’s axiom for $\sigma$-centred posets
abbreviation: $\mathsf{MA}(\sigma\text{-centred})$
negation: $\mathsf{MA}(\sigma\text{-centred})$ fails
consistency: $\mathsf{MA}(\sigma\text{-centred})$ holds under CH (vacuously) and in models of $\mathsf{MA}+\neg\mathrm{CH}$; its negation holds in models where $\mathfrak p<\mathfrak c$. Both are consistent relative to ZFC.
lean: TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull
references:
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2; Chapter VIII, §6
  note: consistency of $\mathsf{MA}(\sigma\text{-centred})$ (holds under CH and under $\mathsf{MA}$)
- source: halbeisen-2025-combinatorial-set-theory
  locator: Chapter 14
  note: consistency of the negation (fails whenever $\mathfrak p<\mathfrak c$, e.g. in Cohen extensions)
---
## Statement

A subset $Q$ of a partial order $(P, \le)$ is *centred* if every finite subset of $Q$ has a common upper bound in $P$, and $P$ is *$\sigma$-centred* if it is a countable union of centred subsets. Every $\sigma$-centred partial order satisfies the countable chain condition.

**Martin’s axiom for $\sigma$-centred posets**, written $\mathsf{MA}(\sigma\text{-centred})$, asserts that for every cardinal $\kappa < \mathfrak{c}$, every nonempty $\sigma$-centred partial order $P$, and every family $\mathcal{D}$ of at most $\kappa$ open dense subsets of $P$, there exists a filter $G \subseteq P$ meeting every member of $\mathcal{D}$.
