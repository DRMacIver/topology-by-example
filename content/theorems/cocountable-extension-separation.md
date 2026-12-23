---
name: Separation properties of co-countable extensions
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.t0, arg1.t0]
  - [~result.t0, arg2.t0]
  - [~arg1.t0, ~arg2.t0, result.t0]
  - [~result.t1, arg1.t1]
  - [~result.t1, arg2.t1]
  - [~arg1.t1, ~arg2.t1, result.t1]
  - [~result.kc-space, arg1.kc-space]
  - [~result.kc-space, arg2.kc-space]
  - [~arg1.kc-space, ~arg2.kc-space, result.kc-space]
status: lean
lean: TopologyByExample.CocountableExtension.kcSpace_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CocountableExtension.t0Space_iff.mp h).1,
  fun h ↦ (TopologyByExample.CocountableExtension.t0Space_iff.mp h).2,
  fun h k ↦ TopologyByExample.CocountableExtension.t0Space_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.CocountableExtension.t1Space_iff.mp h).1,
  fun h ↦ (TopologyByExample.CocountableExtension.t1Space_iff.mp h).2,
  fun h k ↦ TopologyByExample.CocountableExtension.t1Space_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.CocountableExtension.kcSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.CocountableExtension.kcSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.CocountableExtension.kcSpace_iff.mpr ⟨h, k⟩⟩
---
## Statement

The [co-countable extension](../operators/cocountable-extension.md) $C(X,N)$ is [T₀](../properties/t0.md) if and only
if $X$ and $N$ are. The same holds for [T₁](../properties/t1.md) and for [KC](../properties/kc-space.md).

## Proof

All three properties are hereditary, and $X$ and $N$ embed in $C(X,N)$. Conversely, suppose that $X$ and $N$ have the
property.

*T₀.* A point of a copy and a point outside this copy are separated by the copy, which is open. Two points of the same
copy are separated by an open subset of the copy. For $x,y\in X$ let $W$ be an open subset of $X$ containing exactly
one of them. The union of $W$ and all copies over $W$ separates them.

*T₁.* Points of $X$ are closed in $X$, and points of a copy are closed in the copy. These subspaces are closed.

*KC.* Let $K$ be compact. Then $K$ [meets only finitely many copies](../operators/cocountable-extension.md), and its
traces on $X$ and on the copies are compact and hence closed. So the complement of $K$ has open traces and contains
all but finitely many copies. Hence it is open. $\blacksquare$
