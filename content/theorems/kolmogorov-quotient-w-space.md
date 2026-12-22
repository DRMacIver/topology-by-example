---
name: "W-spaces and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: w-space
status: lean
lean: TopologyByExample.KolmogorovQuotient.wSpace_iff
---
## Statement

A space is a [$W$-space](../properties/w-space.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

A winning strategy in a space can be pulled back along any map which induces the topology of its domain: play the preimages of the neighbourhoods prescribed for the images of the moves. Apply this to $q$ and to $s$. $\blacksquare$
