---
name: Cocountable coarsening of an uncountable space is not locally arc connected
kind: transfer
operator: cocountable-coarsening
clauses:
  - [arg1.countable, ~result.locally-arc-connected]
status: lean
lean: TopologyByExample.CocountableAt.not_locallyArcConnectedSpace
lean_proof: "fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.CocountableAt.not_locallyArcConnectedSpace hn h"
---
## Statement

If $X$ is uncountable, then its
[cocountable coarsening](../operators/cocountable-coarsening.md) is not
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Let $p$ be the coarsened point and let $V$ be any open neighbourhood of $p$ in the
cocountable coarsening $X'$. Since $X' \setminus V$ is countable and $X'$ is uncountable,
$V$ contains a point $y \neq p$. As in the proof that
[the cocountable coarsening is not arc connected](cocountable-coarsening-not-arc-connected.md),
no topological embedding $[0, 1] \hookrightarrow X'$ can pass through $p$, so $p$ and $y$
cannot be joined by an arc in $V$. Thus $p$ has no arc-connected open neighbourhood. $\blacksquare$
