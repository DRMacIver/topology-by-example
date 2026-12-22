---
name: "Embeddability in a W-group and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: embeds-in-w-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.embedsInWGroup_iff
---
## Statement

A space [embeds in a topological $W$-group](../properties/embeds-in-w-group.md) if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Since $s$ embeds $X_0$ in $X$, an embedding of $X$ restricts to one of $X_0$. Conversely let $e:X_0\to G$ be an embedding in a topological $W$-group, and let $F$ be the free group on the set $X$ with the indiscrete topology. It is a topological group and a $W$-space, and finite products of $W$-spaces are $W$-spaces. The map $x\mapsto (e(q(x)),x)$ into $G\times F$ is injective and induces the topology of $X$, since the second coordinate contributes no open sets. $\blacksquare$
