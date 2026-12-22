---
name: σ-locally finite networks and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-locally-finite-network
status: lean
lean: TopologyByExample.KolmogorovQuotient.sigmaLocallyFiniteNetwork_iff
---
## Statement

A space [has a σ-locally finite network](../properties/sigma-locally-finite-network.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has a σ-locally finite network.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

If $\mathcal N$ is a network for $X$, then the sets $s^{-1}(N)$ form a
network for $K$: if $a\in W$ with $W$ open, then
$s(a)\in N\subseteq q^{-1}(W)$ for some $N$, so
$a\in s^{-1}(N)\subseteq W$. If $\mathcal M$ is a network for $K$, the
sets $q^{-1}(M)$ form one for $X$, since every open set of $X$ has the
form $q^{-1}(W)$. The preimage of a locally finite family under a
continuous map is locally finite. So both constructions send a
decomposition into countably many locally finite families to another
such decomposition. $\blacksquare$
