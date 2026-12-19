---
name: Hemicompactness of Markov $k$-Menger and $k$-Rothberger $k_1$-spaces
kind: implication
hypotheses: [k1-space, markov-k-menger, k-rothberger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.hemi_of_kOne
---
## Statement

Every [$k_1$-space](../properties/k1-space.md) that is both
[Markov $k$-Menger](../properties/markov-k-menger.md) and
[$k$-Rothberger](../properties/k-rothberger.md) is
[hemicompact](../properties/hemicompact.md).

## Proof

The [Markov strategy](markov-k-menger-relative-cofinal.md) gives a
countable family of relatively compact sets such that every compact set
lies in one of them. A Markov strategy is in particular a strategy with
full information. By the [compact bound theorem for $k_1$-spaces](compact-bounds-k1.md),
each member of the family lies in a compact set. These compact sets
witness hemicompactness. $\blacksquare$
