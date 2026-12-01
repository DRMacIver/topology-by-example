---
name: Closures of individual words
order: 10
status: lean
lean: TopologyByExample.Gao.closure_singleton
references:
  - {source: gao-2024, locator: Lemma 1}
---
## Statement

The closure of $\{y\}$ is the set $T_y$ of truncations of $y$.

## Proof

The set $T_y$ is closed and contains $y$. Conversely, every subbasic
closed set containing $y$ contains its truncations. This holds for $T_z$
because a truncation of a truncation of $z$ is a truncation of $z$, and for
$K_n$ because truncation can only decrease length. Finite unions and arbitrary
intersections preserve this property. Every closed set containing $y$
therefore contains $T_y$. $\blacksquare$
