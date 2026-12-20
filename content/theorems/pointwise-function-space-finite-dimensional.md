---
name: Finite covering dimension forces a finite domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~arg1.t1, ~arg2.t2, ~result.finite-dimensional, arg1.finite, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.finite_or_totallyPathDisconnected_of_finiteDimensional
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md) and
[$T_1$](../properties/t1.md), and let $Y$ be [Hausdorff](../properties/t2.md)
with a [nonconstant path](../properties/totally-path-disconnected.md).
If $C_p(X,Y)$ is [finite-dimensional](../properties/finite-dimensional.md),
then $X$ is [finite](../properties/finite.md).

## Proof

If $X$ were infinite, $C_p(X,Y)$ would contain a
[closed Hilbert cube](pointwise-function-space-closed-hilbert-cube.md).
Finite covering dimension [passes to closed subspaces](closed-subspace-finite-dimensional.md).
Since the cube is normal, finite covering dimension there would imply
[weak infinite dimensionality](normal-finite-dimensional-implies-weakly-infinite-dimensional.md),
[which fails for the cube](../spaces/hilbert-cube/weakly-infinite-dimensional.md).
$\blacksquare$
