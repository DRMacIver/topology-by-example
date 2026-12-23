---
name: "Scott topologies and the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: scott
status: lean
lean: TopologyByExample.KolmogorovQuotient.scottTopologySpace_iff
---
## Statement

A space [has the Scott topology](../properties/scott.md) of its specialisation preorder if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md) does.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

The map $q$ preserves and reflects the specialisation preorder, and $q\circ s$ is the identity. Consequently directed sets map to directed sets, $q(x)$ is a least upper bound of $q(D)$ exactly when $x$ is a least upper bound of $D$, and every directed set of $X_0$ is the image of a directed set of $X$. A Scott open set of $X$ is an upper set, hence a union of fibres. It follows that the Scott open sets of $X$ are exactly the preimages of the Scott open sets of $X_0$. The same is true of the open sets, so the two families agree on one side exactly when they agree on the other. $\blacksquare$
