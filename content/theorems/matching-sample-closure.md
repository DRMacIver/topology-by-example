---
name: A countable sample with a matching of size continuum in its closure
kind: general
concerns:
  properties: [second-countable, completely-metrizable]
status: lean
lean: TopologyByExample.DeletedSquare.matching_sample
---
## Statement

Let $Z$ be [second countable](../properties/second-countable.md)
and [completely metrizable](../properties/completely-metrizable.md).
A matching in $Z$ is a subset of $Z^2$ off the diagonal with both
coordinate projections injective. Every uncountable matching contains
a countable subset whose closure in $Z^2$ contains a matching of
size continuum.

## Proof

Use the maximum product metric from a compatible complete metric on
$Z$. From the matching remove all points in basic open sets meeting
it only countably, using a fixed countable base. This removes only
countably many points. Write $T$ for the remainder. Each nonempty
relatively open subset of $K=\overline T$ meets $T$ uncountably.
Indeed a basic neighbourhood of a point of $T$ has uncountable
intersection with the original matching, hence with $T$.

Start with a nonempty relatively open ball in $K$ whose relative
closure misses the diagonal. Choose two points of $T$ in it.
Since they differ in both coordinates, take relatively open balls
about them with closures inside the parent and with the two closures
having disjoint projections in each coordinate. Repeat in both balls
at each step, keeping diameters at level $n$ below $2^{-n}$.

Each infinite binary branch determines a unique point by completeness.
At the first split of two branches the disjoint projections guarantee
different limits in both coordinates. Thus $K$ contains a matching
of size continuum. A countable dense subset of $T$ has closure $K$,
as required. $\blacksquare$
