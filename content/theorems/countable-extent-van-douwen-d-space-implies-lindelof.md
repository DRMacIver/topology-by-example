---
name: A space that has countable extent and is a D-space in the sense of van Douwen is Lindelöf
kind: implication
hypotheses:
- countable-extent
- van-douwen-d-space
conclusion: lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.k5_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k5_1 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [has countable extent](../properties/countable-extent.md) and [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md), then $X$ [is Lindelöf](../properties/lindelof.md).

## Proof

Given an open cover of $X$, choose for each $x\in X$ a member $N(x)$
containing $x$. The D-space property gives a closed discrete set
$D\subseteq X$ such that the sets $N(d)$ for $d\in D$ cover $X$.
By [countable extent](../properties/countable-extent.md), $D$ is
countable, so these sets give a countable subcover. $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) has countable extent and is not Lindelöf.
* [The circle](../spaces/circle/index.md) has countable extent and is a D-space in the sense of van Douwen.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not Lindelöf and is a D-space in the sense of van Douwen.
