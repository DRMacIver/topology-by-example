---
name: "Extending a base across a finite remainder"
kind: general
concerns: {properties: [point-countable-base, sigma-disjoint-base, sigma-point-finite-base, point-finite-base, second-countable, first-countable, alexandrov, finitely-many-open-sets]}
status: lean
lean: TopologyByExample.BasisMultiplicity.extension
---
## Statement

Let $X$ be an open subspace of $Y$ with $Y\setminus X$ finite.
The following conditions on $Y$ pass to $X$.

* A [point-countable](../properties/point-countable-base.md),
  [σ-disjoint](../properties/sigma-disjoint-base.md) or
  [σ-point-finite](../properties/sigma-point-finite-base.md) base, and
  [second countability](../properties/second-countable.md).
* A [point-finite base](../properties/point-finite-base.md).
* [Finitely many open sets](../properties/finitely-many-open-sets.md).

Conversely, the first group of conditions passes from $X$ to $Y$ when
$Y$ is [first countable](../properties/first-countable.md). A point-finite
base extends when $Y$ is [Alexandrov](../properties/alexandrov.md).
Finiteness of the topology passes to $Y$ without further hypotheses.

## Proof

Intersect a base of $Y$ with $X$, preserving pointwise bounds and
disjointness in each family. In the other direction a base for $X$
consists of open sets of $Y$. Under first countability, extend it by
a countable local base at each missing point. For the two conditions
involving countable unions, each added set can have its own layer.
For a point-finite base, adding the least open neighbourhood of each
missing point suffices when $Y$ is Alexandrov.

The trace map from open sets of $Y$ to those of $X$ is onto.
An open set of $Y$ is determined by its trace and the subset it
contains of the finite remainder. $\blacksquare$
