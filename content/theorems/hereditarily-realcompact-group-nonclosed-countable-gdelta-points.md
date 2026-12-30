---
name: Gδ points in hereditarily realcompact groups with a nonclosed countable set
kind: implication
hypotheses: [admits-topological-group-structure, hereditarily-realcompact, ~countable-sets-closed]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.PuncturedRealcompact.gdelta
---
## Statement

A [hereditarily realcompact](../properties/hereditarily-realcompact.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [nonclosed countable set](../properties/countable-sets-closed.md)
has [Gδ points](../properties/gdelta-points.md).

## Proof

Let $B$ be a countable set that is not closed and take $v\in\overline B\setminus B$.
The maps $R_z(y)=zv^{-1}y$ for $z\in B$ are continuous and move
every point. The identity belongs to their pointwise closure by
continuity of multiplication. The space is itself realcompact, hence
[Hausdorff](realcompact-implies-hausdorff.md), and every punctured
subspace is realcompact, so the [criterion for a single point](realcompact-puncture-countable-maps.md)
applies at every point. $\blacksquare$
