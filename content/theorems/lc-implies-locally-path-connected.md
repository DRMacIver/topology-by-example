---
name: A space that is $LC$ is locally path connected
kind: implication
hypotheses:
- lc
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.a5_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md), then $X$ [is locally path connected](../properties/locally-path-connected.md).

## Proof

Let $U$ be open in $X$. For each $x\in U$ choose a neighbourhood
$V\subseteq U$ of $x$ whose inclusion in $U$ is homotopic to a constant
map. The homotopy joins each point of $V$ to the same point of $U$ by
a path in $U$. Hence $V$ lies in the path component of $x$ in $U$.
Each path component of $U$ is therefore open in $X$, giving a basis
of open path connected sets. $\blacksquare$
