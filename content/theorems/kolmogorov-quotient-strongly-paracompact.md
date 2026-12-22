---
name: Strong paracompactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-paracompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.stronglyParacompactSpace_iff
---
## Statement

A space is [strongly paracompact](../properties/strongly-paracompact.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is strongly paracompact.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers and their open refinements correspond. As $q$ is
surjective, $q^{-1}(V)$ meets $q^{-1}(W)$ exactly when $V$ meets $W$.
Hence each member of a refinement meets only finitely many members if
and only if the same is true of the corresponding refinement. $\blacksquare$
