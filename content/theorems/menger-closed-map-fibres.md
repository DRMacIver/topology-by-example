---
name: Lifting Menger selections through closed maps with compact fibres
kind: general
concerns:
  properties: [menger, strategically-menger, 2-markov-menger, markov-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.Wins.pullback_finite
---
## Statement

Let $p:X\to Y$ be a closed map with compact fibres. If $Y$ is
[Menger](../properties/menger.md), then so is $X$. The same implication
holds for a winning strategy for the second player in the Menger game
with [full history](../properties/strategically-menger.md),
[the last two covers](../properties/2-markov-menger.md) or
[only the current cover](../properties/markov-menger.md).

## Proof

For each open cover $\mathcal U$ of $X$, take all open $V\subseteq Y$
for which $p^{-1}(V)$ is covered by finitely many members of
$\mathcal U$. These sets cover $Y$. Indeed, for any $y$ cover the
compact fibre $p^{-1}(y)$ by a finite subfamily with union $W$.
Then $Y\setminus p(X\setminus W)$ is a suitable open neighbourhood
of $y$.

For each such $V$ fix a witnessing finite subfamily, depending only
on $\mathcal U$ and $V$. Apply the selection or strategy on $Y$
to the transformed covers and take the union of the witnesses for
the finitely many sets selected at each turn. This covers $X$ and
uses no additional information about earlier or later turns.
$\blacksquare$
