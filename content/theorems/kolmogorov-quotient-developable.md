---
name: Developability and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: developable
status: lean
lean: TopologyByExample.KolmogorovQuotient.developable_iff
---
## Statement

A space is [developable](../properties/developable.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is developable.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers correspond. For a family $\mathcal V$ of open sets of $K$,
the star of $x$ in $q^{-1}(\mathcal V)$ is the inverse image of the star
of $q(x)$ in $\mathcal V$. The open neighbourhoods of $x$ are the inverse
images of the open neighbourhoods of $q(x)$. Hence the stars of $x$ form
a neighbourhood base at $x$ exactly when the stars of $q(x)$ form one at
$q(x)$. Since $q$ is surjective, developments of $K$ correspond to
developments of $X$. $\blacksquare$
