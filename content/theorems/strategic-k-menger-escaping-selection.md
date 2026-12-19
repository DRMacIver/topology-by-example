---
name: Selections escaping compact sets in the strategic $k$-Menger game
kind: general
concerns:
  properties: [strategically-k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.escaping_selection
---
## Statement

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md).
Suppose that for each $n$ there is an open cover of $X$ with no
finite subfamily covering $B_n\subseteq X$. One can choose
$x_n\in B_n$ so that every [compact](../properties/compact.md)
subset of $X$ contains $x_n$ for only finitely many indices $n$.

## Proof

Replace each witnessing cover by the family $\mathcal U_n$ of all
finite unions of its members. This is a $k$-cover, since compact
sets admit finite subcovers and no finite union covers $B_n$.
Even finitely many members of $\mathcal U_n$ together cannot cover
$B_n$.

Fix a winning strategy for the second player. Consider its responses
to $\mathcal U_n$ after all possible histories obtained by playing
an increasing subsequence of $\mathcal U_0,\ldots,\mathcal U_{n-1}$,
including the empty history. These responses together contain only
finitely many members of $\mathcal U_n$. Choose $x_n$ in $B_n$
outside their union.

If a compact $K$ contained infinitely many terms, play the covers
at precisely those indices in increasing order. At every move the
strategy misses the corresponding point of $K$. None of its selected
sets contains $K$, contradicting the winning condition. $\blacksquare$
