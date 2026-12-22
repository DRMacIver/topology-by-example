---
name: Submetacompactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: submetacompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.submetacompactSpace_iff
---
## Statement

A space is [submetacompact](../properties/submetacompact.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is submetacompact.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers, and sequences of open covers refining them, correspond.
The members of $q^{-1}$ of a cover $\mathcal V_n$ which contain $x$
correspond to the members of $\mathcal V_n$ which contain $q(x)$, so
one of these collections is finite if and only if the other is. Since
$q$ is surjective, the defining condition holds in $X$ if and only if it
holds in $K$. $\blacksquare$
