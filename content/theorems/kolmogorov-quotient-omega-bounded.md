---
name: ω-boundedness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: omega-bounded
status: lean
lean: TopologyByExample.KolmogorovQuotient.omegaBounded_iff
---
## Statement

A space is [ω-bounded](../properties/omega-bounded.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is ω-bounded.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

The countable subsets of $K$ are the images $q(A)$ of the countable sets
$A\subseteq X$. Since $q$ is continuous and open,
$q^{-1}(\overline{q(A)})$ is the closure of $q^{-1}(q(A))$. The set
$q^{-1}(q(A))$ lies between $A$ and $\overline A$, because closed sets
are unions of fibres. So $q^{-1}(\overline{q(A)})=\overline A$. Finally,
a set $C\subseteq K$ is compact if and only if $q^{-1}(C)$ is compact,
since open covers correspond. Hence $\overline A$ is compact exactly
when $\overline{q(A)}$ is. $\blacksquare$
