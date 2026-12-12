---
value: true
status: lean
lean: TopologyByExample.CoverMore.circle
---
Project a subspace $S$ onto the original circle, with image $T$. If $S$ has no origin, it is homeomorphic to $T$. Otherwise use just the sheets through the origins retained in $S$. Their intersections with $S$ are open copies of $T$ covering $S$.

Pull an open cover back to $T$ on each sheet and take a locally finite open refinement there, possible since $T$ is metrizable. Transfer the refinements back to their respective sheets. At any $t\in T$ intersect the finitely many neighbourhoods witnessing local finiteness, one for each refinement. The inverse image of this intersection under the projection meets only finitely many members of the combined refinement. This proves paracompactness of $S$. $\blacksquare$
