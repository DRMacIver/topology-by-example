---
value: true
status: lean
lean: TopologyByExample.SemilatticeSeedCompletions.cofiniteRefinementGapGrid_coherentSpace
---
A subset of the cofinite refinement is compact if and only if it is compact in the underlying gap grid. Let $K_1$ and $K_2$ be compact saturated subsets. Covering $K_1$ by the principal upper sets $\uparrow x$ ($x \in K_1$) yields a finite subcover $\uparrow x_1 \cup \dots \cup \uparrow x_r$, so every point of $K_1$, and hence of $K_1 \cap K_2$, is bounded below in both integer coordinates. Any subset $A$ of the gap grid bounded below in both coordinates is compact: if an open cover had no finite subcover, we could recursively pick points $a_0, a_1, \dots \in A$ with $a_m \not\le a_n$ for all $m < n$; passing to a subsequence weakly increasing in the first coordinate and then in the second coordinate yields three points $a_{k_0}, a_{k_1}, a_{k_2}$ whose second coordinates either coincide on an adjacent pair or jump by at least $2$ from $a_{k_0}$ to $a_{k_2}$, forcing a comparability in the gap-grid order, a contradiction. Thus $K_1 \cap K_2$ is compact. $\blacksquare$
