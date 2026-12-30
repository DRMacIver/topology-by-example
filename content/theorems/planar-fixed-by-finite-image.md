---
name: 'A finite-length image forces a fixed point on a plane continuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_finite_image
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. If
$f:K\to K$ is continuous and $f(K)$ has finite one-dimensional
Hausdorff measure, then $f$ has a fixed point.

## Proof

The image $S=f(K)$ is a nonempty subcontinuum with $f(S)\subseteq S$.
Write $\ell$ for its length, $U_\delta(S)$ for its open
$\delta$-neighbourhood and $|B|$ for planar area. The
[covering estimate for a connected set](planar-approximation-area.md)
gives, for $0<\delta\le1$,
$$
 |U_\delta(S)\setminus S|\le |U_{2\delta}(S)|
 \le16\pi\delta\max\{\delta,\ell\}
 \le16\pi\max\{1,\ell\}\delta.
$$
Apply the [linear area criterion on invariant sets](planar-fixed-by-linear-invariant.md).
$\blacksquare$
