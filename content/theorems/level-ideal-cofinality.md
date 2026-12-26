---
name: Cofinal relatively compact sets in a level refinement
kind: general
concerns:
  properties: [sigma-relatively-compact, compact, t2]
status: lean
lean: TopologyByExample.LevelRefinement.relative_cofinal
references:
  - source: caruvana-clontz-holshouser-2024-selection
    locator: 'Preprint, Definition 4.33 and §6, Question 6'
    note: 'Definition of relative hemicompactness and its comparison with hemicompactness.'
---
## Statement

Let $Y$ be compact Hausdorff and let $X_h$ be the
[level refinement](level-ideal-closure.md) for $h:Y\to\mathbb N$.
The sets
$$
A_n=\{x\in X_h\mid h(x)\le n\},\qquad n\in\mathbb N,
$$
are relatively compact in $X_h$ and cofinal under inclusion among
its relatively compact subsets. A space with a countable family of
this kind is called *relatively hemicompact*.

## Proof

Each $A_n$ is [relatively compact](level-ideal-relative-compactness.md)
since it meets only the first $n+1$ levels. By the same criterion,
the height image of any relatively compact set $B$ is finite, hence
bounded above by some natural number $n$. Thus $B\subseteq A_n$. $\blacksquare$
