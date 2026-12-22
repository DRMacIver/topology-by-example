---
name: Meta-Lindelöfness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: meta-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.metaLindelofSpace_iff
---
## Statement

A space is [meta-Lindelöf](../properties/meta-lindelof.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is meta-Lindelöf.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Under the correspondence, open covers of $K$ become open covers of $X$,
and one cover refines another on one side exactly when the
corresponding covers do on the other. A point $x$ lies in $q^{-1}(W)$
precisely when $q(x)$ lies in $W$, so the members of a cover of $X$
through $x$ correspond to the members through $q(x)$. Since $q$ is
surjective, one refinement is point-countable if and only if the
corresponding one is. Hence every open cover has a point-countable open
refinement in $X$ if and only if this holds in $K$. $\blacksquare$
