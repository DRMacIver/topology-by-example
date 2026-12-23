---
name: Collectionwise normality and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: collectionwise-normal
status: lean
lean: TopologyByExample.KolmogorovQuotient.collectionwiseNormalSpace_iff
---
## Statement

A space is [collectionwise normal](../properties/collectionwise-normal.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is collectionwise normal.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Since $q$ is surjective, $q^{-1}(N)$ meets $q^{-1}(F)$ exactly when $N$
meets $F$, and the open neighbourhoods of $x$ are the inverse images of
the open neighbourhoods of $q(x)$. Hence discrete families of closed
sets in $K$ correspond to discrete families of closed sets in $X$.
Pairwise disjoint open expansions correspond as well, which proves the
equivalence. $\blacksquare$
