---
name: Finite support extensions preserve coherence
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.coherent, result.coherent]
status: lean
lean: TopologyByExample.FiniteSupportExtension.coherent
lean_proof: >-
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.coherent
---
## Statement

If $X$ is coherent, its [finite support extension](../operators/finite-support-extension.md)
is coherent.

## Proof

Let $K$ be compact and saturated in $F(X)$. Its trace on $X$ is
saturated, since intersections of open sets restrict to intersections
of open sets. If $v_A\in K$, every open set containing $K$ contains
$A$, so $A\subseteq K$. Thus the trace is the
[union of the supports](finite-support-extension-local.md) of points
of $K$, which is compact.

For two compact saturated sets the intersection of their traces is
therefore compact by coherence of $X$. Their intersection in $F(X)$
adds [only finitely many vertices](finite-support-extension-compact-subsets.md)
to this compact set and is compact as well. $\blacksquare$
