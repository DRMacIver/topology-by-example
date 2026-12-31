---
name: One-dimensional factorisation from coherence, fan tightness and countable dispersion
kind: general
concerns:
  properties: [r0, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, k2-space, dim-at-most-one]
status: lean
lean: TopologyByExample.DispersionFan.quotient_factors
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$R_0$](../properties/r0.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose $X$ is [pseudoradial](../properties/pseudoradial.md)
or [compactly generated](../properties/k2-space.md).

Every continuous map from a compact locally connected metrizable space to
$X$ is homotopic to a composite of continuous maps through a Hausdorff space
of [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

It suffices to prove this for the $T_1$ Kolmogorov quotient.
It inherits [coherence](kolmogorov-quotient-coherent.md),
[fan tightness](kolmogorov-quotient-countable-fan-tightness.md),
[a countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md)
and the given alternative of
[pseudoradiality](kolmogorov-quotient-pseudoradial.md) or
[compact generation](kolmogorov-quotient-k2-space.md).
Since $X$ is [homotopy equivalent](kolmogorov-quotient-homotopy-equivalence.md)
to that quotient, the
[factorisation property passes back](compact-test-domination.md).

For $X$ already $T_1$, consider a continuous map $f:M\to X$ from
a compact locally connected metrizable space. Then $M$ is
[locally path connected](pseudometrizable-weakly-locally-compact-locally-connected-implies-locally-path-connected.md),
so $f[M]$ is [Hausdorff](fan-dispersion-hausdorff-images.md).
The inclusion $f[M]\hookrightarrow X$
has singleton or empty fibres, so the compact Hausdorff image has
[dimension at most one](light-map-countable-dispersion-dimension.md).
This gives the required factorisation. $\blacksquare$
