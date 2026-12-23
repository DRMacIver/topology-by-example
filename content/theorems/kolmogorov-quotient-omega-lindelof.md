---
name: The ω-Lindelöf property and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: omega-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.omegaLindelof_iff
---
## Statement

A space is [ω-Lindelöf](../properties/omega-lindelof.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is ω-Lindelöf.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

The finite subsets of $K$ are the images of the finite subsets of $X$,
and $F\subseteq q^{-1}(W)$ means $q(F)\subseteq W$.
Also $q^{-1}(W)=X$ only if $W=K$. Consequently the correspondence
$W\mapsto q^{-1}(W)$ carries the $\omega$-covers of $K$ exactly onto the
$\omega$-covers of $X$. Countable subfamilies correspond, so one space has the
property if and only if the other does. $\blacksquare$
