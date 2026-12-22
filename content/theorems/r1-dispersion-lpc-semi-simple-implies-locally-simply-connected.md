---
name: Local simple connectivity in preregular spaces with a countable dispersion set
kind: implication
hypotheses: [r1, has-countable-dispersion-set, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalSimpleNonNormal.of_r1_dispersion
---
## Statement

Every [$R_1$](../properties/r1.md),
[locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md) is
[locally simply connected](../properties/locally-simply-connected.md).

## Proof

Let $Q$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of
$X$. Since $X$ is $R_1$, $Q$ is Hausdorff and in particular has unique
sequential limits. It also inherits a countable dispersion set, local path
connectedness, and semilocal simple connectivity.

By the
[unique sequential limits and countable dispersion theorem](unique-sequential-limits-dispersion-lpc-semi-simple-implies-locally-simply-connected.md),
$Q$ is locally simply connected. Pulling back a basis of open simply connected
neighbourhoods along the quotient map yields a basis of open neighbourhoods in
$X$, each homotopy equivalent to its image in $Q$ and therefore simply
connected. $\blacksquare$
