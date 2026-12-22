---
name: "Collectionwise Hausdorffness lifts from the Kolmogorov quotient"
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.collectionwise-hausdorff, arg1.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.KolmogorovQuotient.collectionwiseHausdorffSpace
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md), then so is the space.

## Proof

Let $q:X\to X_0$ be the quotient map and let $s:X_0\to X$ choose a point in each fibre. Every open set of $X$ is a union of fibres, so $U\mapsto q^{-1}(U)$ is a bijection from the open sets of $X_0$ to those of $X$, with inverse $V\mapsto s^{-1}(V)$. In particular $q$ is open and closed, $X$ carries the topology induced by $q$, and $s$ is an embedding.

Let $D$ be closed and discrete in $X$. A closed set is a union of fibres and a discrete set contains no two indistinguishable points, so $q$ is injective on $D$. Every subset of $D$ is closed in $X$ and $q$ is closed, so $q(D)$ is closed and discrete in $X_0$. Disjoint open neighbourhoods of its points pull back to disjoint open neighbourhoods of the points of $D$. $\blacksquare$
