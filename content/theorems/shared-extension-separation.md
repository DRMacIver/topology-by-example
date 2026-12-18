---
name: Failure of normality and coherence in a shared extension
kind: transfer
operator: shared-extension
conditions: [arg1.nontrivial]
clauses:
  - [~arg1.t1, ~result.normal]
  - [~arg1.t1, ~result.coherent]
status: lean
lean: TopologyByExample.SharedExtension.not_coherent
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.SharedExtension.not_normal,
  fun h ↦ by let := h; exact TopologyByExample.SharedExtension.not_coherent⟩
---
## Statement

For a $T_1$ space with at least two points, the
[shared extension](../operators/shared-extension.md) is neither normal
nor coherent.

## Proof

Take two distinct closed points $x,y$ of $X$. Their singletons remain
closed, yet every neighbourhood of either contains all shared points.
In particular the singletons have no disjoint neighbourhoods.

In a $T_1$ space the saturation of $x$ in the extension is $E(\{x\})$,
since $E(X\setminus\{z\})$ excludes $z$ and its leaf for every $z\ne x$.
This saturation is compact because any open set containing $x$ covers
it. The two compact saturated sets for $x$ and $y$ intersect in the
infinite discrete set $D$. $\blacksquare$
