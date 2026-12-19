---
name: Hemicompactness from a Markov $k$-Menger strategy in collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [collectionwise-hausdorff, van-douwen-d-space, markov-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.hemi_of_cwh_markovKMenger
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is [Markov $k$-Menger](../properties/markov-k-menger.md),
then it is [hemicompact](../properties/hemicompact.md).

## Proof

Take the [cofinal sets](markov-k-menger-relative-cofinal.md) $A_n$
given by the strategy. For each $n$ and each open cover of $X$,
finitely many members cover $A_n$, so the closure of their union
contains $\overline{A_n}$. By the
[compactness criterion](collectionwise-d-compact-finite-closures.md)
these closures $\overline{A_n}$ are compact. Every compact set
lies in one of them, since it already lies in some $A_n$. $\blacksquare$
