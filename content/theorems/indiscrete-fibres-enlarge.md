---
name: Enlarging an Artinian space above the continuum at bounded weight
kind: general
concerns: {properties: [artinian, weight-at-most-c, cardinality-at-most-c, locally-injectively-path-connected, has-isolated-point, has-closed-point, has-cut-point, homeomorphism-fixed-point-property, homogeneous, van-douwen-d-space, collectionwise-hausdorff, pseudonormal, locally-finite, locally-countable]}
status: lean
lean: TopologyByExample.IndiscreteFibres.enlarge
---
## Statement

Suppose $Y$ is [Artinian](../properties/artinian.md),
has [weight at most the continuum](../properties/weight-at-most-c.md)
and has size strictly greater than $\mathfrak c$.
For each cardinal $\kappa>|Y|$ there is an Artinian space of size $\kappa$
and weight at most the continuum with the same Kolmogorov quotient
up to homeomorphism. It agrees with $Y$ on local injective path
connectedness, existence of isolated, closed and cut points, the
homeomorphism fixed-point property, homogeneity, the D-space property,
collectionwise Hausdorffness, pseudonormality, local finiteness and
local countability.

## Proof

Take $X$ to be the Kolmogorov quotient of $Y$. The quotient projection
presents $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md).
The base $X$ is [Artinian](artinian-indiscrete-fibres.md), hence
[Alexandrov](artinian-implies-alexandrov.md).
The [bound on the weight](indiscrete-fibres-bases.md) gives
$|X|\leq\mathfrak c$, so some fibre must have
[size greater than the continuum](indiscrete-fibres-cardinality.md).

Choose such a fibre size $\mu$. Replace every fibre of size $\mu$
by one of size $\kappa$, leaving all other sizes unchanged. The
new space has size $\kappa$, since it has at most $\mathfrak c$ fibres,
each of size at most $\kappa$, and some have size $\kappa$.
It is Artinian and its weight is still at most $\mathfrak c$.

The new size is larger than every old size. Thus two fibres now have
the same size exactly when they did before. Every changed fibre was
already larger than the continuum. The
[criteria for changing fibre sizes](indiscrete-fibres-change-sizes.md)
give all the remaining conclusions. $\blacksquare$
