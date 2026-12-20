---
name: A Markov Menger factor preserves 2-Markov Menger
kind: transfer
operator: product
clauses:
  - [~arg1.2-markov-menger, ~arg2.markov-menger, result.2-markov-menger]
  - [~arg1.markov-menger, ~arg2.2-markov-menger, result.2-markov-menger]
status: lean
lean: TopologyByExample.CoverGames.Rule.finite_guard
lean_proof: >-
  ⟨TopologyByExample.CoverGames.Rule.finite_guard,
  fun h g ↦ (TopologyByExample.CoverGames.wins_iff (Homeomorph.prodComm Y X)).mp
    (TopologyByExample.CoverGames.Rule.finite_guard g h)⟩
---
## Statement

If one factor is [2-Markov Menger](../properties/2-markov-menger.md)
and the other is [Markov Menger](../properties/markov-menger.md),
their product is 2-Markov Menger.

## Proof

Take $X$ to be the 2-Markov Menger factor. Start a fresh copy of its
strategy on every tail of the play. In inning $n$ take the union of
the $n+1$ replies. Each uses only the current and possibly the preceding
offer. Every point is now covered arbitrarily late because the copy
started at turn $j$ covers it at some turn $n\ge j$.

Cover $Y$ by an increasing sequence of
[one-turn regions](markov-product-regions.md) $E_n$, taking finite
unions of the first regions. Given the product cover at turn $n$,
offer on $X$ the open sets $U$ such that $U\times E_n$ is covered by
finitely many members. The [rectangle argument](markov-product-regions.md)
shows that these sets cover $X$. Return fixed witnessing members for the
finitely many selected sets. Every pair $(x,y)$ is covered when $x$ is
hit sufficiently late that $y\in E_n$. Swapping coordinates gives the
reverse order of factors. $\blacksquare$
