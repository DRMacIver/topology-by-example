---
name: Compact Hausdorff spaces with a G-delta diagonal are metrizable (Šneider’s theorem)
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_gDelta_diagonal_metrizable
concerns:
  properties: [compact, t2, metrizable, perfectly-normal]
references:
  - source: engelking
    locator: Theorem 4.2.B / Corollary 4.2.10
  - source: encyclopedia-general-topology
    locator: Diagonal properties
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space whose diagonal $\Delta_X = \{(x, x) : x \in X\}$ is a $G_\delta$ subset of $X \times X$ is [metrizable](../properties/metrizable.md). In particular, the square $X \times X$ of any non-metrizable compact Hausdorff space is not [perfectly normal](../properties/perfectly-normal.md).

## Proof

Write $\Delta_X = \bigcap_{n \in \mathbb{N}} W_n$ with each $W_n \subseteq X \times X$ open. By compactness of $X$, for each $n$ cover $\Delta_X$ by finitely many open squares $U_{n,1}^2, \dots, U_{n,k_n}^2 \subseteq W_n$, and for each pair $(U_{n,i}, U_{n,j})$ whose closures in $X$ are disjoint choose a continuous Urysohn function $f_{n,i,j} : X \to [0, 1]$ separating $\overline{U_{n,i}}$ from $\overline{U_{n,j}}$. The resulting countable family of continuous functions separates all distinct points of $X$: for $x \neq y$, $(x, y) \notin W_n$ for some $n$, and compactness provides a shrinking refinement ensuring that the closures of the open sets containing $x$ and $y$ are disjoint at a later stage. Thus $X$ embeds continuously and injectively into the metrizable Hilbert cube $[0, 1]^{\mathbb{N}}$, and since $X$ is compact and the target is Hausdorff, this map is a homeomorphism onto its image. Finally, if $X \times X$ is perfectly normal, its closed diagonal $\Delta_X$ is $G_\delta$, forcing $X$ to be metrizable. $\blacksquare$
