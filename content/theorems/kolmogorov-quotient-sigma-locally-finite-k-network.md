---
name: σ-locally finite k-networks and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.KolmogorovQuotient.sigmaLocallyFiniteKNetwork_iff
---
## Statement

A space [has a σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has a σ-locally finite $k$-network.

## Proof

Write $q:X\to K$ for the quotient map onto the Kolmogorov quotient and
$s:K\to X$ for a right inverse of $q$; both are continuous. Every open
set of $X$ is a union of fibres of $q$ and has open image, so
$W\mapsto q^{-1}(W)$ is a bijection from the open sets of $K$ onto those
of $X$. It preserves inclusions, unions, intersections and disjointness,
and closed sets correspond in the same way.

Let $\mathcal N$ be a $k$-network of the required kind for $X$. If
$C\subseteq W$ with $C\subseteq K$ compact and $W$ open, then $s(C)$ is
a compact subset of $q^{-1}(W)$, so finitely many $N\in\mathcal N$
satisfy $s(C)\subseteq\bigcup N\subseteq q^{-1}(W)$, and the sets
$s^{-1}(N)$ cover $C$ inside $W$. So these sets form a $k$-network for
$K$. Conversely, let $\mathcal M$ be one for $K$. If $C\subseteq q^{-1}(W)$
with $C$ compact, then $q(C)$ is a compact subset of $W$, and finitely
many $M\in\mathcal M$ with $q(C)\subseteq\bigcup M\subseteq W$ give
$C\subseteq\bigcup q^{-1}(M)\subseteq q^{-1}(W)$.
The preimage of a locally finite family under a continuous map is
locally finite, so both constructions send a decomposition into
countably many locally finite families to another such decomposition. $\blacksquare$
