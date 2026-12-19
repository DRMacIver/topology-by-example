---
name: Hemicompactness in Markov $k$-Menger spaces of size $\aleph_1$
kind: implication
hypotheses: [cardinality-aleph-one, markov-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.hemi_of_alephOne
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.hemi_of_alephOne X t h1 h2"
---
## Statement

Every [Markov $k$-Menger](../properties/markov-k-menger.md)
space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [hemicompact](../properties/hemicompact.md).

## Proof

Take a [sequence of sets](markov-k-menger-relative-cofinal.md)
$A_n$ such that each compact subset of $X$ lies in some $A_n$ and
each open cover of $X$ has a finite subfamily covering $A_n$ for
each $n$. A Markov strategy is a
[winning strategy](markov-k-menger-implies-strategically-k-menger.md)
even when the whole history is available. We can therefore take a
[compact bound](compact-bounds-strategic-aleph-one.md) $K_n$ for each $A_n$.
Every compact set then lies in some $K_n$. $\blacksquare$
