---
name: The Kolmogorov quotient preserves and reflects K-analyticity
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: k-analytic
status: lean
lean: TopologyByExample.CompactlyAnalytic.quotient_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a
space $X$ is [K-analytic](../properties/k-analytic.md) if and only
if $X$ is.

## Proof

If $X$ is K-analytic, the images of the compact sets in a resolution
of $X$ give one of the quotient, since the quotient map is a continuous
surjection. Conversely every open set in $X$ is a union of classes of
indistinguishable points, so it is the inverse image of an open set of the
quotient. Thus a [compact resolution lifts](k-analytic-inducing-surjection.md)
to $X$. $\blacksquare$
