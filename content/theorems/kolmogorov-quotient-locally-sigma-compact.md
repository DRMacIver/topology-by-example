---
name: Local σ-compactness of a Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: locally-sigma-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.locallySigmaCompactSpace_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$
is [locally σ-compact](../properties/locally-sigma-compact.md) if
and only if $X$ is.

## Proof

Every open set of $X$ is the inverse image of its open image in
the quotient. Thus [σ-compact neighbourhoods pass both ways](clopens-and-sigma-compact-neighbourhoods-under-inducing-surjections.md)
along the quotient map. $\blacksquare$
