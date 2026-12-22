---
name: σ-relative compactness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-relatively-compact
status: lean
lean: TopologyByExample.KolmogorovQuotient.sigmaRelative_iff
---
## Statement

A space is [σ-relatively compact](../properties/sigma-relatively-compact.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is σ-relatively compact.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers correspond. Call a set relatively compact when every open
cover of the whole space has a finite subfamily covering it. If
$A\subseteq X$ has this property and $\mathcal U$ is an open cover of
$K$, finitely many members of $q^{-1}(\mathcal U)$ cover $A$, and the
corresponding members of $\mathcal U$ cover $q(A)$. Similarly, if
$B\subseteq K$ has it then so does $q^{-1}(B)$. Hence countably many
such sets $A_n$ covering $X$ give the sets $q(A_n)$ covering $K$, and
countably many such sets $B_n$ covering $K$ give $q^{-1}(B_n)$ covering
$X$. $\blacksquare$
