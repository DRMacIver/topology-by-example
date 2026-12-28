---
value: false
status: lean
lean: TopologyByExample.GoodDowker.ordinal_not_countablyMetacompact
lean_proof: by exact TopologyByExample.GoodDowker.ordinal_not_countablyMetacompact
  required_pos_club_2d_guessing_2d_star
---
## Proof

The sets $U_n=\bigcup_{i<n}L_i$ form an increasing open cover, since basic
neighbourhoods never increase the level. Any closed subset of $U_n$ is
countable by the [club argument](normal.md).

Suppose there were a point-finite open refinement covering the space.
Assign each member to some $U_i$ containing it. For each $n$, the complement
of the union of members assigned to indices $i>n$ is a closed subset of
$U_n$, hence countable. These complements cover the space by point-finiteness,
contradicting the uncountability of $\omega_1$. $\blacksquare$
