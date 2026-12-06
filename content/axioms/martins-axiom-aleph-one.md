---
name: Martin’s axiom at $\aleph_1$
abbreviation: $\mathsf{MA}(\aleph_1)$
negation: $\mathsf{MA}(\aleph_1)$ fails
consistency: $\mathsf{MA}(\aleph_1)$ holds in Solovay–Tennenbaum models of $\mathsf{MA}+\neg\mathrm{CH}$ and under the Proper Forcing Axiom; its negation follows from CH (since $\mathsf{MA}(\mathfrak c)$ is false in ZFC). Both are consistent relative to ZFC.
lean: TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)
references:
- source: kunen-1980-independence-proofs
  locator: Chapter II, §2, pp. 53–65; Chapter VIII, §6
  note: consistency of $\mathsf{MA}(\aleph_1)$ via iterated ccc forcing
- source: halbeisen-2025-combinatorial-set-theory
  locator: Chapter 14
  note: consistency of the negation (follows from CH, since $\mathsf{MA}(\mathfrak c)$ is false in ZFC)
---
## Statement

Let $(P, \le)$ be a nonempty partial order (ordered so that $p \le q$ means $q$ extends $p$). Elements $p, q \in P$ are *compatible* if they have a common upper bound; a subset $A \subseteq P$ is an *antichain* if its distinct elements are pairwise incompatible; and $P$ satisfies the *countable chain condition* (ccc) if every antichain in $P$ is countable. A subset $D \subseteq P$ is *open dense* if it is upward closed and cofinal in $P$. A *filter* on $P$ is a nonempty, upward-directed, downward-closed subset of $P$.

**Martin’s axiom at $\aleph_1$**, written $\mathsf{MA}(\aleph_1)$, states that for every nonempty ccc partial order $P$ and every family $\mathcal{D}$ of at most $\aleph_1$ open dense subsets of $P$, there exists a filter $G \subseteq P$ intersecting every member of $\mathcal{D}$.
