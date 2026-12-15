---
name: Point targets for the Rothberger game
kind: general
concerns:
  properties: [markov-rothberger]
status: lean
lean: TopologyByExample.CoverGames.pointTargets
---
## Statement

In a nonempty [Markov Rothberger](../properties/markov-rothberger.md) space
$X$ there is a sequence $(a_n)$ such that every $x\in X$ belongs to every
neighbourhood of some $a_n$.

## Proof

Fix a winning Markov strategy. Let $S_n$ consist of the points which the
strategy covers at turn $n$ whatever open cover it receives then. If $x$
belonged to no $S_n$, at each turn we could present a cover for which the
response misses $x$. Since the response is independent of previous moves,
this play would defeat the strategy.

For each $n$ some point $a_n$ has every neighbourhood containing $S_n$.
Otherwise the open sets missing at least one point of $S_n$ would cover
$X$, leaving no possible response at turn $n$. Since the sets $S_n$ cover
$X$, the sequence has the required property. $\blacksquare$
