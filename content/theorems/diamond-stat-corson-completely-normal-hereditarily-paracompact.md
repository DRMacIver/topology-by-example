---
name: 'Under $\diamondsuit_{\mathrm{stat}}$, completely normal Corson compacta are hereditarily paracompact'
kind: implication
hypotheses: [corson-compact, completely-normal]
conclusion: hereditarily-paracompact
status: lean
axioms: [diamond-for-stationary-systems]
lean: TopologyByExample.CompactHausdorff.diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact_univ
lean_proof: TopologyByExample.CompactHausdorff.diamondStat_corsonCompact_completelyNormal_hereditarilyParacompact_univ a1
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 15 (Tall), Section 2, pp. 694–700
  note: Fleissner–Watson character reduction and collectionwise Hausdorffness from diamond for stationary systems
- source: encyclopedia-general-topology
  locator: Generalizations of paracompactness, pp. 199–200
  note: paracompactness of normal locally compact metalindelöf spaces under V = L
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md). Every [completely normal](../properties/completely-normal.md) [Corson compact](../properties/corson-compact.md) space is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Every Corson compact space is compact Hausdorff, countably tight, and hereditarily metalindelöf (Yakovlev’s theorem), so every open subspace $U$ of a completely normal Corson compactum is normal, locally compact, Hausdorff, countably tight, and metalindelöf. Because a space is hereditarily paracompact if and only if every open subspace is paracompact, it suffices to show under $\diamondsuit_{\mathrm{stat}}$ that every normal, locally compact, Hausdorff, countably tight, metalindelöf space $X$ is paracompact.

Fix a point-countable open cover $\mathcal{U}$ of $X$ by sets with compact closures, and prove by simultaneous transfinite induction on infinite cardinals $\kappa$ that: (1) every open union of at most $\kappa$ members of $\mathcal{U}$ lies inside a clopen paracompact subspace of $X$, and (2) every discrete family of at most $\kappa$ compact subsets of $X$ can be separated by pairwise disjoint open sets. At $\kappa = \aleph_0$, normality yields (2) and $\aleph_1$-collectionwise Hausdorffness yields (1). At a regular uncountable cardinal $\kappa$, given a discrete family $(K_\alpha)_{\alpha < \kappa}$ of compact sets, the inductive hypothesis separates every initial subfamily $(K_\beta)_{\beta < \gamma}$ ($\gamma < \kappa$) by a discrete open family; intersecting Urysohn zero-sets yields a pairwise disjoint family $(C_\beta)_{\beta < \kappa}$ of compact sets with $K_\beta \subseteq C_\beta$, each possessing an outer neighbourhood base of size at most $\kappa$. Countable tightness ensures that $(C_\beta)_{\beta < \kappa}$ remains discrete. Applying $\diamondsuit_{\mathrm{stat}}$ at $\kappa$ to the stationary system of accumulation indices then forces a nonstationary separation assignment, giving (2), after which Fodor’s pressing-down lemma gives (1). At a singular cardinal $\kappa$, the inductive hypothesis supplies the closure-cover bound below $\kappa$, so Shelah’s singular compactness construction gives (1), which immediately implies (2). Taking $\kappa = |\mathcal{U}|$ shows that $X$ is paracompact. $\blacksquare$
