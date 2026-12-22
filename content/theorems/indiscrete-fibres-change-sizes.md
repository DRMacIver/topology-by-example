---
name: Changing sizes of indiscrete fibres while preserving separation and fixed points
kind: general
concerns: {properties: [artinian, t0, locally-injectively-path-connected, has-isolated-point, has-closed-point, has-cut-point, homeomorphism-fixed-point-property, homogeneous, van-douwen-d-space, collectionwise-hausdorff, pseudonormal, locally-finite, locally-countable]}
status: lean
lean: TopologyByExample.IndiscreteFibres.agreement
---
## Statement

Suppose $Y$ and $Z$ have
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md)
of sizes $m_x$ and $n_x$, respectively, over the same
[T₀](../properties/t0.md) [Artinian](../properties/artinian.md) space $X$.
Assume $m_x=m_y$ exactly when $n_x=n_y$ for every $x,y\in X$.
For each $x$, assume also that the sizes $m_x,n_x$ agree on
whether they equal one, are finite, are countable and are strictly
less than $\mathfrak c$.

Then the two spaces have homeomorphic Kolmogorov quotients. They agree
on local injective path connectedness, existence of isolated, closed
and cut points, the homeomorphism fixed-point property, homogeneity,
the D-space property, collectionwise Hausdorffness, pseudonormality,
local finiteness and local countability.

## Proof

In either space the fibres are the classes of indistinguishable points,
so the Kolmogorov quotient is homeomorphic to $X$. The equality tests
and the singleton tests give the same criteria for
[fixed points](indiscrete-fibres-fixed-points.md) and
[homogeneity](indiscrete-fibres-homogeneity.md).
The singleton tests alone suffice for
[isolated and closed points](indiscrete-fibres-closed-isolated.md),
[cut points](indiscrete-fibres-cut-point.md),
[closed discrete kernels](indiscrete-fibres-closed-kernels.md)
and [collectionwise Hausdorffness](indiscrete-fibres-collectionwise-hausdorff.md).

The remaining criteria involve the comparison with the continuum for
[local injective paths](indiscrete-fibres-local-injective-paths.md),
countability for [pseudonormality](indiscrete-fibres-pseudonormal.md),
and finiteness or countability for the
[local size bounds](indiscrete-fibres-local-sizes.md).
All these tests agree by hypothesis. $\blacksquare$
