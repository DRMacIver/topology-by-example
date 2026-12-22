---
name: Diamond for stationary systems
abbreviation: '$\diamondsuit_{\mathrm{stat}}$'
negation: '$\diamondsuit_{\mathrm{stat}}$ fails'
consistency: 'Holds at every regular uncountable cardinal in Gödel’s constructible universe $L$; its negation follows from $\neg\mathrm{CH}$ (since $\diamondsuit_{\mathrm{stat}}$ at $\aleph_1$ implies $\diamondsuit$ and hence $\mathrm{CH}$). Both are consistent relative to ZFC.'
lean: TopologyByExample.OrdinalCombinatorics.DiamondForStationarySystemsUniv.{u}
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 15 (Tall), Section 2, pp. 694–700
  note: definition of stationary systems and diamond for stationary systems, consistency in L, and applications to collectionwise Hausdorffness
- source: godel-1940
  locator: the constructible universe
  note: consistency of V = L relative to ZFC
---
## Statement

Let $\kappa$ be a regular uncountable cardinal. A *stationary system* on $\kappa$ is a family $(S_f)_{f : \kappa \to \kappa}$ of stationary subsets of $\kappa$ satisfying initial-segment coherence: whenever $f, g : \kappa \to \kappa$ agree below an ordinal $\alpha < \kappa$, one has $\alpha \in S_f$ if and only if $\alpha \in S_g$.

The **diamond principle for stationary systems** ($\diamondsuit_{\mathrm{stat}}$) asserts that for every regular uncountable cardinal $\kappa$ and every stationary system $(S_f)_{f : \kappa \to \kappa}$ on $\kappa$, there exists a sequence $(g_\alpha)_{\alpha < \kappa}$ of partial functions $g_\alpha : \alpha \to \kappa$ such that for every $f : \kappa \to \kappa$, the set
$$
\{\alpha \in S_f : f \upharpoonright \alpha = g_\alpha\}
$$
is stationary in $\kappa$.
