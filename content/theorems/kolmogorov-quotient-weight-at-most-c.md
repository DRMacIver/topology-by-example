---
name: Weight at most continuum and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: weight-at-most-c
status: lean
lean: TopologyByExample.KolmogorovQuotient.weightAtMostContinuum_iff
---
## Statement

A space [has weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has weight at most $\mathfrak c$.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

The correspondence of open sets preserves unions, so it carries each
base of $K$ to a base of $X$ of the same cardinality, and conversely. $\blacksquare$
