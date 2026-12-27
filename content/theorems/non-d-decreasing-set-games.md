---
name: 'A winning rule for SET on a non-D space'
kind: general
status: lean
lean: TopologyByExample.DecreasingSetGames.uncovered
concerns:
  properties: [t1, van-douwen-d-space]
references:
  - source: gruenhage-szeptycki-2011-game
    locator: 'p. 561 and Theorem 2'
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space that is not a
[D-space](../properties/van-douwen-d-space.md).
In the first move of each of two games, SET gives a nonempty
$D_0\subseteq X$ and an open neighbourhood $V_x$ of each $x\in D_0$.
POINT chooses $x_0\in D_0$. At step $n+1$, SET offers a nonempty
$D_{n+1}\subseteq D_n$ and POINT chooses $x_{n+1}\in D_{n+1}$.

Put $D=\bigcap_n D_n$. In $G'$ POINT must cover $D$ by the sets
$V_{x_n}$, and in $G$ POINT must cover $\bigcup_{y\in D}V_y$ by
these sets. SET wins if the required covering fails.

In both games SET can win by starting with $X$ and offering
the uncovered part at every subsequent step.

## Proof

Choose an assignment $V$ with no closed discrete kernel. Offer
$D_n=X\setminus\bigcup_{i<n}V_{x_i}$. This set is always nonempty
since every finite set is closed and discrete.

If the chosen neighbourhoods covered $X$, each point would have
a neighbourhood meeting the range of the play only finitely often.
Indeed $V_{x_n}$ excludes every $x_i$ for $i>n$. The range would
then be closed discrete, since a finite set of unwanted points can
be removed from an open neighbourhood. This contradicts the choice
of $V$. Any point left uncovered belongs to $D$ and also to its
own assigned neighbourhood, so POINT loses both games. $\blacksquare$
