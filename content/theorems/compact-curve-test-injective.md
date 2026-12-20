---
name: "Exact compact models of dimension at most one"
kind: general
concerns:
  properties: [first-countable, compact, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, weak-hausdorff]
status: lean
lean: TopologyByExample.CurveTests.injective_model
---
## Statement

Let $A$ be compact first-countable Hausdorff. Suppose $X$ is [weak
Hausdorff](../properties/weak-hausdorff.md) of [dimension at most one](../properties/dim-at-most-one.md),
or $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md). Each continuous map $f:A\to X$ is a
composite $ig$ with $g:A\to Y$ continuous and $i:Y\to X$ continuous
and injective, where $Y$ is compact Hausdorff of dimension at most one.

## Proof

In the first case $f(A)$ is closed and
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md).
It inherits the dimension bound by closed heredity. Indeed extend
the members of a finite open cover to ambient open sets, add the
complement of the closed set, then shrink the resulting cover and
restrict it. Use the map onto the image and its inclusion.

In the second case [identify points with equal images](unique-limits-dispersion-factor.md).
The coincidence relation is closed by first countability and uniqueness
of sequential limits. Its quotient is compact Hausdorff and injects
continuously into $X$. This injection pulls back the countable dispersion
set, giving the dimension bound on the quotient. $\blacksquare$
