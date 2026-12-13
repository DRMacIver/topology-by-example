---
name: Fixed points of continuous self-maps of closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.fixed-point-property, result.fixed-point-property]
  - [~arg1.t1, result.fixed-point-property]
status: lean
lean: TopologyByExample.ClosedExtension.fixed_of_fpp_or_t1
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.ClosedExtension.fixed_of_fpp_or_t1 (Or.inl h),
  fun h ↦ TopologyByExample.ClosedExtension.fixed_of_fpp_or_t1 (Or.inr h)⟩
---
## Statement

If $X$ has the [fixed-point property](../properties/fixed-point-property.md) or is [T₁](../properties/t1.md), its [closed extension](../operators/closed-extension.md) $X^+$ has the fixed-point property.

## Proof

Let $p$ be the added point and let $f$ be a continuous self-map moving $p$ to some $a\in X$. Every point belongs to the closure of $\{p\}$, so every image point belongs to the closure of $\{a\}$. This closure lies in the closed subspace $X$.

If $X$ has the fixed-point property, the restriction to $X$ has a fixed point. If $X$ is T₁, the closure of $\{a\}$ in $X$ is $\{a\}$, so $f$ is constant with fixed point $a$. $\blacksquare$
