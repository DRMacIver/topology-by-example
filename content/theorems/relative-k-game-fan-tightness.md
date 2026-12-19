---
name: Relative compact neighbourhoods from countable fan tightness
kind: general
concerns:
  properties: [k1-space, strategically-k-menger, countable-tightness]
status: lean
lean: TopologyByExample.CoverGames.relative_at_of_fanTightness
---
## Statement

Let $X$ be a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md). Suppose $p\in X$ has countable
fan tightness. That is, whenever $p\in\overline{S_n}$ for all $n\in\mathbb N$,
there are finite $B_n\subseteq S_n$ with $p\in\overline{\bigcup_n B_n}$.
Then $p$ has a neighbourhood $V$ such that every open cover of $X$
has a finite subfamily covering $V$.

## Proof

We verify the two facts used in the
[game argument](relative-k-game-frechet-alpha-four.md).
Taking all $S_n$ equal gives countable tightness at $p$.

Now let each $S_n$ avoid the intersection of all neighbourhoods of $p$
and have $p$ in its closure. Choose $B_n$ as above. Suppose each
compact set meets only finitely many $S_n$. Put
$$D=\bigcup_n\bigcup_{b\in B_n}\overline{\{b\}}.$$
If $\overline{\{b\}}$ meets a compact $K$, then $b$ lies in the
intersection of all open sets containing $K$. This intersection is
compact, since any finite family of open sets covering $K$ covers
it too. Thus only finitely many of the chosen points contribute to
$D\cap K$, which is therefore closed in $K$.

Compact coherence makes $D$ closed. It contains all the $B_n$ but
misses $p$, a contradiction. Hence a compact set meets infinitely
many $S_n$, as required. $\blacksquare$
