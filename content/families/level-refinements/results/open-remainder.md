---
name: The free ultrafilters as an open subspace
order: 5
when: [distinct-principals]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.open_free
---
## Statement

If the principal ultrafilters have pairwise distinct heights, the
remainder $R$ is open in $X_h$.

## Proof

The set $D$ meets each level at most once. Its singleton neighbourhoods
in $\beta\mathbb N$ are pairwise disjoint. Thus $D$ is small, and
$X_h\setminus D$ is a basic open set. $\blacksquare$
