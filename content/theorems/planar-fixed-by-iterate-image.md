---
name: 'A locally connected iterate image forces a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_locally_connected_iterate
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous. If $f^n(K)$ is
[locally connected](../properties/locally-connected.md) for some
integer $n\ge0$, then $f$ has a fixed point.

## Proof

The image $S=f^n(K)$ is a nonempty subcontinuum, and
$f(S)=f^n(f(K))\subseteq f^n(K)=S$. Apply the
[invariant subcontinuum criterion](planar-fixed-by-locally-connected-invariant.md).
$\blacksquare$
