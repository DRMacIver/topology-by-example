---
name: Uniform-height cones and countable tightness
kind: transfer
operator: uniform-cone
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.ProductFactors.countablyTightSpace_uniformCone
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.ProductFactors.countablyTightSpace_uniformCone"
---
## Statement

If $X$ is [countably tight](../properties/countable-tightness.md), then so is its
[uniform-height cone](../operators/uniform-cone.md) $C_u(X)$.

## Proof

Write $v$ for the apex and $h$ for the height function. Let $A\subseteq C_u(X)$ and $z\in\overline A$.

If $z=v$, then for each $n$ there is a point $a_n\in A$ with $h(a_n)<1/(n+1)$. Every neighbourhood of $v$
contains all points of height less than some $\varepsilon>0$, so $v\in\overline{\{a_n:n\in\mathbb N\}}$.

If $z\neq v$, then $z$ belongs to the open subspace $X\times(0,1]$, and it is in the closure of
$A\cap(X\times(0,1])$ there. This subspace is a
[product of a countably tight and a first countable space](product-countable-tightness-first-countable.md),
so it is countably tight. Hence $z$ is in the closure of a countable subset of $A$. $\blacksquare$
