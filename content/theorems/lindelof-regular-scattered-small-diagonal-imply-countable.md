---
name: Condensation points in scattered spaces with a small diagonal
kind: implication
hypotheses: [lindelof, regular, scattered, small-diagonal]
conclusion: countable
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_scattered
---
## Statement

Every [regular](../properties/regular.md)
[Lindelöf](../properties/lindelof.md)
[scattered](../properties/scattered.md) space with a
[small diagonal](../properties/small-diagonal.md) is
[countable](../properties/countable.md).

## Proof

Let $K$ be the points that have no countable neighbourhood. Every
closed set disjoint from $K$ is countable, since it is Lindelöf and
is covered by countable open sets.

If $K$ is nonempty, scatteredness gives $x\in K$ isolated in $K$.
By regularity take a closed neighbourhood $F$ of $x$ meeting $K$ only
in $x$. For every open neighbourhood $U$ of $x$, the set $F\setminus U$
is closed and disjoint from $K$, hence countable. Thus the points of
$F$, each taken once, converge to $x$ along the cocountable filter.
The [convergence criterion](small-diagonal-cocountable-limits.md)
makes $F$ countable, contradicting $x\in K$.

So $K$ is empty, and applying the first observation to the whole space
gives countability. $\blacksquare$
