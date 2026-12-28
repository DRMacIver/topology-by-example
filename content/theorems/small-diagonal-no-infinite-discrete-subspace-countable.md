---
name: Small diagonals and infinite discrete subspaces
kind: implication
hypotheses: [no-infinite-discrete-subspace, small-diagonal]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_noInfiniteDiscrete
---
## Statement

A space with a [small diagonal](../properties/small-diagonal.md) and
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is countable.

## Proof

Delete a [countable set containing both ends of every nontrivial specialisation](small-diagonal-support.md).
The remaining subspace $Y$ is T₁, since for distinct points $x,y$ of $Y$
some neighbourhood of $y$ in the original space misses $x$. It has no
infinite discrete subspace, so it is
[Noetherian](t1-no-infinite-discrete-subspace-imply-noetherian.md).

If $Y$ were uncountable, the descending chain condition would give a
minimal uncountable closed subset $F$ of $Y$. Every nonempty relatively
open subset of $F$ has countable complement in $F$, by minimality.
But $F$ [inherits a small diagonal](small-diagonal-injections.md), so
[the neighbourhoods of any one of its points force $F$ to be countable](small-diagonal-cocountable-point.md).
Thus $Y$ and hence the whole space are countable. $\blacksquare$
