---
name: The union of an upper semicontinuous family of compact sets over a compact set is compact
kind: general
concerns: {properties: [k-analytic, compact]}
status: lean
lean: TopologyByExample.CompactlyAnalytic.isCompact_biUnion
---
## Statement

Let $(K_f)_{f\in\mathbb N^{\mathbb N}}$ be an upper semicontinuous family
of compact subsets of a space $X$: whenever $K_f\subseteq U$ with $U$ open, the
inclusion $K_g\subseteq U$ holds for all $g$ in some neighbourhood of $f$ in [Baire space](../spaces/baire-space/index.md).
For every compact $B\subseteq\mathbb N^{\mathbb N}$, the union
$\bigcup_{f\in B}K_f$ is compact.

## Proof

Given an open cover of the union, choose for each $f\in B$ a finite
subfamily covering $K_f$. Its union is open, so the same finite subfamily
covers $K_g$ for every $g$ in some open neighbourhood of $f$.
Finitely many such neighbourhoods cover $B$. Together the corresponding
finite subfamilies cover the whole union. $\blacksquare$
