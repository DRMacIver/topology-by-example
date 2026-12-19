---
name: Hemicompactness in σ-compact Markov $k$-Menger spaces
kind: implication
hypotheses: [sigma-compact, markov-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.hemi_of_sigmaCompact
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.hemi_of_sigmaCompact X t h1 h2"
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[Markov $k$-Menger](../properties/markov-k-menger.md) space
is [hemicompact](../properties/hemicompact.md).

## Proof

The Markov strategy gives a [sequence of sets](markov-k-menger-relative-cofinal.md)
$A_n$ such that each compact set lies in some $A_n$ and every open cover
of $X$ has a finite subfamily covering $A_n$ for each $n$. The strategy
also [wins with full history available](markov-k-menger-implies-strategically-k-menger.md),
so each $A_n$ has a [compact bound](compact-bounds-strategic-sigma-compact.md)
$K_n$. Each compact set then lies in some $K_n$. $\blacksquare$
