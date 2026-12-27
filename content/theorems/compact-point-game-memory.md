---
name: 'One previous point suffices for a Markov win'
kind: general
concerns: {properties: [weakly-locally-compact, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.Strategy.Wins.one
references:
  - source: qagt-v34n1-p1-clontz
    locator: 'Questions 1.6–1.7, pp. 2–3'
    note: 'The Markov part, here under the sole assumption that each point has a compact neighbourhood.'
---
## Statement

If each point of $X$ has a
[compact neighbourhood](../properties/weakly-locally-compact.md),
a winning $k$-Markov strategy for K in the
[compact-point game](compact-point-game-blocks.md), for any
finite $k$, yields a winning $1$-Markov strategy.

## Proof

For compact $X$ play $X$ immediately. Otherwise take the
[block bounds](compact-point-game-blocks.md) $R_i$. Play the
empty set initially and, after the move $p_n$, play
$$
\bigcup_{i\le n}R_i(p_n).
$$
This finite union of compact sets depends only on the round and
the most recent point. Every legal play satisfies the hypothesis
of the [late visit argument](compact-point-game-late.md).
Thus it visits every compact set only finitely often, giving the
winning condition at each point by its compact neighbourhood. $\blacksquare$
