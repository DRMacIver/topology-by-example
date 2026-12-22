---
name: Countable networks and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: countable-network
status: lean
lean: TopologyByExample.KolmogorovQuotient.countableNetwork_iff
---
## Statement

A space [has a countable network](../properties/countable-network.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has a countable network.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

If $\mathcal N$ is a countable network for $X$, then the sets
$s^{-1}(N)$ form one for $K$: given $a\in W$ with $W$ open, choose
$N\in\mathcal N$ with $s(a)\in N\subseteq q^{-1}(W)$; then
$a\in s^{-1}(N)\subseteq W$. If $\mathcal M$ is a countable network for
$K$, then the sets $q^{-1}(M)$ form one for $X$: every open set of $X$
is $q^{-1}(W)$, and $q(x)\in M\subseteq W$ gives
$x\in q^{-1}(M)\subseteq q^{-1}(W)$. $\blacksquare$
