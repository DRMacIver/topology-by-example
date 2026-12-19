---
name: Selections from indexed open families catching finite subsets
kind: general
concerns:
  properties: [omega-menger, omega-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Wins.select_omega_indexed
---
## Statement

Let $(U_{ni})_{i\in I_n}$ for $n\in\mathbb N$ be open families
in $X$, each containing a member covering any prescribed finite subset.
If $X$ is [ω-Menger](../properties/omega-menger.md), there are finite
$J_n\subseteq I_n$ such that each finite subset of $X$ lies in some
$U_{ni}$ with $i\in J_n$. If $X$ is [ω-Rothberger](../properties/omega-rothberger.md),
one can require each $J_n$ to be a singleton.

## Proof

If some $U_{ni}=X$, select $i$ there and any single index from every
other family. Even for the empty space, each family contains at least
one set since the empty subset is finite.

Otherwise the distinct sets in each family form an $\omega$-cover.
Apply the corresponding selection principle and choose a representing
index in its family for each selected open set. $\blacksquare$
