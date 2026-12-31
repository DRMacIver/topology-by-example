---
name: 'A space is strongly Choquet if each nonempty closed set has a nonempty relatively open part in a strongly Choquet subspace'
kind: general
concerns:
  properties: [strongly-choquet]
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.glue
---
## Statement

Suppose that for each nonempty closed subset $A$ of a space $X$ there
are an open set $W$ and a subset $S$ of $X$, which is
[strongly Choquet](../properties/strongly-choquet.md) as a subspace,
with
$$
\varnothing\ne A\cap W\subseteq S.
$$
Then $X$ is strongly Choquet.

## Proof

The sets $S$ need not be open or closed, and no separation axiom is
used. We play the strong Choquet game with arbitrary neighbourhoods of
the marked points, which is
[equivalent](../properties/strongly-choquet.md) to the game with open sets.

By the [rank description of relatively open pieces](relative-piece-rank.md)
there is an ordinal rank $r$ on $X$ such that for each $x$
we may fix a neighbourhood $W_x$ and a strongly Choquet
subspace $S_x$ satisfying
$$
y\in W_x,\quad r(y)\geq r(x)\quad\Longrightarrow\quad y\in S_x.
$$
In particular $x\in S_x$. Fix a winning strategy on each
$S_x$.

At each turn $i$, on receiving a mark $x_i$ in a neighbourhood
$U_i$, start a new game on $S_{x_i}$. Continue that game as
long as the marks stay in $S_{x_i}$. Feed it the marks and
the traces of their neighbourhoods, starting with turn $i$.
At turn $n$, lift each current reply to a neighbourhood
of $x_n$ in $X$ whose trace on the relevant subspace lies inside that
reply. Such lifts exist by the definition of the subspace
topology. Intersect these finitely many neighbourhoods with
$W_{x_n}$ and $U_n$ to give the reply in $X$. This ensures
that the next move in each continuing game is legal.

Choose a turn $i$ at which the rank of the mark is least
among all the marks of the play. Every later mark belongs
to $W_{x_i}$ by nesting, and has rank at least $r(x_i)$.
Thus the game started at $i$ continues forever. Its winning
strategy gives a point of every $U_n$ for $n\geq i$, which
also belongs to the earlier $U_n$ by nesting. $\blacksquare$
