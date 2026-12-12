---
name: Normal P-spaces have dimension at most one
kind: implication
hypotheses: [normal, p-space]
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_pSpace
---
## Statement

Every [normal](../properties/normal.md) [P-space](../properties/p-space.md) has [covering dimension](../properties/dim-at-most-one.md) at most one. In fact, $\dim X\le 0$.

## Proof

Given an open cover $U_1,\ldots,U_m$, shrink it [one member at a time](normal-less-than-continuum-implies-dim-at-most-one.md) by normality to obtain an open cover $W_1,\ldots,W_m$ with $\overline{W_i}\subseteq U_i$. For each $i$, choose a continuous real function equal to zero on $\overline{W_i}$ and one off $U_i$ by Urysohn's lemma. Its zero set $C_i$ is closed and [open](p-space-open-fibres.md). Since $W_i\subseteq C_i\subseteq U_i$, the sets $C_i\setminus\bigcup_{j<i}C_j$ give a pairwise disjoint open shrinking covering the space. $\blacksquare$
