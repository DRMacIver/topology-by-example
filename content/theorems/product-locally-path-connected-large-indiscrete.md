---
name: A locally path connected space times a large indiscrete space is locally arc connected
kind: transfer
operator: product
clauses:
  - [~arg1.locally-path-connected, ~arg2.indiscrete, arg2.cardinality-less-than-c, result.locally-arc-connected]
status: lean
lean: TopologyByExample.locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small
lean_proof: |
  fun _ _ ↦ by
    by_cases h : Cardinal.mk Y < Cardinal.continuum
    · exact Or.inl h
    · exact Or.inr (TopologyByExample.locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small h)
---
## Statement

If $X$ is [locally path connected](../properties/locally-path-connected.md) and $Y$ is [indiscrete](../properties/indiscrete.md) with cardinality at least the continuum, then $X \times Y$ is [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Let $(x, y) \in X \times Y$ and let $W$ be an open neighbourhood of $(x, y)$ in $X \times Y$. By [the description of the open sets of such a product](product-indiscrete-factor-open-sets.md), $W = U \times Y$ for an open neighbourhood $U$ of $x$ in $X$.

Let $C$ be the path component of $x$ in $U$. Because $X$ is locally path connected, every point $z \in C$ has a path-connected neighbourhood $V \subseteq U$, and every point of $V$ can be joined by a path in $U$ to $z$ and hence to $x$, so $V \subseteq C$; therefore $C$ is open in $X$. Moreover, $C$ is path connected: if $a, b \in C$, concatenating a path in $U$ from $a$ to $x$ with a path in $U$ from $x$ to $b$ gives a path in $U$ whose entire image lies in $C$.

Then $C \times Y$ is an open neighbourhood of $(x, y)$ contained in $U \times Y = W$. Since $C$ is path connected and $Y$ is indiscrete of cardinality at least the continuum, $C \times Y$ is arc connected by the theorem that [a path connected space times a large indiscrete space is arc connected](product-path-connected-large-indiscrete.md). Hence $X \times Y$ is locally arc connected. $\blacksquare$
