---
name: Spaces with unique sequential limits and fewer than continuum many points are totally path disconnected
kind: implication
hypotheses:
- cardinality-less-than-c
- unique-sequential-limits
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.SatH.totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum
---
## Statement

Every space with [unique sequential limits](../properties/unique-sequential-limits.md) and
[cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) is
[totally path disconnected](../properties/totally-path-disconnected.md). Equivalently, a space with unique
sequential limits that has a nonconstant path has at least $\mathfrak{c}$ points.

## Proof

Let $\gamma : [0,1] \to X$ be a path with $\gamma(0) \ne \gamma(1)$, and let
$R = \{(s,t) : \gamma(s) = \gamma(t)\}$. If $(s_n,t_n) \in R$ converges to $(s,t)$, then the sequence
$\gamma(s_n) = \gamma(t_n)$ converges both to $\gamma(s)$ and to $\gamma(t)$, so these agree by uniqueness
of sequential limits. Thus $R$ is sequentially closed, hence closed in the metrisable space $[0,1]^2$.

Let $q : [0,1] \to Q$ be the quotient by $R$. The saturation of a closed set $C$ is the projection to the
second factor of the compact set $R \cap (C\times[0,1])$, so it is closed, and $q$ is a closed map. It
follows that points of $Q$ are closed, and that disjoint closed fibres of $q$ have disjoint saturated open
neighbourhoods, since $[0,1]$ is normal. So $Q$ is a compact Hausdorff space, connected as the image of
$[0,1]$, and $q(0) \ne q(1)$. The path $\gamma$ factors through $q$ and a continuous injection
$j : Q \to X$.

By Urysohn's lemma there is a continuous $u : Q \to [0,1]$ with $u(q(0)) = 0$ and $u(q(1)) = 1$. Its image is
connected, so $u$ is onto $[0,1]$. Choosing a preimage of each point of $[0,1]$ and applying $j$ gives an
injection of $[0,1]$ into $X$, so $|X| \ge \mathfrak{c}$. Hence if $|X| < \mathfrak{c}$ every path is
constant. $\blacksquare$
