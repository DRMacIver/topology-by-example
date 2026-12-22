---
name: Separation axioms in a Bernstein extension
kind: transfer
operator: bernstein-extension
clauses:
  - [~result.t0, arg1.t0]
  - [~result.t0, arg2.t0]
  - [~arg1.t0, ~arg2.t0, result.t0]
  - [~result.t1, arg1.t1]
  - [~result.t1, arg2.t1]
  - [~arg1.t1, ~arg2.t1, result.t1]
  - [~result.t2, arg1.t2]
  - [~result.t2, arg2.t2]
status: lean
lean: TopologyByExample.BernsteinExtension.t1Space_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.BernsteinExtension.t0Space_iff.mp h).1, fun h ↦ (TopologyByExample.BernsteinExtension.t0Space_iff.mp h).2,
  fun h k ↦ TopologyByExample.BernsteinExtension.t0Space_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.BernsteinExtension.t1Space_iff.mp h).1, fun h ↦ (TopologyByExample.BernsteinExtension.t1Space_iff.mp h).2,
  fun h k ↦ TopologyByExample.BernsteinExtension.t1Space_iff.mpr ⟨h, k⟩,
  fun h ↦ let _ := h; (TopologyByExample.BernsteinExtension.t2Space_reflect (X := X) (N := Y)).1,
  fun h ↦ let _ := h; (TopologyByExample.BernsteinExtension.t2Space_reflect (X := X) (N := Y)).2⟩
---
## Statement

The [Bernstein extension](../operators/bernstein-extension.md) $\mathcal B(X,N)$ is [$T_0$](../properties/t0.md) if and only if $X$ and $N$ are, and it is [$T_1$](../properties/t1.md) if and only if $X$ and $N$ are. If it is [Hausdorff](../properties/t2.md), then so are $X$ and $N$.

## Proof

The space $X$ and the copies of $N$ are subspaces, and all three properties pass to subspaces.

Conversely, let $X$ and $N$ be $T_1$. A point of $X$ is closed in $X$, and a point of a copy of $N$ is closed in this copy. The
set $X$ and all copies are closed, so points are closed.

Let $X$ and $N$ be $T_0$, and let $p\ne q$. If both points lie in $X$, or both in one copy, then an open subset of this subspace
contains exactly one of them. It is the trace of an open set. In all other cases one of the points lies in a copy that does not
contain the other point, and copies are open. $\blacksquare$
