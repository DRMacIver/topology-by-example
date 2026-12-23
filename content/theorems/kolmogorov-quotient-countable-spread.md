---
name: Countable spread and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-spread
status: lean
lean: TopologyByExample.KolmogorovQuotient.countableSpread_iff
---
## Statement

A space [has countable spread](../properties/countable-spread.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has countable spread.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Let $D\subseteq X$ be discrete. Two points of $D$ are topologically
distinguishable, so $q$ is injective on $D$. It also induces the
topology of $D$, so $D$ is homeomorphic to $q(D)$. On the other hand,
if $E\subseteq K$ is discrete, then $s(E)$ is homeomorphic to $E$,
because $s$ is an embedding. Thus the discrete subspaces of the two
spaces have the same cardinalities. $\blacksquare$
