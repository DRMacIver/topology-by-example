---
name: 'An open refinement of order one on a disjoint closed family'
kind: general
concerns:
  properties: [subparacompact]
status: lean
lean: TopologyByExample.NetworkPairs.isolate
---
## Statement

Let $\mathcal U$ be an open cover of $X$ and $(F_i)$ a locally finite
family of pairwise disjoint closed sets, each contained in a member of
$\mathcal U$. There is an open cover refining $\mathcal U$ in which each
point of $\bigcup_i F_i$ belongs to exactly one member.

## Proof

For each $i$ choose a cover member $U_i$ containing $F_i$. Take the sets
$$
U_i\setminus\bigcup_{j\ne i}F_j
$$
and all sets $U\setminus\bigcup_i F_i$ for $U\in\mathcal U$. These sets
are open since each union of a subfamily of the $F_i$ is closed by local
finiteness. Each point outside the union is covered by the second family,
and each point of $F_i$ belongs only to the set displayed for $i$. $\blacksquare$
