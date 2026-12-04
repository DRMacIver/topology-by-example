---
value: true
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTreeIrregularLattice.countablyMetacompactSpace
---
We cover $X$ by countably many closed, countably metacompact subspaces and apply the theorem that [a countable closed cover by countably metacompact subspaces implies countable metacompactness](../../theorems/countably-metacompact-countable-closed-cover.md).

The image $\iota(S)$ is a closed subspace homeomorphic to $S$, which is countably metacompact because $S$ is countable and T₁. For each depth $d \in \mathbb{N}$ and column $n \in \mathbb{N}$, let $W_{d, n}$ consist of $a_n$ together with all level-$0$ column-$n$ children of depth-$d$ nodes. Each $W_{d, n}$ is closed in $X$ and is a one-point wedge at $a_n$ of compact copies of $\omega_1 + 1$ whose punctured branches are pairwise disjoint open subsets of $W_{d, n}$; given any countable open cover $\{U_i\}$ of $W_{d, n}$ with $a_n \in U_{i_0}$, each branch outside $U_{i_0}$ is compact and covered by finitely many $U_i$, yielding a point-finite open refinement.

For each depth $d \in \mathbb{N}$, level $k \ge 1$, and column $n \in \mathbb{N}$, the closed band $F_{d, k, n}$ of depth-$d$ children on level $k$ in column $n$ is a disjoint open union of compact copies of $\omega_1 + 1$, hence countably metacompact. Likewise, for each $d \in \mathbb{N}$ and $k \ge 1$, the closed top-edge band $E_{d, k}$ of depth-$d$ children on the top edge $H$ of level $k$ is a disjoint open union of countably compact copies of $\omega_1$, hence countably metacompact. These countably many closed subspaces cover $X$, so $X$ is countably metacompact. $\blacksquare$
