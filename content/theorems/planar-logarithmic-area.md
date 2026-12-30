---
name: 'A logarithmic neighbourhood area obstruction for Lipschitz maps'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.positive_liminf
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement.
If some Lipschitz map $f:K\to K$ is fixed-point-free, then
$$
 \liminf_{\delta\downarrow0}
 \frac{|U_\delta\setminus K|}{\delta\log(1/\delta)}>0,
 \qquad U_\delta=\{z:\operatorname{dist}(z,K)<\delta\}.
$$
Here $|S|$ denotes planar area and the lower limit may be infinite.

## Proof

Let $L$ be a Lipschitz constant and $q=\max(2,4L)$. For $\delta>0$
the sequence $r_i=q^i\delta$ is
[controlled](planar-area-per-scale.md), since
$|x-y|<4r_i$ gives $|f(x)-f(y)|\le4Lr_i\le r_{i+1}$.

Take $c,R$ from the [area bound per scale](planar-area-per-scale.md).
Let $n$ be the first index with $q^n\delta>R$. Then
$$
 n\log q>\log(R/\delta)\ge\tfrac12\log(1/\delta)
$$
for $\delta\le R^2$. For all sufficiently small $\delta>0$ this
gives
$$
 |U_\delta\setminus K|\ge c\delta n
 \ge\frac{c}{2\log q}\,\delta\log(1/\delta).
$$
The constant is positive and independent of $\delta$.
$\blacksquare$
