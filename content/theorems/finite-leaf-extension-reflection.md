---
name: Separation properties pass from a private sequence extension to the space
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.t1, arg1.t1]
  - [~result.kc-space, arg1.kc-space]
  - [~result.t2, arg1.t2]
  - [~result.coherent, arg1.coherent]
  - [~result.closed-retracts, arg1.closed-retracts]
status: lean
lean: TopologyByExample.FiniteLeafExtension.kcSpace_reflect
lean_proof: >-
  ⟨fun h ↦ @TopologyByExample.FiniteLeafExtension.t1Space_reflect _ _ h,
  fun h ↦ @TopologyByExample.FiniteLeafExtension.kcSpace_reflect _ _ h,
  fun h ↦ @TopologyByExample.FiniteLeafExtension.t2Space_reflect _ _ h,
  fun h ↦ @TopologyByExample.FiniteLeafExtension.coherentSpace_reflect _ _ h,
  TopologyByExample.FiniteLeafExtension.closedRetracts_reflect⟩
---
## Statement

If the [private sequence extension](../operators/finite-leaf-extension.md) $L(X)$ is [$T_1$](../properties/t1.md), [KC](../properties/kc-space.md), [Hausdorff](../properties/t2.md) or [coherent](../properties/coherent.md), then so is $X$.
If [every retract](../properties/closed-retracts.md) of $L(X)$ is closed, then every retract of $X$ is closed.

## Proof

The first three properties are hereditary for closed subspaces, and $X$ is closed in $L(X)$.

Let $\pi:L(X)\to X$ be the projection. If $K$ is compact and saturated in $X$, then $\pi^{-1}(K)$ is saturated. It is also
compact, because every open set containing $x\in X$ contains all but finitely many points over some neighbourhood of
$x$. If $L(X)$ is coherent and $K,M$ are compact and saturated in $X$, then $\pi^{-1}(K\cap M)$ is compact, and so is
its image $K\cap M$.

Finally, let $f:X\to A$ be a continuous retraction. Then $f\circ\pi$ is a retraction of $L(X)$ onto the copy of $A$ in it.
If this copy is closed, then so is its trace $A$ on $X$. $\blacksquare$
