---
name: Closed discrete kernels in level refinements
kind: general
concerns:
  properties: [compact, van-douwen-d-space]
status: lean
lean: TopologyByExample.LevelRefinement.dSpace
---
## Statement

For a compact space $Y$ and any function $h:Y\to\mathbb N$,
the [level refinement](level-ideal-closure.md) $X_h$ is a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

Given an open neighbourhood assignment $N$, select
[finitely many](level-ideal-cover-reduction.md) of the assigned sets
that miss only a small set $S$. Choose one centre for each selected
neighbourhood and adjoin these finitely many centres to $S$.

The resulting set $D$ is small. Every subset of $D$ is closed in
$X_h$ because its complement is a basic open set, so $D$ is closed
and discrete. The selected sets cover the complement of $S$ and each
point $s\in S$ belongs to $N(s)$. Hence the neighbourhoods assigned to
the points of $D$ cover $X_h$. $\blacksquare$
