---
name: Markov k-Rothberger
role: secondary
cross_ids:
  pi-base: P000158
lean: TopologyByExample.CoverGames.Wins .compact .one .current X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: Markov k-Rothberger
  predicate: is Markov k-Rothberger
  negation: is not Markov k-Rothberger
  plural: are Markov k-Rothberger
  plural_negation: are not Markov k-Rothberger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects one member of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **Markov k-Rothberger** if the second player has a winning strategy.
The choice may depend only on the turn number and the current cover.

## Motivation

The Markov $k$-Rothberger property is the single-selection counterpart of [Markov $k$-Menger](markov-k-menger.md), requiring the second player to build a $k$-cover by picking just one open set per round using only the turn number and the current $k$-cover. It sits above [strategically $k$-Rothberger](strategically-k-rothberger.md) in the $k$-cover game hierarchy and imposes a strong smallness constraint on the family of compact subsets of the space. It is used in selection-principle theory to distinguish spaces whose compact subsets are controlled by countable or $\sigma$-compact structures from more general Rothberger-type spaces.
