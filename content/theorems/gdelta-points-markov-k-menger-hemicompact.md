---
name: Hemicompactness in Hausdorff Markov $k$-Menger spaces with $G_\delta$ points
kind: implication
hypotheses: [t2, markov-k-menger, gdelta-points]
conclusion: hemicompact
status: lean
lean: TopologyByExample.ParameterizedHL.hemi_of_gdelta_points
lean_proof: "@TopologyByExample.ParameterizedHL.hemi_of_gdelta_points X t h1 h2 h3"
---
## Statement

Every Hausdorff [Markov $k$-Menger](../properties/markov-k-menger.md)
space with [$G_\delta$ points](../properties/gdelta-points.md) is
[hemicompact](../properties/hemicompact.md).

## Proof

Take [sets $B_n$ cofinal among compact subsets](markov-k-menger-relative-cofinal.md)
such that every open cover has a finite subfamily covering each given $B_n$.
A winning Markov strategy is also a [winning strategy with full information](markov-k-menger-implies-strategically-k-menger.md)
and hence gives the [$k$-Menger property](strategically-k-menger-implies-k-menger.md).
The singletons form a cover by compact $G_\delta$ sets. Thus there are
[compact sets $K_n$ containing the $B_n$](compact-bounds-gdelta-cover.md).
Every compact set is contained in some $K_n$. $\blacksquare$
