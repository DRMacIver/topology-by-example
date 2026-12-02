---
name: Bing’s sigma-discrete basis criterion
kind: general
status: lean
lean: TopologyByExample.metrizableSpace_iff_sigmaDiscreteBase
references:
  - {source: bing-1951-metrization, locator: "Theorem 3, pp. 178–179"}
---
## Statement

A regular T₀ space is metrizable if and only if it has a sigma-discrete
basis: a basis which is a countable union of families discrete in the
whole space.

## Proof

*From a sigma-discrete basis to a metric.* Every discrete family is locally
finite. The [Nagata–Smirnov theorem](regular-t0-sigma-locally-finite-base-implies-metrizable.md)
therefore applies.

*From a metric to a sigma-discrete basis.* Balls of radii $1/(n+1)$ form
a development: every point-star in the $n$th cover lies in the ball of
radius $2/(n+1)$ about its centre. Metrizable spaces are paracompact and
Hausdorff, hence fully T₄ and
[collectionwise normal](fully-t4-implies-collectionwise-normal.md).
The [development criterion](collectionwise-normal-development-sigma-discrete-base.md)
now gives a sigma-discrete basis.
$\blacksquare$
