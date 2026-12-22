---
name: strategically k-Menger
role: secondary
cross_ids:
  pi-base: P000160
lean: TopologyByExample.CoverGames.Wins .compact .fin .history X
lean_invariant: TopologyByExample.CoverGames.wins_iff
forms:
  adjective: strategically k-Menger
  predicate: is strategically k-Menger
  negation: is not strategically k-Menger
  plural: are strategically k-Menger
  plural_negation: are not strategically k-Menger
---
## Definition

A $k$-cover of $X$ is a family of proper open subsets of $X$
such that every compact subset of $X$ is contained in at least one member of the family.

On each turn $n \in \mathbb{N}$ the first player presents a $k$-cover
and the second player selects finitely many members of it. The second player
wins if the selected sets together form a $k$-cover.

A space is **strategically k-Menger** if the second player has a winning strategy.
The strategy may use the entire history of the play up to that turn.

## Motivation

The strategically $k$-Menger property strengthens the [k-Menger](k-menger.md) selection principle by requiring a winning strategy for the second player in the corresponding infinite game. It sits between the [Markov k-Menger](markov-k-menger.md) property, where the strategy may use only the current move and round number, and the non-strategic $k$-Menger property, and it is weaker than being [strategically k-Rothberger](strategically-k-rothberger.md). Because $k$-covers capture compactness rather than single points, this game-theoretic property is closely tied to the behaviour of function spaces $C_k(X)$ with the compact-open topology.
