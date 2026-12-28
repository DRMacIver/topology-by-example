---
name: Relative compactness in a level refinement
kind: general
concerns:
  properties: [sigma-relatively-compact, compact, t2]
status: lean
lean: TopologyByExample.LevelRefinement.relative_iff
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, Definition 4.9'
---
## Statement

Let $Y$ be compact Hausdorff and let $X_h$ be the
[level refinement](level-ideal-closure.md) for $h:Y\to\mathbb N$.
A set $A\subseteq X_h$ is relatively compact, in the sense that
every open cover of $X_h$ has a finite subfamily covering $A$,
if and only if $h[A]$ is finite.

## Proof

*Bounded height gives relative compactness.*
For an open cover of $X_h$, the
[finite selection](level-ideal-cover-reduction.md) with $K=Y$ leaves a
small set uncovered. This set meets $A$ in only finitely many points
since $A$ meets only finitely many levels. Add a cover member for each
missed point of $A$.

*Relative compactness bounds the heights.*
Suppose $A$ meets infinitely many levels. Select one point of $A$ on
each such level to obtain an infinite set $B$. By compactness, $B$
has an accumulation point $p$ in $Y$. Starting with $Y$ as an open
neighbourhood of $p$, choose $b\in B$ in this neighbourhood different
from $p$. Inside the neighbourhood take disjoint open neighbourhoods of
$b$ and $p$. Keep the first for $b$ and repeat in the second.

The chosen points form an infinite set $S\subseteq A$ with pairwise
disjoint open neighbourhoods in $Y$. Thus $S$ is small. The sets
$X_h\setminus(S\setminus\{s\})$ for $s\in S$ form an open cover
of $X_h$. Each meets $S$ in just one point, contradicting relative
compactness. $\blacksquare$
