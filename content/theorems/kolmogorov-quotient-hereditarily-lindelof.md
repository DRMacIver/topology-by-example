---
name: Hereditary Lindelöfness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: hereditarily-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.hereditarilyLindelofSpace_iff
---
## Statement

A space is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is hereditarily Lindelöf.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

A space is hereditarily Lindelöf if and only if every family of its open
sets has a countable subfamily with the same union. The correspondence
of open sets preserves families, countability and unions, so this
condition holds in $X$ if and only if it holds in $K$. $\blacksquare$
