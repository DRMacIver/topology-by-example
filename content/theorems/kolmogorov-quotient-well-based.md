---
name: "Well-based spaces and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: well-based
status: lean
lean: TopologyByExample.KolmogorovQuotient.wellBased_iff
---
## Statement

A space is [well-based](../properties/well-based.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) is.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Both $q$ and $s$ induce the topology on their domains, and a neighbourhood base which is well-ordered by reverse inclusion pulls back along such a map to a base of the same kind. Apply this to $q$ and to $s$. $\blacksquare$
