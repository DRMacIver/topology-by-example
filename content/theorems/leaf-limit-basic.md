---
name: The original copy and the isolated points of a leaf limit extension
kind: transfer
operator: leaf-limit
clauses:
  - [~arg1.countable, result.countable]
  - [~arg1.t1, result.t1]
  - [result.has-isolated-point]
  - [~result.first-countable, arg1.first-countable]
  - [~result.scattered, arg1.scattered]
status: lean
lean: TopologyByExample.LeafLimit.embedding
lean_proof: >-
  ⟨fun h ↦ by let := h; exact inferInstance,
  fun h ↦ by let := h; exact inferInstance,
  TopologyByExample.LeafLimit.isolated,
  fun h ↦ @TopologyByExample.LeafLimit.firstCountable X _ h,
  fun h ↦ @TopologyByExample.LeafLimit.scattered X _ h⟩
---
## Statement

The [leaf limit extension](../operators/leaf-limit.md) preserves countability
and the $T_1$ property. It always has an isolated point. If it is first
countable or scattered then $X$ has the same property.

## Proof

There are two copies of the underlying set and one extra point.
Every leaf is isolated, and if $X$ is empty the tip is isolated.
First countability and scatteredness pass to the original subspace.

When $X$ is $T_1$, deleting one original point leaves an open trace
and all leaves. Deleting the tip also leaves an open set. To omit a
leaf $y'$ at an original point $x\ne y$, use the neighbourhood
$X\setminus\{y\}$ of $x$. At $y$ itself the leaf $y'$ is optional,
as it is at the tip. Hence every singleton is closed. $\blacksquare$
