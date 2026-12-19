---
name: A continuum bound for countable-dimensional Fréchet–Urysohn spaces of countable spread
kind: general
concerns:
  properties: [countable-dimensional, countable-spread, frechet-urysohn, cardinality-at-most-c]
status: lean
lean: TopologyByExample.SpreadDimension.of_frechet
---
## Statement

Let $X$ be a [countable-dimensional](../properties/countable-dimensional.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[countable spread](../properties/countable-spread.md).
If every class of topologically indistinguishable points is countable,
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

As in the [hereditarily Lindelöf case](countable-dimensional-hereditarily-lindelof-small-classes.md),
choose one representative of each class in each zero-dimensional piece.
The representatives in a piece form a Hausdorff subspace $Y$.

Countable spread passes to $Y$, so $Y$ has a
[dense subset of size at most the continuum](r1-countable-spread-implies-density-at-most-c.md).
The Fréchet–Urysohn property also passes to $Y$, since a sequence in $Y$
converging in $X$ to a point of $Y$ converges there in the subspace.
Thus every point of $Y$ is a limit of a sequence in the dense subset.
There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ such sequences,
and each has at most one limit. Counting the points in each class
and then taking the countable union preserves this bound. $\blacksquare$
