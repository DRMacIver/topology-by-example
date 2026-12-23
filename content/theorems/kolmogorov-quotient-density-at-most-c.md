---
name: Density at most continuum and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: density-at-most-c
status: lean
lean: TopologyByExample.KolmogorovQuotient.densityAtMostContinuum_iff
---
## Statement

A space [has density at most $\mathfrak c$](../properties/density-at-most-c.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has density at most $\mathfrak c$.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

If $D$ is dense in $X$, then $q(D)$ is dense in $K$ and no larger than
$D$. If $E$ is dense in $K$, then every nonempty open set
$q^{-1}(W)$ of $X$ contains $s(a)$ for some $a\in E\cap W$, so $s(E)$ is
a dense subset of $X$ of the same cardinality as $E$. Hence $X$ and $K$
have the same density. $\blacksquare$
