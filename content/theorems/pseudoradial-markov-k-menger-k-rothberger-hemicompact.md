---
name: Hemicompactness of Markov $k$-Menger and $k$-Rothberger pseudoradial spaces
kind: implication
hypotheses: [pseudoradial, markov-k-menger, k-rothberger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.CompactBounds.hemi_of_pseudoradial
---
## Statement

Every [pseudoradial space](../properties/pseudoradial.md) that is both
[Markov $k$-Menger](../properties/markov-k-menger.md) and
[$k$-Rothberger](../properties/k-rothberger.md) is
[hemicompact](../properties/hemicompact.md).

## Proof

The [Markov strategy](markov-k-menger-relative-cofinal.md) gives a
countable family of relatively compact sets such that every compact set
lies in one of them. A Markov strategy is in particular a strategy with
full information. By the [compact bound theorem for pseudoradial spaces](compact-bounds-pseudoradial.md),
each member of the family lies in a compact set. These compact sets
witness hemicompactness. $\blacksquare$
