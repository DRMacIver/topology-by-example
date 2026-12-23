---
name: strategically k-Rothberger
role: secondary
cross_ids:
  pi-base: P000157
lean: TopologyByExample.CoverGames.Wins .compact .one .history X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: strategically k-Rothberger
  predicate: is strategically k-Rothberger
  negation: is not strategically k-Rothberger
  plural: are strategically k-Rothberger
  plural_negation: are not strategically k-Rothberger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects one member of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **strategically k-Rothberger** if the second player has a winning strategy.
The strategy may use the entire history of the play up to that turn.

## Motivation

The strategically $k$-Rothberger property is the game-theoretic strengthening of the [k-Rothberger](k-rothberger.md) property, demanding a winning strategy for the second player when selecting a single set from each $k$-cover. It lies between the [Markov k-Rothberger](markov-k-rothberger.md) property and the non-strategic $k$-Rothberger property, and it implies being [strategically k-Menger](strategically-k-menger.md). In selection principles and $C_k$-theory, it serves as a strong covering condition that reflects countable tightness and related game-theoretic properties of compact-open function spaces.
