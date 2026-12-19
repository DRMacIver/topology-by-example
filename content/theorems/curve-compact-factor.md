---
name: "Factoring compact Hausdorff maps through dimension at most one"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, compact, first-countable, t2]}
status: lean
lean: TopologyByExample.CurveRank.Test.factor
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Let $A$ be compact, Hausdorff and [first countable](../properties/first-countable.md).
Every continuous map $f:A\to X$ factors as
$$
A\xrightarrow{g}K\xrightarrow{i}X,
$$
where $K$ is compact Hausdorff of dimension at most one, both maps
are continuous and $i$ is injective.

## Proof

In the weak Hausdorff case take $K=f(A)$. It is compact,
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md) and closed in $X$.
The dimension bound passes to a closed subspace. Indeed, extend a finite
open cover to open sets in $X$ and add $X\setminus K$. Restricting an
open shrinking of multiplicity at most two back to $K$ gives the desired
shrinking.

In the other case identify points of $A$ with the same image and use
the [factorisation by this quotient](unique-limits-dispersion-factor.md). $\blacksquare$
