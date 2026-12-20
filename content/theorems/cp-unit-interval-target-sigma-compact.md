---
name: σ-compactness of the interval-valued pointwise function space
kind: general
concerns:
  properties: [completely-regular, t1, sigma-compact, discrete]
  operators: [pointwise-function-space]
  spaces: [unit-interval]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sigmaCompact_unitInterval_iff
---
## Statement

For a [completely regular](../properties/completely-regular.md)
[$T_1$](../properties/t1.md) space $X$, the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,[0,1])$ is [σ-compact](../properties/sigma-compact.md)
if and only if $X$ is [discrete](../properties/discrete.md).

## Proof

The [unit interval](../spaces/unit-interval/index.md) is Hausdorff,
and its identity map is a nonconstant path. Thus σ-compactness of
$C_p(X,[0,1])$ [forces $X$ to be discrete](pointwise-function-space-sigma-compact-domain-discrete.md).

Conversely, for discrete $X$ the function space is the
[compact product](pointwise-function-space-compact-discrete.md)
$[0,1]^X$, since [the interval is compact](../spaces/unit-interval/compact.md).
In particular it is σ-compact. $\blacksquare$
