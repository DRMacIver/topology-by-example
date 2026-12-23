---
name: Weak Lindelöfness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: weakly-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.weaklyLindelofSpace_iff
---
## Statement

A space is [weakly Lindelöf](../properties/weakly-lindelof.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is weakly Lindelöf.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers and their countable subfamilies correspond. For an open set
$D\subseteq K$, the set $D$ meets every nonempty open subset of $K$ if
and only if $q^{-1}(D)$ meets every nonempty open subset of $X$. So $D$
is dense in $K$ exactly when $q^{-1}(D)$ is dense in $X$. Apply this to
the union of a countable subfamily. $\blacksquare$
