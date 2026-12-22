---
name: Groupable ω-subcovers and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: omega-choose-groupable
status: lean
lean: TopologyByExample.KolmogorovQuotient.omegaChooseGroupable_iff
---
## Statement

A space has the [groupable ω-subcover property](../properties/omega-choose-groupable.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has that property.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

The finite subsets of $K$ are the images of the finite subsets of $X$,
and $F\subseteq q^{-1}(W)$ means $q(F)\subseteq W$; also
$q^{-1}(W)=X$ only if $W=K$. Hence the $\omega$-covers of $K$ correspond
to those of $X$. Distinct open sets have distinct inverse images, so a
partition of a cover into finite nonempty blocks corresponds to such a
partition of the corresponding cover, and the condition that all but
finitely many blocks contain a member including a given finite set is
preserved in both directions. Therefore every $\omega$-cover contains a
groupable one in $X$ if and only if this holds in $K$. $\blacksquare$
