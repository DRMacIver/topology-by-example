---
name: A connected set above the base lies in a single tooth
status: lean
lean: TopologyByExample.CombSpace.fst_eq_of_isPreconnected
order: 1
---
## Statement

Let $S \subseteq C$ be connected, with $y > 0$ for every $(x, y) \in S$. Then any two
points of $S$ have the same first coordinate.

## Proof

Every point $(x, y)$ of $C$ with $y > 0$ lies on a tooth, so $x \in T$. The
projection $(x, y) \mapsto x$ is continuous, so it maps $S$ onto a connected
subset $P$ of $\mathbb{R}$ contained in the countable set $T$. A connected subset
of $\mathbb{R}$ with two points $u < v$ contains the whole interval $[u, v]$, which
is uncountable. So $P$ has at most one point, which is the claim. $\blacksquare$
