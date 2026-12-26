---
name: Compact sets in a level refinement
kind: general
concerns:
  properties: [compact, t2]
status: lean
lean: TopologyByExample.LevelRefinement.compact_iff
---
## Statement

Let $Y$ be compact Hausdorff and let $X_h$ be the
[level refinement](level-ideal-closure.md) for $h:Y\to\mathbb N$.
A set $K$ is compact in $X_h$ if and only if $K$ is compact in $Y$
and $h[K]$ is finite.

## Proof

*Compactness in $Y$ and bounded height give compactness in $X_h$.*
Given a cover of $K$ by open sets of $X_h$, choose
[finitely many](level-ideal-cover-reduction.md) that leave only a
small subset of $K$ uncovered. The missed points lie on finitely
many levels, so there are only finitely many of them. Select an
additional cover member for each one.

*Compactness in $X_h$ gives both conditions.*
The identity $X_h\to Y$ is continuous, so $K$ is compact in $Y$.
It is relatively compact in $X_h$ since any open cover of $X_h$
covers $K$. The [relative compactness criterion](level-ideal-relative-compactness.md)
then bounds the heights. $\blacksquare$
