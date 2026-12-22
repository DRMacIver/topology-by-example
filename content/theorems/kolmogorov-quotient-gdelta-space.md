---
name: Gδ spaces and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: gdelta-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.gDeltaSpace_iff
---
## Statement

A space is a [$G_\delta$ space](../properties/gdelta-space.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is a $G_\delta$ space.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Closed sets correspond, and the correspondence preserves countable
intersections of open sets. So every closed set of $X$ is a $G_\delta$
set if and only if every closed set of $K$ is. $\blacksquare$
