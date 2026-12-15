---
name: A space that is T₁ and Markov Rothberger is countable
kind: implication
hypotheses:
- t1
- markov-rothberger
conclusion: countable
status: lean
lean: TopologyByExample.ForbiddenTriples.k10_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is T₁](../properties/t1.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is countable](../properties/countable.md).

## Proof

Fix a winning Markov strategy for the second player. For each $n$ let
$S_n$ be the intersection of all sets the strategy can select on turn
$n$. Given distinct points $x,y\in X$, the sets $X\setminus\{x\}$ and
$X\setminus\{y\}$ form an open cover by T₁. The response to this cover
misses at least one of $x,y$, so $S_n$ has at most one point.

If a point belonged to none of the $S_n$, then on each turn the first
player could present a cover whose response misses that point. The
response is independent of earlier moves, so this would defeat the
strategy. Thus $X=\bigcup_n S_n$ is countable. $\blacksquare$

## Examples

* [The right order topology on $\mathbb{R}$](../spaces/right-order-reals/index.md) is not countable and is Markov Rothberger.
* [The circle](../spaces/circle/index.md) is not countable and is T₁.
* [The space of rational numbers](../spaces/rationals/index.md) is Markov Rothberger and is T₁.
