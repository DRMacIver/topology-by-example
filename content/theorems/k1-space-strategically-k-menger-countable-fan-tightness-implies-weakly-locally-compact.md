---
name: Compact neighbourhoods from fan tightness and the $k$-Menger game
kind: implication
hypotheses: [k1-space, strategically-k-menger, countable-fan-tightness]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.FanTightness.weaklyLocallyCompact
---
## Statement

A [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md) with
[countable fan tightness](../properties/countable-fan-tightness.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Fix $p$ and write $P$ for the intersection of all neighbourhoods of $p$.
The [strategy argument for relative compact neighbourhoods](relative-k-game-frechet-alpha-four.md)
uses two local facts. The first is [countable tightness](countable-fan-tightness-implies-countable-tightness.md).
For the second, suppose $p\in\overline{S_n}$ and $S_n\cap P=\varnothing$
for every $n$. We show some compact set meets infinitely many $S_n$.

Choose finite $B_n\subseteq S_n$ such that
$p\in\overline{\bigcup_n B_n}$. Suppose every compact set meets only
finitely many $S_n$. Consider
$$D=\bigcup_n\bigcup_{y\in B_n}\overline{\{y\}}.$$
For a compact $K$ its saturation, the intersection of all open sets
containing $K$, is compact. Indeed any finite union of open sets
covering $K$ also covers its saturation. If $\overline{\{y\}}$ meets
$K$, then $y$ lies in the saturation of $K$. Thus only finitely many of
the indicated singleton closures can meet $K$, and $D\cap K$ is
closed in $K$. The $k_1$ property makes $D$ closed. Hence $p\in D$,
which puts some $y\in B_n$ in $P$, a contradiction.

The strategy argument now gives a neighbourhood of $p$ covered
by finitely many members of each open cover of the space.
The [compact bound](compact-bounds-strategic-k1.md) puts
this neighbourhood inside a compact set. $\blacksquare$
