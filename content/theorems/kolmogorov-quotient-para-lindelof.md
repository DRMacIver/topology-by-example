---
name: Para-Lindelöfness and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: para-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.paraLindelofSpace_iff
---
## Statement

A space is [para-Lindelöf](../properties/para-lindelof.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is para-Lindelöf.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Open covers and their open refinements correspond. The open
neighbourhoods of $x\in X$ are the sets $q^{-1}(N)$ with $N$ an open
neighbourhood of $q(x)$, and $q^{-1}(N)$ meets $q^{-1}(W)$ exactly when
$N$ meets $W$, because $q$ is surjective. So a refinement is locally
countable at $x$ if and only if the corresponding one is locally
countable at $q(x)$. Every point of $K$ has the form $q(x)$, which gives
the equivalence. $\blacksquare$
