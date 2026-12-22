---
name: Noetherianity and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.KolmogorovQuotient.noetherianSpace_iff
---
## Statement

A space is [Noetherian](../properties/noetherian.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is Noetherian.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

The correspondence of open sets preserves strict inclusion. So $X$ has a
strictly increasing sequence of open sets if and only if $K$ has one. $\blacksquare$
