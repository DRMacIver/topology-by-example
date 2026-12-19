---
name: Semilocal simple connectivity from Euler characteristic zero for compactly generated coherent R₀ spaces of dimension at most one
kind: implication
hypotheses: [r0, coherent, k2-space, dim-at-most-one, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.coherent_semiSimple_of_euler
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[coherent](../properties/coherent.md) [$R_0$](../properties/r0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
with [Euler characteristic zero](../properties/euler-characteristic-zero.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

By the [quotient argument](r0-coherent-k2-dimension-one-aspherical.md),
the Kolmogorov quotient $Y$ is weak Hausdorff and has dimension at most
one. The projection is a homotopy equivalence.

The Euler characteristic hypothesis includes finite dimensionality of
$H_1(X;\mathbb Q)$. By homotopy invariance $H_1(Y;\mathbb Q)$ is also
finite-dimensional. Hence
[$Y$ is semilocally simply connected](weak-hausdorff-first-homology-semilocal.md).
Pull back a neighbourhood witnessing this at the image of a given
point. A loop in this preimage based at the given point maps to a
null-homotopic loop in $Y$ and is itself null-homotopic in $X$ by
injectivity on fundamental groups. $\blacksquare$
