---
name: The k-Lindelöf property and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: k-lindelof
status: lean
lean: TopologyByExample.KolmogorovQuotient.kLindelof_iff
---
## Statement

A space is [k-Lindelöf](../properties/k-lindelof.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is k-Lindelöf.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

A set $C\subseteq X$ is compact if and only if $q(C)$ is compact, and a
set $D\subseteq K$ is compact if and only if $q^{-1}(D)$ is. Moreover
$C\subseteq q^{-1}(W)$ means $q(C)\subseteq W$.
Also $q^{-1}(W)=X$ only if $W=K$. Consequently the correspondence
$W\mapsto q^{-1}(W)$ carries the $k$-covers of $K$ exactly onto the
$k$-covers of $X$. Countable subfamilies correspond, so one space has the
property if and only if the other does. $\blacksquare$
