---
name: Weak infinite dimensionality forces a finite domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg1.t1, ~arg2.t2, ~result.weakly-infinite-dimensional, arg1.finite, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.finite_or_totallyPathDisconnected_of_weaklyInfinite
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md) and
[$T_1$](../properties/t1.md), and let $Y$ be [Hausdorff](../properties/t2.md)
with a [nonconstant path](../properties/totally-path-disconnected.md).
If $C_p(X,Y)$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md),
then $X$ is [finite](../properties/finite.md).

## Proof

If $X$ were infinite, $C_p(X,Y)$ would contain a
[closed Hilbert cube](pointwise-function-space-closed-hilbert-cube.md).
Weak infinite dimensionality [passes to closed subspaces](closed-subspace-weakly-infinite-dimensional.md),
but [fails for the Hilbert cube](../spaces/hilbert-cube/weakly-infinite-dimensional.md).
$\blacksquare$
