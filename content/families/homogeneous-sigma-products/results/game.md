---
name: 'The neighbourhood game'
status: lean
lean: TopologyByExample.HomogeneousSigma.game_iff
order: 13
---
## Statement

The space $S(X,I)$ is a [$W$-space](../../../properties/w-space.md)
if and only if $X$ is a $W$-space.

## Proof

*From the factor.* Fix a target $x$ and choose a winning strategy
at $x(j)$ for each $j\in A$. For every possible reply $y$,
list the coordinates where $y$ differs from $x$ in a sequence.
This is possible since the two supports have countable union.
Allow extra entries, even when the tuples agree.

After $N$ replies, start separate coordinate games at all indices
in the first $N$ places of the lists of these $N$ replies. Continue
every game started earlier. A game started now uses only the
coordinate replies from now on. At any round there are only finitely
many games, so intersecting the inverse images of their proposed
neighbourhoods gives a neighbourhood of $x$.

Each coordinate that ever differs from the target occurs in a list
and eventually has its own game. Its tail converges to the target
entry. All other coordinates stay constant. This gives convergence
of the replies in the product.

*To the factor.* Play on a [coordinate line](lines.md), restricting
the proposed neighbourhoods to it. Replies along the line converge
in the subspace whenever they converge to its target in $S(X,I)$. $\blacksquare$
