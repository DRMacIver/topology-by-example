---
name: The Baire property reflects from the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~result.baire, arg1.baire]
status: lean
lean: TopologyByExample.FiniteUpper.baireSpace_of_finiteUpper
lean_proof: 'fun h ↦ by let := h; exact TopologyByExample.FiniteUpper.baireSpace_of_finiteUpper'
---
## Statement

If the [finite upper hyperspace](../operators/finite-upper.md) $H(X)$ is a [Baire space](../properties/baire.md), then so is $X$.

## Proof

Let $D_n\subseteq X$, $n\in\mathbb N$, be dense open sets and let $U\subseteq X$ be open and not empty. The sets $\Box D_n$ are open in $H(X)$. They are dense: let $\Box V$ be a nonempty basic open set. Then $V\ne\emptyset$, so there is a point $x\in V\cap D_n$, and $\{x\}\in\Box V\cap\Box D_n$.

The open set $\Box U$ is not empty. Since $H(X)$ is a Baire space, there is an $A\in\Box U\cap\bigcap_n\Box D_n$. Each point of the nonempty set $A$ belongs to $U\cap\bigcap_nD_n$. $\blacksquare$
