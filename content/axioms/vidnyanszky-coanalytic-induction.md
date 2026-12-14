---
name: Vidnyánszky's coanalytic induction principle
abbreviation: '$\mathrm{VCI}$'
negation: '$\mathrm{VCI}$ fails'
consistency: 'Holds in Gödel’s constructible universe $L$ (as Theorem 1.3 of Vidnyánszky), so it is consistent relative to ZFC.'
lean: TopologyByExample.VidnyanszkyCoanalyticInduction
references:
- source: vidnyanszky-2014
  locator: Theorem 1.3
  note: transfinite inductions producing coanalytic sets under V = L
- source: godel-1940
  locator: the constructible universe
  note: consistency of V = L relative to ZFC
---
## Statement

Let $X$ be a Polish space and let $\mathcal{A}$ be a family of subsets of $X$ parametrized by a Polish space $P$ via a Borel set $B \subseteq P \times X$, writing $B_p = \{x \in X : (p, x) \in B\}$ for each $p \in P$. Suppose that:

1. for every $p \in P$, every countable subset $C \subseteq X$, and every point $x \in B_p$, there is a Borel set of codes in $P$ witnessing the step condition, and the relation between points and stage codes is countable-to-one on the relevant Borel coding set;
2. for every countable collection of previously chosen sets from the family, every admissible stage condition admits a valid new choice avoiding the forbidden points already collected.

**Vidnyánszky's coanalytic induction principle** ($\mathrm{VCI}$) asserts that for every such Borel-parametrized induction with a Borel countable-to-one stage-coding relation on a Polish space $X$, there exists a coanalytic set $C \subseteq X$ (equivalently, an analytic complement $X \setminus C$) obtained by running the transfinite selection of length $\omega_1$ so that every stage condition is met by a point of $C$ and every point of $C$ lies in the union of the selected sets.
