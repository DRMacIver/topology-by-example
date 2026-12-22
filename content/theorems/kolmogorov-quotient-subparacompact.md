---
name: Subparacompactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: subparacompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.subparacompactSpace_iff
---
## Statement

A space is [subparacompact](../properties/subparacompact.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is subparacompact.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers, and sequences of open covers refining them, correspond.
The members of $q^{-1}$ of a cover $\mathcal V_n$ which contain $x$
correspond to the members of $\mathcal V_n$ which contain $q(x)$. So
$x$ lies in exactly one member of the $n$-th cover on one side if and
only if $q(x)$ does on the other. Since $q$ is surjective, the defining
condition holds in $X$ if and only if it holds in $K$. $\blacksquare$
