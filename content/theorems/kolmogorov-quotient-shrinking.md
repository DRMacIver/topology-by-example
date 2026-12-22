---
name: The shrinking property and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: shrinking
status: lean
lean: TopologyByExample.KolmogorovQuotient.shrinkingSpace_iff
---
## Statement

A space is [shrinking](../properties/shrinking.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is shrinking.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

The map $q$ is continuous and open, so
$\overline{q^{-1}(W)}=q^{-1}(\overline W)$ for every $W\subseteq K$.
Thus, for an open set $W$ and an open set $U$ of $K$, we have
$\overline W\subseteq U$ if and only if
$\overline{q^{-1}(W)}\subseteq q^{-1}(U)$. Open covers correspond, and a
family of open sets indexed by a cover is a shrinking of it on one side
exactly when the corresponding family is a shrinking on the other. $\blacksquare$
