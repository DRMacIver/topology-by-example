---
name: Countable extent and private sequences
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.countable-extent, arg1.countable-extent]
  - [~arg1.t1, ~arg1.countable-extent, result.countable-extent]
lean_proof: >-
  ⟨TopologyByExample.FiniteLeafExtension.countableExtent_reflect,
  fun _ ↦ TopologyByExample.FiniteLeafExtension.countableExtent_preserve⟩
status: lean
lean: TopologyByExample.FiniteLeafExtension.countableExtent_reflect
---
## Statement

If the [private sequence extension](../operators/finite-leaf-extension.md)
$L(X)$ has [countable extent](../properties/countable-extent.md),
so does $X$. The converse holds when $X$ is [$T_1$](../properties/t1.md).

## Proof

The original space is a closed subspace, giving the first implication.

Let $X$ be $T_1$ with countable extent and let $A$ be closed and
discrete in $L(X)$. For each $x\in X$ a basic neighbourhood $B(U,F)$ of
$x$ contains at most one point of $A$. Thus only finitely many points
of $A$ project into $U$, since $F$ is finite. Removing finitely
many closed points from $U$ gives a neighbourhood of $x$ meeting
the projection of $A$ at most in $x$ itself. Hence this projection
is closed and discrete and therefore countable. Its fibres in $A$
are countable, so $A$ is countable. $\blacksquare$
