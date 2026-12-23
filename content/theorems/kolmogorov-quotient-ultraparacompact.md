---
name: Ultraparacompactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: ultraparacompact
status: lean
lean: TopologyByExample.KolmogorovQuotient.ultraparacompactSpace_iff
---
## Statement

A space is [ultraparacompact](../properties/ultraparacompact.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is ultraparacompact.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers and their open refinements correspond, and so do pairwise
disjoint families of open sets. Therefore every open cover of $X$ has a
pairwise disjoint open refinement if and only if every open cover of $K$
has one. $\blacksquare$
