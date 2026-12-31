---
name: Proper Forcing Axiom
abbreviation: '$\mathsf{PFA}$'
negation: '$\mathsf{PFA}$ fails'
consistency: 'Consistent together with $\mathfrak{c} = 2^{\aleph_1} = \aleph_2$, $\mathsf{MA}(\aleph_1)$, and $\mathsf{OCA}$ relative to the existence of a supercompact cardinal (Baumgartner 1984); its negation follows from $\mathrm{CH}$ (since $\mathsf{PFA}$ implies $\mathsf{MA}(\aleph_1)$ and hence $\neg\mathrm{CH}$).'
lean: TopologyByExample.SetTheory.PFAFor.{u}
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 21 (Baumgartner), Section 3, Theorem 3.1
  note: consistency of PFA from a supercompact cardinal via a Laver-guided countable-support proper iteration
- source: todorcevic-1989-partition
  locator: Chapter 8
  note: topological applications of the Proper Forcing Axiom
---
## Statement

A partial order $P$ is *proper* if for every starting condition $p_0 \in P$, Player II has a winning strategy in the countable-length properness game: at round $n \in \mathbb{N}$, Player I chooses a dense subset $D_n \subseteq P$ and Player II responds with a countable subset $B_n \subseteq P$; Player II wins if there exists a condition $q \ge p_0$ such that $D_n \cap \bigcup_{k \in \mathbb{N}} B_k$ is predense above $q$ for every $n \in \mathbb{N}$. Every partial order satisfying the countable chain condition, every countably closed partial order, and every partial order satisfying Baumgartner’s Axiom A is proper.

The **Proper Forcing Axiom** ($\mathsf{PFA}$) asserts that for every nonempty proper partial order $P$ and every family $\mathcal{D}$ of at most $\aleph_1$ open dense subsets of $P$, there exists a filter $G \subseteq P$ meeting every member of $\mathcal{D}$.
